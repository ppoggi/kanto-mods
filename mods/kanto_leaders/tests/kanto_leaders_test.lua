-- luajit mods/kanto_leaders/tests/kanto_leaders_test.lua   (from the repo root)
-- Needs no ROM: it runs on the engine's fixture dataset.
package.path = "./?.lua;./?/init.lua;" .. package.path
love = love or require("tests.love_stub")

local T = require("tests.modkit")
local BattleState = require("src.battle.BattleState")
local Pokemon = require("src.pokemon.Pokemon")
local Runtime = require("src.mods.Runtime")
local SaveData = require("src.core.SaveData")
local TrainerAI = require("src.battle.TrainerAI")

local teams = dofile("mods/kanto_leaders/teams.lua")
local moves = dofile("mods/kanto_moves/moves.lua")

-- ------- stand-ins for the parts of the original game the mods change

local data = require("tests.modkit.fixtures").fresh()
for id, move in pairs(moves) do
  if not move.name then
    data.moves[id] = { id = id, name = id, type = "NORMAL", power = 0, accuracy = 100, pp = 10,
      effect = "NO_ADDITIONAL_EFFECT" }
  end
end
for id, effect in pairs({ EXPLOSION = "EXPLODE_EFFECT", SLEEP_POWDER = "SLEEP_EFFECT",
    RECOVER = "HEAL_EFFECT", THUNDER_WAVE = "PARALYZE_EFFECT", REFLECT = "REFLECT_EFFECT",
    HARDEN = "DEFENSE_UP1_EFFECT" }) do
  data.moves[id].effect = effect
end
data.moves.SEISMIC_TOSS.power = 1
data.moves.EXPLOSION.power, data.moves.HYPER_BEAM.power = 250, 100

local function species(id)
  if data.pokemon[id] then return end
  local def = {}
  for key, value in pairs(data.pokemon.FIXMON_A) do def[key] = value end
  def.id, def.name, def.types, def.evolutions = id, id, { "NORMAL" }, {}
  data.pokemon[id] = def
end
local function trainer(id, parties)
  data.trainers[id] = { id = id, index = 1, name = id, baseMoney = 99, parties = parties,
    aiMods = { 1, 3 } }
end
local function filler(level) species("PIDGEY") return { { species = "PIDGEY", level = level } } end
species("WEEZING")
for class, rows in pairs(teams.gyms) do
  local party = {}
  for i, row in ipairs(rows) do
    species(row[1])
    party[i] = { species = row[1], level = 20 + i }
  end
  local parties = {}
  for i = 1, rows.party - 1 do parties[i] = filler(5) end
  parties[rows.party] = party
  trainer(class, parties)
end
for class, rows in pairs(teams.elite) do
  trainer(class, { filler(50) })
  for _, row in ipairs(rows) do species(row[1]) end
end
for _, list in ipairs({ teams.rematches, { teams.hardTeams.OPP_LORELEI } }) do
  for _, rows in ipairs(list) do
    for _, row in ipairs(rows) do species(row[1]) end
  end
end
local champions = {}
for id in pairs(teams.champion.moves) do
  species(id)
  champions[#champions + 1] = { species = id, level = 60 }
end
trainer("OPP_RIVAL3", { { unpack(champions, 1, 6) }, { unpack(champions, 4, 9) } })
for id in pairs(teams.rival.moves) do species(id) end
local rivalTeam = { { species = "PIDGEOTTO", level = 25 }, { species = "WARTORTLE", level = 25 } }
trainer("OPP_RIVAL1", { { { species = "SQUIRTLE", level = 5 } }, rivalTeam })
trainer("OPP_RIVAL2", { rivalTeam })
trainer("OPP_BROCK", { { { species = "PIDGEY", level = 12 } } })
data.maps.INDIGO_PLATEAU_LOBBY = {}
for key, value in pairs(data.maps.FIX_TOWN) do data.maps.INDIGO_PLATEAU_LOBBY[key] = value end
data.maps.INDIGO_PLATEAU_LOBBY.id = "INDIGO_PLATEAU_LOBBY"
data.maps.INDIGO_PLATEAU_LOBBY.objects = {}

local run = T.sdk.loadMods({ "mods/kanto_moves", "mods/kanto_leaders" }, { data = data })
T.eq(#run.errors, 0, "loads clean (" .. tostring(run.errors[1]) .. ")")
require("src.battle.TypeChart").load(data)
require("src.render.Font").load(data)

-- ------- the teams

local function checkMoves(who, list)
  T.eq(#list, 4, who .. " has four moves")
  local seen = {}
  for _, id in ipairs(list) do
    T.check(moves[id] and not seen[id], who .. " " .. id)
    seen[id] = true
  end
end
for class, rows in pairs(teams.gyms) do
  local party = data.trainers[class].parties[rows.party]
  T.eq(#party, #rows, class .. " keeps the size of the team")
  for i, row in ipairs(rows) do
    checkMoves(class .. " " .. row[1], row[2])
    for id, list in pairs(row.as or {}) do checkMoves(class .. " " .. id, list) end
    T.eq(table.concat(party[i].moves, " "), table.concat(row[2], " "), class .. " has new moves")
    T.eq(party[i].level, 20 + i, class .. " keeps the levels")
  end
end
T.eq(data.trainers.OPP_GIOVANNI.parties[1][1].moves, nil, "Team Rocket's fights keep their moves")
local top = 0
for class, rows in pairs(teams.elite) do
  T.eq(#data.trainers[class].parties[1], 5, class .. " has five Pokemon")
  for _, row in ipairs(rows) do
    checkMoves(class .. " " .. row[1], row[3])
    if row.hardMoves then checkMoves("Hard Mode " .. row[1], row.hardMoves) end
    if not teams.hardTeams[class] then
      T.check(row.hard > 100, row[1] .. " is above 100 in Hard Mode")
      top = math.max(top, row.hard)
    end
  end
end
for id, list in pairs(teams.champion.moves) do checkMoves(id, list) end
for class, rows in pairs(teams.hardTeams) do
  for _, row in ipairs(rows) do
    checkMoves("Hard Mode " .. class .. " " .. row[1], row[3])
    T.check(row[2] > 100, row[1] .. " is above 100 in Hard Mode")
  end
end
for i, rows in ipairs(teams.champion.hard) do
  local has = {}
  for _, row in ipairs(rows) do
    has[row[1]] = true
    T.check(teams.champion.moves[row[1]], row[1] .. " has moves")
  end
  T.eq(#rows, 6, "Hard Mode Champion team " .. i .. " has six")
  T.check(has.VENUSAUR and has.CHARIZARD and has.BLASTOISE, "with all three starters")
  T.check(rows[6][2] > top, "and the strongest Pokemon")
end
T.eq(#teams.rematches, 8, "all eight gym leaders return")
T.eq(data.trainers.OPP_BROCK.parties[1][1].level, 12, "Brock's first team is left alone")
for _, rows in ipairs(teams.rematches) do
  local parties = data.trainers[rows.class].parties
  T.eq(#parties[#parties], 6, rows.name .. " brings six to a Hard Mode fight")
  for _, row in ipairs(rows) do
    checkMoves(rows.name .. " " .. row[1], row[3])
    T.check(row[2] > 100, rows.name .. "'s " .. row[1] .. " is above 100")
  end
end

-- ------- the rival

local learnsets = dofile("mods/kanto_moves/learnsets.lua")
local extra = dofile("mods/kanto_moves/tutors.lua").extra
local BEFORE = { PIDGEOTTO = "PIDGEY", PIDGEOT = "PIDGEOTTO", RATICATE = "RATTATA",
  KADABRA = "ABRA", ALAKAZAM = "KADABRA", GYARADOS = "MAGIKARP", RHYDON = "RHYHORN",
  IVYSAUR = "BULBASAUR", VENUSAUR = "IVYSAUR", CHARMELEON = "CHARMANDER",
  CHARIZARD = "CHARMELEON", WARTORTLE = "SQUIRTLE", BLASTOISE = "WARTORTLE" }
-- the level a Pokemon could know a move from, or nil if it never could
local function knownFrom(id, move)
  local lowest, machine
  while id do
    local set = learnsets[id]
    for _, known in ipairs(set.start) do if known == move then return 1 end end
    for _, list in ipairs({ set.learn, set.tutors or {} }) do
      for _, row in ipairs(list) do
        if row[2] == move then lowest = math.min(lowest or 100, row[1]) end
      end
    end
    for _, other in ipairs(extra[move] or {}) do
      if other == id then lowest = math.min(lowest or 100, extra[move].level) end
    end
    for _, known in ipairs(set.machines or {}) do machine = machine or known == move end
    id = BEFORE[id]
  end
  return lowest or machine and 1
end
for id, rows in pairs(teams.rival.moves) do
  local last = 0
  for _, row in ipairs(rows) do
    T.check(row[1] > last, "the rival's " .. id .. " rows go up")
    last = row[1]
    local seen = {}
    T.check(#row[2] == 4 or #row[2] == 3 and row[1] < 15, id .. " has enough moves at " .. row[1])
    for _, move in ipairs(row[2]) do
      -- his Charmander has had Ember since the first battle
      local from = id == "CHARMANDER" and move == "EMBER" and 5 or knownFrom(id, move)
      T.check(moves[move] and not seen[move] and from and from <= row[1],
        id .. " can know " .. move .. " at " .. row[1] .. ", from " .. tostring(from))
      seen[move] = true
    end
  end
end

-- ------- levels

local function party(class, index, slots)
  return Runtime.call("trainer.party", function(_, _, original) return original end,
    class, index, slots or data.trainers[class].parties[index])
end
T.eq(party("OPP_LANCE", 1)[5].level, 62, "usual levels at first")
T.eq(party("OPP_LANCE", 1)[3].moves[1], "SURF", "and the usual moves")
local koga = party("OPP_KOGA", 1, { { species = "WEEZING", level = 50, moves = { "TACKLE" } } })
T.eq(table.concat(koga[1].moves, " "), table.concat(teams.gyms.OPP_KOGA[1].as.WEEZING, " "),
  "an evolved Koffing gets Weezing's moves")
local function rivalKnows(class, index, species, level)
  local slots = { { species = species, level = level, moves = { "SPLASH" } }, { species = "PIDGEY", level = 9 } }
  if level == 5 then slots[2] = nil end
  return table.concat(party(class, index, slots)[1].moves, " ")
end
T.eq(rivalKnows("OPP_RIVAL2", 1, "BLASTOISE", 40), "SURF ICE_BEAM BODY_SLAM WITHDRAW", "the rival's moves suit his level")
T.eq(rivalKnows("OPP_RIVAL2", 1, "BLASTOISE", 62), "SURF ICE_BEAM EARTHQUAKE BODY_SLAM", "and improve with it")
T.eq(rivalKnows("OPP_RIVAL1", 2, "SQUIRTLE", 8), "BUBBLE TACKLE TAIL_WHIP", "from the second battle on")
T.eq(rivalKnows("OPP_RIVAL1", 1, "SQUIRTLE", 5), "SPLASH", "but not in the first")
run.loader.modSave.kanto_leaders = { hard = true }
T.eq(party("OPP_LANCE", 1)[5].level, 110, "higher in Hard Mode")
T.eq(party("OPP_LANCE", 1)[3].moves[1], "HYDRO_PUMP", "with stronger moves where a row has them")
T.eq(party("OPP_LANCE", 1)[1].moves[1], "TIDEBREAKER", "and the usual ones where it has none")
T.eq(party("OPP_LORELEI", 1)[5].species, "ARTICUNO", "Lorelei brings Articuno")
T.eq(party("OPP_RIVAL3", 2)[6].species, "VENUSAUR", "the Champion ends with the right starter")
T.eq(party("OPP_RIVAL3", 2)[6].level, 112, "at level 112")
T.eq(party("OPP_MISTY", 1)[1].level, 21, "but not in the gyms")

-- ------- the choice of moves

local save = SaveData.newGame()
local game = { data = data, save = save,
  stack = { top = function() end, push = function() end, pop = function() end } }
save.party = { Pokemon.new(data, "PIDGEY", 50) }
local battle = BattleState.newTrainer(game, "OPP_LANCE", 1)
T.eq(battle.enemy.mon.level, 107, "a battle can start above level 100")
local function picks(list, roll)
  battle.enemy.curMoves = {}
  for i, id in ipairs(list) do battle.enemy.curMoves[i] = { id = id, pp = 10 } end
  return TrainerAI.chooseMove(battle.enemy, function(low, high) return roll == "low" and low or high end,
    battle).id
end
local me, foe = battle.player, battle.enemy
me.mon.stats.hp, me.mon.hp = 5000, 5000
foe.mon.stats.hp, foe.mon.hp = 400, 400
T.eq(picks({ "TREMOR", "TIDEBREAKER", "BOILOVER" }), "TIDEBREAKER", "the most damage wins")
T.eq(picks({ "HYPER_BEAM", "TIDEBREAKER" }), "TIDEBREAKER", "counting the turn spent resting")
T.eq(picks({ "TIDEBREAKER", "SLEEP_POWDER" }, "low"), "SLEEP_POWDER", "status moves are used at times")
T.eq(picks({ "TIDEBREAKER", "SLEEP_POWDER" }), "TIDEBREAKER", "but not always")
me.mon.status = "PAR"
T.eq(picks({ "TIDEBREAKER", "SLEEP_POWDER" }, "low"), "TIDEBREAKER", "nor when they would fail")
me.mon.status = nil
T.eq(picks({ "TIDEBREAKER", "RECOVER" }, "low"), "TIDEBREAKER", "no healing at full health")
foe.mon.hp = 100
T.eq(picks({ "TIDEBREAKER", "RECOVER" }, "low"), "RECOVER", "healing when hurt")
T.eq(picks({ "TREMOR", "EXPLOSION" }), "EXPLOSION", "blowing up as a last stand")
foe.mon.hp = 400
T.eq(picks({ "TREMOR", "EXPLOSION" }), "TREMOR", "and not before")
me.mon.hp = 1
T.eq(picks({ "TIDEBREAKER", "SLEEP_POWDER" }, "low"), "TIDEBREAKER", "a knockout comes first")
me.mon.hp = 5000
T.eq(picks({ "TREMOR", "SEISMIC_TOSS" }) ~= nil, true, "level damage is weighed too")
T.eq(picks({ "EXPLOSION" }), "EXPLOSION", "with nothing better, it uses what it has")

-- ------- Brock

local function usesLayer(index, class)
  local fight = BattleState.newTrainer(game, class or "OPP_BROCK", index)
  fight.enemy.curMoves = { { id = "TREMOR", pp = 10 }, { id = "TIDEBREAKER", pp = 10 } }
  local seen = {}
  for i = 1, 2 do
    seen[TrainerAI.chooseMove(fight.enemy, function(low, high) return i == 1 and low or high end,
      fight).id] = true
  end
  return not (seen.TREMOR and seen.TIDEBREAKER)
end
T.check(not usesLayer(1), "Brock chooses as he always did")
T.check(usesLayer(2), "but not in Hard Mode")
T.check(not usesLayer(1, "OPP_RIVAL1"), "the first rival battle is left alone")
T.check(usesLayer(2, "OPP_RIVAL1"), "the rival chooses well after that")
T.check(usesLayer(1, "OPP_RIVAL2"), "and in his later battles")

-- ------- Hard Mode lasts one challenge

local function enter(mapId, via)
  run.loader.modSave.kanto_leaders = { hard = true }
  Runtime.emit("map.entered", { mapId = mapId, via = via or "warp" })
  return run.loader.modSave.kanto_leaders.hard
end
T.check(enter("BRUNOS_ROOM"), "it goes on from room to room")
T.check(enter("INDIGO_PLATEAU_LOBBY", "boot"), "and after loading a save")
T.check(not enter("INDIGO_PLATEAU_LOBBY"), "it ends back in the lobby")
T.check(not enter("PALLET_TOWN"), "and at home")

T.finish("kanto_leaders")
