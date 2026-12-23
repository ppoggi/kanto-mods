-- How these trainers choose a move: by the damage it would really do, with a
-- status move now and then when it would achieve something.  "isSmart" tells whether
-- the trainer of a battle is one of them.
return function(mod, isSmart)
  local LAYER = "KL_DAMAGE"
  local CLOSE_ENOUGH = 0.85 -- attacks this near the best are picked at random
  local STATUS_CHANCE, HEAL_CHANCE = 30, 60 -- percent
  local LAST_STAND = 0.3 -- of full health: when blowing up is worth it

  -- the share of its damage a move is worth, for what it costs in turns
  local WORTH = {
    HYPER_BEAM_EFFECT = 0.5, KM_HYPER_BEAM = 0.5, KM_SKULL_BASH = 0.5, CHARGE_EFFECT = 0.5,
    FLY_EFFECT = 0.5, OHKO_EFFECT = 0,
  }
  local HITS = { TWO_TO_FIVE_ATTACKS_EFFECT = 3, ATTACK_TWICE_EFFECT = 2, TWINEEDLE_EFFECT = 2 }
  local LEVEL_DAMAGE = { SEISMIC_TOSS = true, NIGHT_SHADE = true }
  local UNCERTAIN = { COUNTER = true, BIDE = true, PSYWAVE = true, SUPER_FANG = true }

  local function highest(_, high) return high end

  local function health(battler) return battler.mon.hp / battler.mon.stats.hp end

  -- the damage a move would do this turn, before accuracy and cost
  local function damage(view, move)
    local user, target = view.user, view.target
    if LEVEL_DAMAGE[move.id] then return user.mon.level end
    if (move.power or 0) <= 1 or UNCERTAIN[move.id] then return 0 end
    if move.effect == "DREAM_EATER_EFFECT" and target.mon.status ~= "SLP" then return 0 end
    local dealt = view.battle:computeDamage(user, target, move, {
      rng = highest, forceCrit = false, explode = move.effect == "EXPLODE_EFFECT" })
    return dealt * (HITS[move.effect] or 1)
  end

  -- a critical hit about doubles the damage, and fast Pokemon land more of them
  local function criticalChance(view, move)
    local speed = view.user.def.baseStats.speed
    return math.min(255, math.floor(speed / 2) * (move.highCrit and 8 or 1)) / 256
  end

  local function worth(view, move)
    if move.effect == "EXPLODE_EFFECT" then
      return health(view.user) <= LAST_STAND and 1 or 0
    end
    return WORTH[move.effect] or 1
  end

  -- how likely a status move is to be used: 0 when it would do nothing
  local function statusChance(view, move)
    local user, target, effect = view.user, view.target, move.effect or ""
    if effect == "HEAL_EFFECT" then return health(user) < 0.5 and HEAL_CHANCE or 0 end
    local useful
    if effect == "SLEEP_EFFECT" or effect == "PARALYZE_EFFECT" or effect == "POISON_EFFECT" then
      useful = not target.mon.status and not target.substituteHP
      for _, kind in ipairs(target.curTypes) do
        if effect == "POISON_EFFECT" and kind == "POISON" then useful = false end
        if effect == "PARALYZE_EFFECT" and move.type == "ELECTRIC" and kind == "GROUND" then
          useful = false
        end
      end
    elseif effect == "CONFUSION_EFFECT" then
      useful = not target.confusedTurns and not target.substituteHP
    elseif effect == "REFLECT_EFFECT" then
      useful = not user.reflect
    elseif effect == "LIGHT_SCREEN_EFFECT" then
      useful = not user.lightScreen
    elseif effect == "SUBSTITUTE_EFFECT" then
      useful = not user.substituteHP and health(user) > 0.5
    elseif effect == "HAZE_EFFECT" then
      for _, stage in pairs(target.stages) do useful = useful or stage > 0 end
    else
      local stat, way = effect:match("^(%u+)_(%u+)%d_EFFECT$")
      stat = stat and stat:lower()
      if way == "UP" then
        useful = (user.stages[stat] or 0) < 2 and health(user) > 0.6
      elseif way == "DOWN" then
        useful = (target.stages[stat] or 0) > -2 and not target.substituteHP and not target.mist
      end
    end
    return useful and STATUS_CHANCE or 0
  end

  -- the one move to use this turn, or nil when nothing stands out
  local function choose(view)
    local attacks, status, best, knockout = {}, {}, 0, false
    for slot, known in ipairs(view.user.curMoves) do
      local move = view.data.moves[known.id]
      if move and view.user.disabledSlot ~= slot then
        if (move.power or 0) == 0 and not LEVEL_DAMAGE[move.id] then
          status[#status + 1] = move
        else
          local left = view.target.mon.hp
          local dealt = damage(view, move)
          local likely = LEVEL_DAMAGE[move.id] and dealt or dealt * (1 + criticalChance(view, move))
          local value = math.min(likely, left) * worth(view, move) * (move.accuracy or 100) / 100
          knockout = knockout or value > 0 and dealt >= left
          best = math.max(best, value)
          attacks[#attacks + 1] = { move = move, value = value }
        end
      end
    end
    if not knockout then
      for _, move in ipairs(status) do
        if view.rng(1, 100) <= statusChance(view, move) then return move end
      end
    end
    if best <= 0 then return nil end
    local good = {}
    for _, attack in ipairs(attacks) do
      if attack.value >= best * CLOSE_ENOUGH then good[#good + 1] = attack.move end
    end
    return good[view.rng(1, #good)]
  end

  -- the engine scores one move at a time and uses the lowest score
  mod.content.ai_classes:register(LAYER, { kind = "layer", score = function(view, move, score)
    if not isSmart(view.battle) then return score end
    if not view.leaderChose then
      view.leaderChose = true
      view.leaderMove = choose(view)
    end
    if move and view.leaderMove and move.id ~= view.leaderMove.id then return score + 100 end
    return score
  end })

  mod.exports.choose = choose
  return LAYER
end
