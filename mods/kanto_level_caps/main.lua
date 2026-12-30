-- Kanto Level Caps: Pokemon stop leveling at a cap that rises with each badge,
-- and every area's levels are moved to match.  The numbers are in levels.lua.
--
-- It loads after Kanto Biomes when both are on, so it can move the levels of
-- the areas that mod adds.  Biomes then picks species that suit them.
return function(mod)
  local source = mod:read("levels.lua")
  local chunk, problem = load(source or "", "@" .. mod.path .. "/levels.lua")
  local ok, levels = pcall(chunk or error, problem)
  if not ok or type(levels) ~= "table" then
    mod.log:error("levels.lua could not be read, fix it and restart: %s", tostring(levels))
    return
  end

  local Badges = require("src.inventory.Badges")
  local Growth = require("src.pokemon.Growth")

  -- ------- the cap

  local function byProgress(game, steps, champion)
    local save = game.save
    if save.flags and save.flags.EVENT_BEAT_CHAMPION_RIVAL then return champion end
    return steps[math.min(Badges.count(game.data, save) + 1, #steps)]
  end

  local function capFor(game) return byProgress(game, levels.caps, levels.championCap) end

  -- how much more experience this Pokemon can gain before the cap
  local function room(game, mon)
    local cap = capFor(game)
    if mon.level >= cap then return 0 end
    local species = game.data.pokemon[mon.species]
    local limit = Growth.expForLevel(species.growthRate, cap, game.data.growth_rates)
    return math.max(0, limit - mon.exp)
  end

  local awarding -- the game whose battle is handing out experience
  local told = setmetatable({}, { __mode = "k" }) -- mon -> the cap it was told about

  -- A capped Pokemon still earns stat experience, as at level 100.  It says so
  -- once per cap in place of "gained 0 EXP. Points".
  mod.hooks:wrap("battle.exp_award", function(next, ctx)
    local battle, share = ctx.battle, ctx.applyShare
    local game = battle.game
    ctx.applyShare = function(mon, split, announce)
      if room(game, mon) > 0 then return share(mon, split, announce) end
      share(mon, split, nil)
      local cap = capFor(game)
      if announce and told[mon] ~= cap then
        told[mon] = cap
        local name = mon.nickname or game.data.pokemon[mon.species].name
        battle:sayNext(name .. " is at\nthe level cap!")
      end
    end
    awarding = game
    local results = { pcall(next, ctx) }
    awarding, ctx.applyShare = nil, share
    if not results[1] then error(results[2], 0) end
    return unpack(results, 2)
  end)

  mod.hooks:wrap("exp.gain", function(next, ctx)
    local gained = next(ctx)
    if not awarding then return gained end
    local boost = byProgress(awarding, levels.boost, levels.championBoost)
    return math.min(math.floor(gained * boost), room(awarding, ctx.mon))
  end)

  -- A Rare Candy already refuses a level 100 Pokemon, so show it one.
  mod.hooks:wrap("item.use", function(next, game, battle, id, target, ...)
    if id == "RARE_CANDY" and target and target.level >= capFor(game) then
      target = setmetatable({ level = 100 }, { __index = target })
    end
    return next(game, battle, id, target, ...)
  end)

  -- the Day Care counts steps and turns them into experience when asked
  mod.events:on("map.entered", function(ev)
    local game = mod.world.game
    local care = ev.mapId == "DAYCARE" and game and game.save and game.save.daycare
    if care and care.mon then
      care.steps = math.min(care.steps or 0, room(game, care.mon))
    end
  end)

  -- ------- levels

  -- where a level lands when low..high is stretched onto a new range
  local function stretch(level, low, high, range)
    local along = high > low and (level - low) / (high - low) or 1
    along = math.max(0, math.min(1, along))
    return range[1] + math.floor((range[2] - range[1]) * along + 0.5)
  end

  local function spread(list, low, high)
    for _, item in ipairs(list or {}) do
      low, high = math.min(low or 100, item.level), math.max(high or 1, item.level)
    end
    return low, high
  end

  local function withLevel(item, level)
    local out = {}
    for key, value in pairs(item) do out[key] = value end
    out.level = level
    return out
  end

  for mapId, area in pairs(levels.areas) do
    local def = area.wild and mod.content.encounters:get(mapId)
    for _, terrain in ipairs({ "grass", "water" }) do
      local slots = def and def[terrain] and def[terrain].slots
      if slots and #slots > 0 then
        local low, high = spread(slots)
        local out = {}
        for i, slot in ipairs(slots) do
          out[i] = withLevel(slot, stretch(slot.level, low, high, area.wild))
        end
        mod.content.encounters:patch(mapId, { [terrain] = { slots = out } })
      end
    end
  end

  -- the lowest and highest level among the trainers standing on a map
  local function trainerSpread(mapId)
    local low, high
    local map = mod.content.maps:get(mapId)
    for _, object in ipairs(map and map.objects or {}) do
      local class = object.trainerClass and not levels.rivals[object.trainerClass]
        and mod.content.trainers:get(object.trainerClass)
      low, high = spread(class and class.parties[object.trainerParty or 1], low, high)
    end
    return low, high
  end

  -- The form a trainer's Pokemon has grown into by this level.  One that evolves by
  -- trading does so later if it also had to grow into the form that is traded.
  local TRADE_LEVEL, TRADE_LEVEL_GROWN = 40, 50
  local function grown(species, level, hasGrown)
    local def = mod.content.pokemon:get(species)
    for _, evo in ipairs(def and def.evolutions or {}) do
      if evo.method == "LEVEL" and level >= evo.level then
        return grown(evo.species, level, true)
      end
      if evo.method == "TRADE" and level >= (hasGrown and TRADE_LEVEL_GROWN or TRADE_LEVEL)
          and mod.content.pokemon:get(evo.species) then
        return evo.species
      end
    end
    return species
  end

  mod.hooks:wrap("trainer.party", function(next, class, index, party)
    party = next(class, index, party)
    local here = mod.world:current()
    local mapId = here and here.mapId
    local range, low, high
    if levels.rivals[class] then
      range = levels.rivals[class][mapId]
      low, high = spread(party)
    else
      range = levels.areas[mapId] and levels.areas[mapId].trainers
      if range then low, high = trainerSpread(mapId) end
    end
    if not (range and low) then return party end
    local out = {}
    for i, slot in ipairs(party) do
      out[i] = withLevel(slot, stretch(slot.level, low, high, range))
      out[i].species = grown(slot.species, out[i].level)
    end
    return out
  end)

  -- Rods keep their bite chance and use the area's wild levels.  This runs
  -- inside Kanto Biomes' own fishing change, which picks a species to suit.
  mod.hooks:wrap("encounter.fishing", function(next, rod, mapId, candidates)
    local enc = next(rod, mapId, candidates)
    local area = levels.areas[mapId]
    local range = levels.fishing[mapId] or (area and area.wild)
    if not (enc and range) then return enc end
    return withLevel(enc, math.max(enc.level, love.math.random(range[1], range[2])))
  end, -10)

  -- ------- one-time Pokemon

  -- Most of these are script rows, but the ghost Marowak is started directly,
  -- so change them all where a wild battle is built.
  local BattleState = require("src.battle.BattleState")
  -- a second load in the same session must not wrap its own wrapper
  local newWild = rawget(BattleState, "kantoCapsNewWild") or BattleState.newWild
  BattleState.kantoCapsNewWild = newWild
  function BattleState.newWild(game, species, level, ...)
    local here = mod.world:current()
    local change = here and levels.battles[here.mapId]
    change = change and change[species]
    if change and change[1] == level then level = change[2] end
    return newWild(game, species, level, ...)
  end

  mod.events:on("pokemon.before_give", function(gift)
    local here = mod.world:current()
    local change = levels.gifts[gift.species]
    if here and here.mapId == "GAME_CORNER_PRIZE_ROOM" then
      gift.level = gift.level >= 25 and 40 or gift.level >= 18 and 39 or 38
    elseif change and change[1] == gift.level then
      gift.level = change[2]
    end
  end)

  -- ------- trainers with nothing but weak moves

  local WEAK, FROM_LEVEL = 40, 20
  -- strong on paper, but it costs the user a turn, its health or needs a setup
  local AWKWARD = {
    CHARGE_EFFECT = true, HYPER_BEAM_EFFECT = true, EXPLODE_EFFECT = true,
    DREAM_EATER_EFFECT = true, RECOIL_EFFECT = true, OHKO_EFFECT = true,
    -- the same moves in Kanto Moves
    KM_SKULL_BASH = true, KM_HYPER_BEAM = true, KM_RECOIL_THIRD = true, KM_WYRM_WRATH = true,
    KM_LOWER_OWN_DEFENSE = true,
  }

  local function hits(move)
    if not move then return 0 end
    -- these do damage equal to the user's level
    if move.id == "SEISMIC_TOSS" or move.id == "NIGHT_SHADE" then return 100 end
    return move.power or 0
  end

  -- the best TM or HM move it can learn that is not too strong for its level
  local function strongerMove(species, level)
    local def = mod.content.pokemon:get(species)
    local best, bestScore
    for _, id in ipairs(def and def.tmhm or {}) do
      local move = mod.content.moves:get(id)
      local power = move and move.power or 0
      if power > WEAK and power <= 45 + level and not AWKWARD[move.effect] then
        local score = power * (move.accuracy or 100)
        for _, kind in ipairs(def.types or {}) do
          if kind == move.type then score = score * 1.5 break end
        end
        if not best or score > bestScore then best, bestScore = move, score end
      end
    end
    return best
  end

  mod.events:on("battle.started", function(ev)
    if ev.kind ~= "trainer" or not ev.battle then return end
    for _, mon in ipairs(ev.battle.enemyParty or {}) do
      local strongest, slot, weakest = 0, nil, nil
      for i, known in ipairs(mon.moves) do
        local power = hits(mod.content.moves:get(known.id))
        strongest = math.max(strongest, power)
        if power > 0 and (not weakest or power < weakest) then slot, weakest = i, power end
      end
      local move = mon.level >= FROM_LEVEL and strongest <= WEAK
        and strongerMove(mon.species, mon.level)
      if move then
        slot = #mon.moves < 4 and #mon.moves + 1 or slot or 4
        mon.moves[slot] = { id = move.id, pp = move.pp }
      end
    end
  end)

  -- ------- for other mods: mod.find("kanto_level_caps").exports

  mod.exports.levels = levels
  mod.exports.capFor = capFor
end
