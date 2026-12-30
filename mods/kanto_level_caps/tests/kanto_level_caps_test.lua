-- luajit mods/kanto_level_caps/tests/kanto_level_caps_test.lua   (from the repo root)
-- Needs no ROM: it runs on the engine's fixture dataset.
package.path = "./?.lua;./?/init.lua;" .. package.path
love = love or require("tests.love_stub")

local T = require("tests.modkit")
local Runtime = require("src.mods.Runtime")
local Experience = require("src.battle.Experience")
local Growth = require("src.pokemon.Growth")
local Pokemon = require("src.pokemon.Pokemon")
local WorldAPI = require("src.world.WorldAPI")

local data = require("tests.modkit.fixtures").fresh()
data.constants.badges = nil -- the fixture has its own; use the eight real ones
local function copy(from, changes)
  local out = {}
  for k, v in pairs(from) do out[k] = v end
  for k, v in pairs(changes) do out[k] = v end
  return out
end
local A = data.pokemon.FIXMON_A
data.pokemon.PIDGEOT = copy(A, { id = "PIDGEOT", name = "PIDGEOT", evolutions = {} })
data.pokemon.PIDGEY = copy(A, { id = "PIDGEY", name = "PIDGEY",
  evolutions = { { method = "LEVEL", level = 18, species = "PIDGEOT" } } })
data.pokemon.GENGAR = copy(A, { id = "GENGAR", name = "GENGAR", evolutions = {} })
data.pokemon.HAUNTER = copy(A, { id = "HAUNTER", name = "HAUNTER",
  evolutions = { { method = "TRADE", species = "GENGAR" } } })
data.pokemon.GASTLY = copy(A, { id = "GASTLY", name = "GASTLY",
  evolutions = { { method = "LEVEL", level = 25, species = "HAUNTER" } } })
data.encounters.ROUTE_3 = { grass = { rate = 20, buckets = { 128, 256 }, slots = {
  { level = 3, species = "PIDGEY" }, { level = 8, species = "PIDGEY" } } } }
data.encounters.ROUTE_1 = { grass = { rate = 20, buckets = { 256 }, slots = {
  { level = 3, species = "PIDGEY" } } } }
data.trainers.OPP_LASS = copy(select(2, next(data.trainers)), { id = "OPP_LASS", parties = {
  { { level = 9, species = "PIDGEY" } }, { { level = 14, species = "PIDGEY" } } } })
data.maps.VIRIDIAN_GYM = copy(data.maps.FIX_TOWN, { id = "VIRIDIAN_GYM", objects = {
  { trainerClass = "OPP_LASS", trainerParty = 1 }, { trainerClass = "OPP_LASS", trainerParty = 2 } } })

local run = T.sdk.loadMod("mods/kanto_level_caps", { data = data })
T.eq(#run.errors, 0, "loads clean (" .. tostring(run.errors[1]) .. ")")
local api = run.loader.exports.kanto_level_caps
local levels = api.levels

-- ------- the data file

T.eq(#levels.caps, 9, "a cap for none to eight badges")
T.eq(#levels.boost, 9, "and a boost for each")
for id, area in pairs(levels.areas) do
  for _, range in pairs(area) do
    T.check(range[1] <= range[2] and range[1] >= 1 and range[2] <= 100, id .. " range")
  end
end

-- ------- wild and trainer levels

local slots = data.encounters.ROUTE_3.grass.slots
T.eq(slots[1].level .. "-" .. slots[2].level, "10-14", "wild levels are stretched onto the range")
T.eq(data.encounters.ROUTE_1.grass.slots[1].level, 5, "a single level goes to the top")
T.eq(data.encounters.ROUTE_3.grass.rate, 20, "the encounter rate is kept")

local BADGES = { "BOULDERBADGE", "CASCADEBADGE", "THUNDERBADGE", "RAINBOWBADGE",
  "SOULBADGE", "MARSHBADGE", "VOLCANOBADGE", "EARTHBADGE" }
local function gameWith(badges, champion)
  local save = { inventory = {}, flags = { EVENT_BEAT_CHAMPION_RIVAL = champion } }
  for i = 1, badges do save.inventory[BADGES[i]] = 1 end
  return { data = data, save = save }
end
for i = 0, 8 do T.eq(api.capFor(gameWith(i)), 15 + 10 * i, i .. " badges") end
T.eq(api.capFor(gameWith(8, true)), 100, "champion")

-- ------- trainers' trade evolutions

-- the species a trainer's Pokemon has on a map whose trainers are all at one level
local function trainerForm(species, level)
  local range = levels.areas.VIRIDIAN_GYM.trainers
  levels.areas.VIRIDIAN_GYM.trainers = { level, level }
  local party = Runtime.call("trainer.party", function(_, _, p) return p end, "OPP_LASS", 1,
    { { level = 9, species = species } })
  levels.areas.VIRIDIAN_GYM.trainers = range
  return party[1].species .. " " .. party[1].level
end
local current = WorldAPI.current
WorldAPI.current = function() return { mapId = "VIRIDIAN_GYM" } end
T.eq(trainerForm("HAUNTER", 39), "HAUNTER 39", "no trade evolution below level 40")
T.eq(trainerForm("HAUNTER", 40), "GENGAR 40", "a trainer's own Haunter is a Gengar from 40")
T.eq(trainerForm("GASTLY", 46), "HAUNTER 46", "a Gastly is a Haunter first")
T.eq(trainerForm("GASTLY", 50), "GENGAR 50", "and a Gengar from 50")
WorldAPI.current = current

-- ------- experience

local said
local function award(game, mon, foeLevel)
  said = {}
  local battle = { game = game, sayNext = function(_, text) said[#said + 1] = text end }
  local result, announced
  Runtime.call("battle.exp_award", function(ctx) ctx.applyShare(mon, 1, true) end, {
    battle = battle, applyShare = function(m, split, announce)
      announced = announce
      result = { Experience.apply(data, m, A, foeLevel, false, split, false) }
    end })
  return result[2], announced
end
local plain = Experience.gainFor(A, 5, false, 1, false)
local mon = Pokemon.new(data, "PIDGEOT", 5)
T.eq(award(gameWith(0), mon, 5), plain * 2, "experience is boosted")
award(gameWith(0), mon, 100)
for _ = 1, 20 do award(gameWith(0), mon, 100) end
T.eq(mon.level, 15, "leveling stops at the cap")
T.eq(mon.exp, Growth.expForLevel(A.growthRate, 15, data.growth_rates), "with nothing banked")
local stat = mon.statExp.attack
local gained, announced = award(gameWith(0), mon, 5)
T.eq(gained, 0, "no experience at the cap")
T.check(not announced and mon.statExp.attack > stat, "quietly, but stat experience still counts")
award(gameWith(1), mon, 100)
T.check(mon.level > 15 and mon.level <= 25, "a badge lets it level again")
local over = Pokemon.new(data, "PIDGEOT", 40)
T.eq(award(gameWith(0), over, 50), 0, "a Pokemon above the cap gains nothing")
T.eq(over.level, 40, "and keeps its level")
T.eq(said[1], "PIDGEOT is at\nthe level cap!", "it says why")
award(gameWith(0), over, 50)
T.eq(#said, 0, "once")
T.eq(Experience.gainFor(A, 5, false, 1, false), plain, "the engine's own formula is untouched")

-- ------- rare candy

local function candy(game, target)
  local seen
  Runtime.call("item.use", function(_, _, _, t) seen = t.level end, game, nil, "RARE_CANDY", target)
  return seen
end
T.eq(candy(gameWith(0), { level = 15 }), 100, "Rare Candy refuses a capped Pokemon")
T.eq(candy(gameWith(1), { level = 15 }), 15, "and works below the cap")

-- ------- fishing

local function fish(mapId, level)
  return Runtime.call("encounter.fishing", function()
    return { species = "PIDGEY", level = level } end, "SUPER_ROD", mapId, {}).level
end
for _ = 1, 50 do
  local level = fish("ROUTE_12", 15)
  T.check(level >= 40 and level <= 46, "rods use the area's levels: " .. level)
end
T.eq(fish("ROUTE_1", 15), 15, "and never get worse")
T.eq(fish("PALLET_TOWN", 15), 15, "or change where nothing is wild")

T.finish("kanto_level_caps")
