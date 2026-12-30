-- What the changed and new moves do in battle.  moves.lua says which move uses which.
return function(mod)
  local EffectRegistry = require("src.battle.EffectRegistry")
  local BattleState = require("src.battle.BattleState")
  local romText = require("src.core.RomText")

  local HIGHEST_ROLL = 256
  local function chance(ctx, percent)
    return ctx.rng(0, HIGHEST_ROLL - 1) < math.floor(percent * HIGHEST_ROLL / 100)
  end

  local function nameOf(battle, battler)
    return EffectRegistry.displayName(battle.data, battler)
  end

  -- ------- side effects: each returns the messages to show

  local side = {}

  function side.status(status, percent)
    return function(ctx)
      if not chance(ctx, percent) then return {} end
      return ctx.inflict(ctx.target, status,
        { moveType = ctx.move.type, secondary = true, source = ctx.move.id })
    end
  end

  function side.lower(stat, percent)
    return function(ctx)
      if ctx.target.substituteHP or not chance(ctx, percent) then return {} end
      local messages = ctx.changeStage(ctx.target, stat, -1, true)
      -- a stat that cannot go lower is not worth a message
      return messages.failed and {} or messages
    end
  end

  function side.confuse(percent)
    return function(ctx)
      local target = ctx.target
      if target.confusedTurns or target.substituteHP or not chance(ctx, percent) then return {} end
      target.confusedTurns = ctx.rng(2, 5)
      return { romText(ctx.data, "_BecameConfusedText", nil, nameOf(ctx.battle, target)) }
    end
  end

  -- ------- costs

  -- a share of the damage dealt; hitting a substitute costs nothing
  local function recoil(share)
    return function(ctx)
      if ctx.brokeSub then return end
      ctx.battle:applyRecoil(ctx.user, math.max(1, math.floor(ctx.totalDealt / share)))
    end
  end

  -- a share of the user's full health when the move misses
  local function crash(share)
    return function(ctx, reason)
      if reason ~= "accuracy" then return end
      ctx.say(romText(ctx.data, "_KeptGoingAndCrashedText", nil, nameOf(ctx.battle, ctx.user)))
      ctx.damage(ctx.user, math.max(1, math.floor(ctx.user.mon.stats.hp / share)))
    end
  end

  local function secondary(id, run, afterDamage)
    mod.content.move_effects:register(id, { kind = "secondary", run = run, afterDamage = afterDamage })
  end
  local function full(id, record)
    record.kind = "full"
    mod.content.move_effects:register(id, record)
  end

  secondary("KM_POISON_50", side.status("PSN", 50))
  secondary("KM_POISON_30", side.status("PSN", 30))
  secondary("KM_BURN_70", side.status("BRN", 70))
  secondary("KM_PARALYZE_20", side.status("PAR", 20))
  secondary("KM_PARALYZE_30", side.status("PAR", 30))
  secondary("KM_CONFUSE_20", side.confuse(20))
  secondary("KM_ACCURACY_30", side.lower("accuracy", 30))
  secondary("KM_DEFENSE_30", side.lower("defense", 30))
  secondary("KM_SPEED_20", side.lower("speed", 20))
  secondary("KM_SPEED_100", side.lower("speed", 100))
  secondary("KM_PARALYZE_10_RECOIL", side.status("PAR", 10), recoil(4))
  secondary("KM_SPECIAL_10_RECOIL", side.lower("special", 10), recoil(4))
  full("KM_RECOIL_THIRD", { afterDamage = recoil(3) })
  full("KM_CRASH_EIGHTH", { onMiss = crash(8) })
  full("KM_CRASH_QUARTER", { onMiss = crash(4) })

  local TRI_STATUSES = { "BRN", "FRZ", "PAR" }
  secondary("KM_TRI_ATTACK", function(ctx)
    return side.status(TRI_STATUSES[ctx.rng(1, #TRI_STATUSES)], 20)(ctx)
  end)

  full("KM_HYPER_BEAM", { afterDamage = function(ctx) ctx.user.mustRecharge = true end })

  full("KM_WYRM_BREATH", { afterDamage = function(ctx)
    ctx.battle:applyRecoil(ctx.user, math.max(1, math.floor(ctx.user.mon.stats.hp / 8)))
  end })

  full("KM_LOWER_OWN_DEFENSE", { afterDamage = function(ctx)
    local messages = ctx.changeStage(ctx.user, "defense", -1, false)
    if messages.failed then return end -- already as low as it goes
    for _, message in ipairs(messages) do ctx.say(message) end
  end })

  full("KM_RAISE_OWN_SPECIAL", { afterDamage = function(ctx)
    local messages = ctx.changeStage(ctx.user, "special", 1, false)
    if messages.failed then return end -- already as high as it goes
    for _, message in ipairs(messages) do ctx.say(message) end
  end })

  full("KM_MIME_WALL", { afterDamage = function(ctx)
    if ctx.user.reflect then return end
    ctx.user.reflect = true
    ctx.say(romText(ctx.data, "_ReflectGainedArmorText", nil, nameOf(ctx.battle, ctx.user)))
  end })

  -- heals as Mega Drain does, with words that suit a song
  full("KM_HEAL_HALF", { afterDamage = function(ctx)
    local mon = ctx.user.mon
    if ctx.brokeSub or mon.hp <= 0 or mon.hp >= mon.stats.hp then return end
    mon.hp = math.min(mon.stats.hp, mon.hp + math.max(1, math.floor(ctx.totalDealt / 2)))
    ctx.battle:drainNext(ctx.user, mon.hp) -- moves the health bar
    ctx.say(romText(ctx.data, "_RegainedHealthText", nil, nameOf(ctx.battle, ctx.user)))
  end })

  -- Stone Coil hits with the user's Defense, raised or lowered, in place of its Attack
  mod.hooks:wrap("battle.damage", function(next, ctx)
    if ctx.move.id == "STONE_COIL" then
      local user = ctx.user
      local function defenseAsAttack(stats)
        return stats and setmetatable({ attack = stats.defense }, { __index = stats })
      end
      ctx.user = setmetatable({
        curStats = defenseAsAttack(user.curStats),
        rawStats = defenseAsAttack(user.rawStats),
        stages = setmetatable({ attack = user.stages and user.stages.defense or 0 },
          { __index = user.stages }),
      }, { __index = user })
    end
    return next(ctx)
  end)

  -- Boilover hits Water as Fire hits Grass; a second type counts as usual
  mod.hooks:wrap("battle.damage", function(next, ctx)
    if ctx.move.id == "BOILOVER" then
      local types = {}
      for i, kind in ipairs(ctx.target.curTypes) do types[i] = kind == "WATER" and "GRASS" or kind end
      ctx.target = setmetatable({ curTypes = types }, { __index = ctx.target })
    end
    return next(ctx)
  end)

  -- ------- moves whose power changes

  local function withPower(powerOf)
    return function(ctx)
      local move = {}
      for key, value in pairs(ctx.move) do move[key] = value end
      move.power = powerOf(ctx)
      return ctx.battle:computeDamage(ctx.user, ctx.target, move, { rng = ctx.rng })
    end
  end

  -- Wyrm Wrath uses the engine's thrashing lock for its three turns, without the
  -- confusion at the end; the user rests instead, hit or miss.
  local WRATH = { 70, 100, 130 }
  full("KM_WYRM_WRATH", {
    beforeAccuracy = function(ctx)
      local user = ctx.user
      local left = user.thrashMove == ctx.moveInst and user.thrashTurns or #WRATH
      ctx.wrathPower = WRATH[#WRATH - left + 1]
      left = left - 1
      if left > 0 then
        user.thrashTurns, user.thrashMove = left, ctx.moveInst
      else
        user.thrashTurns, user.thrashMove = nil, nil
        user.mustRecharge = true
      end
    end,
    chooseDamage = withPower(function(ctx) return ctx.wrathPower end),
  })

  local CINDER = { 95, 70, 45 }
  local burn = side.status("BRN", 10)
  full("KM_CINDER_RUSH", {
    chooseDamage = withPower(function(ctx)
      return CINDER[math.min(ctx.user.cinderRushes or 1, #CINDER)]
    end),
    run = function(ctx)
      local target = ctx.target
      if target.mon.status == "FRZ" then -- like the other Fire moves
        target.mon.status = nil
        return { romText(ctx.data, "_FireDefrostedText", nil, nameOf(ctx.battle, target)) }
      end
      return burn(ctx)
    end,
  })

  -- ------- traps: the target can act, but not switch

  local TRAP_SHARE = 16 -- of full health, each turn

  local function trapOn(battle, battler)
    local trap = battler and battler.moveTrap
    if not trap then return nil end
    local foe = battler == battle.player and battle.enemy or battle.player
    if trap.by ~= foe or foe.mon.hp <= 0 then
      battler.moveTrap = nil
      return nil
    end
    return trap
  end

  full("KM_TRAP", { afterDamage = function(ctx)
    local target = ctx.target
    if ctx.brokeSub or target.substituteHP or target.mon.hp <= 0
        or trapOn(ctx.battle, target) then return end
    target.moveTrap = { by = ctx.user, turns = ctx.rng(4, 5), move = ctx.move.name }
    ctx.say(("%s\nwas trapped!"):format(nameOf(ctx.battle, target)))
  end })

  local function squeeze(battle, battler)
    local trap = trapOn(battle, battler)
    if not trap or battler.mon.hp <= 0 then return end
    trap.turns = trap.turns - 1
    local mon = battler.mon
    mon.hp = math.max(0, mon.hp - math.max(1, math.floor(mon.stats.hp / TRAP_SHARE)))
    battle:drainNext(battler, mon.hp)
    battle:sayNext(("%s's\nhurt by %s!"):format(nameOf(battle, battler), trap.move))
    if trap.turns <= 0 then battler.moveTrap = nil end
    if mon.hp <= 0 then battle:onFaint(battler) end
  end

  -- No hook covers a switch, so these wrap the engine's own functions.  A second
  -- load in the same session must not wrap its own wrapper.
  local original = rawget(BattleState, "kantoMovesOriginal")
    or { resolveSwitch = BattleState.resolveSwitch, trainerAIAction = BattleState.trainerAIAction }
  BattleState.kantoMovesOriginal = original

  function BattleState:resolveSwitch(...)
    if not trapOn(self, self.player) then return original.resolveSwitch(self, ...) end
    self.phase, self.afterQueue = "messages", "menu"
    self:say(("%s\nis trapped!"):format(self.player.name))
  end

  function BattleState:trainerAIAction(...)
    local action = original.trainerAIAction(self, ...)
    if action and action.special == "aiSwitch" and trapOn(self, self.enemy) then return nil end
    return action
  end

  -- ------- Bide: brace for a turn, then hit back

  full("KM_BIDE", { perform = function(ctx)
    local user = ctx.user
    user.bideTurns, user.bideDamage = 1, 0
    ctx.battle:cancelMoveAnim()
    ctx.battle:animBeforeMove(
      user.isPlayer and "XSTATITEM_ANIM" or "XSTATITEM_DUPLICATE_ANIM", user.isPlayer)
  end })

  mod.hooks:wrap("battle.damage", function(next, ctx)
    local damage, info = next(ctx)
    if ctx.target.bideTurns and ctx.target ~= ctx.user and damage > 1 then
      damage = math.floor(damage / 2)
    end
    return damage, info
  end)

  -- ------- Skull Bash: raises Defense on its first turn

  full("KM_SKULL_BASH", { perform = function(ctx)
    local battle, user = ctx.battle, ctx.user
    if user.skullBash then
      user.skullBash, user.charging, user.chargeReady = nil, nil, nil
      return EffectRegistry.runDamaging(battle, ctx, { kind = "full" })
    end
    user.skullBash, user.charging, user.chargeReady = true, ctx.moveInst, true
    battle:cancelMoveAnim()
    ctx.say(("%s\nlowered its head!"):format(nameOf(battle, user)))
    for _, message in ipairs(ctx.changeStage(user, "defense", 1, false)) do ctx.say(message) end
  end })

  -- ------- Rage: free to use other moves, and every hit taken adds Attack

  full("KM_RAGE", { afterDamage = function(ctx) ctx.user.raging = true end })

  mod.events:on("battle.damage_dealt", function(ev)
    local target = ev.target
    if not target.raging or target.mon.hp <= 0 or (target.stages.attack or 0) >= 6 then return end
    local battle = ev.battle
    battle:sayNext(romText(battle.data, "_BuildingRageText", nil, nameOf(battle, target)))
    local MoveEffects = require("src.battle.MoveEffects")
    for _, message in ipairs(MoveEffects.changeStage(battle, target, "attack", 1, false)) do
      battle:sayNext(message)
    end
  end)

  mod.events:on("battle.move_used", function(ev)
    local user, id = ev.user, ev.move.id
    if id ~= "RAGE" then user.raging = nil end
    user.cinderRushes = id == "CINDER_RUSH" and (user.cinderRushes or 0) + 1 or nil
  end)

  -- ------- turn by turn

  mod.events:on("battle.turn_started", function(ev)
    for _, battler in ipairs({ ev.battle.player, ev.battle.enemy }) do
      -- paralysis or confusion can end the charge between the two turns
      if battler.skullBash and not battler.charging then battler.skullBash = nil end
    end
  end)

  mod.events:on("battle.turn_ended", function(ev)
    local battle = ev.battle
    if battle.result then return end
    for _, battler in ipairs({ battle.player, battle.enemy }) do
      squeeze(battle, battler)
      -- the engine never thaws a Pokemon that still has to rest
      if battler.mon.status == "FRZ" then battler.mustRecharge = nil end
    end
  end)

  -- ------- rules

  local THAW = 33 -- percent, each turn
  mod.content.statuses:patch("FRZ", { beforeMove = function(battler, rng, battle)
    if rng(0, HIGHEST_ROLL - 1) < math.floor(THAW * HIGHEST_ROLL / 100) then
      battler.mon.status = nil
      return false, { battler.name .. "\nthawed out!" } -- and loses the turn, like waking up
    end
    return false, { romText(battle and battle.data, "_IsFrozenText", nil, battler.name) }
  end })

  mod.content.type_chart:patch("GHOST>PSYCHIC_TYPE", { multiplier = 20 })

  -- Focus Energy cuts critical hits to a quarter in the original
  mod.hooks:wrap("battle.crit", function(next, ctx)
    if ctx.attacker.focusEnergy and ctx.ruleset.focusEnergyBug then
      ctx.ruleset = setmetatable({ focusEnergyBug = false }, { __index = ctx.ruleset })
    end
    return next(ctx)
  end)

  -- X Accuracy made these a sure knockout
  mod.hooks:wrap("battle.accuracy", function(next, ctx)
    if ctx.move.effect == "OHKO_EFFECT" and ctx.user.xAccuracy then
      ctx.user = setmetatable({ xAccuracy = false }, { __index = ctx.user })
    end
    return next(ctx)
  end)
end
