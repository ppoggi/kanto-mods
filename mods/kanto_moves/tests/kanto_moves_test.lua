-- luajit mods/kanto_moves/tests/kanto_moves_test.lua   (from the repo root)
-- Needs no ROM: it runs on the engine's fixture dataset.
package.path = "./?.lua;./?/init.lua;" .. package.path
love = love or require("tests.love_stub")

local T = require("tests.modkit")
local BattleState = require("src.battle.BattleState")
local MoveEffects = require("src.battle.MoveEffects")
local Pokemon = require("src.pokemon.Pokemon")
local Runtime = require("src.mods.Runtime")
local SaveData = require("src.core.SaveData")
local TypeChart = require("src.battle.TypeChart")

local ROOT = "mods/kanto_moves/"
local moves = dofile(ROOT .. "moves.lua")
local learnsets = dofile(ROOT .. "learnsets.lua")
local shops = dofile(ROOT .. "shops.lua")
local tutors = dofile(ROOT .. "tutors.lua")

-- ------- stand-ins for the parts of the original game the mod changes

local data = require("tests.modkit.fixtures").fresh()
local ORIGINAL_EFFECT = { SURF = "NO_ADDITIONAL_EFFECT", GUILLOTINE = "OHKO_EFFECT",
  FOCUS_ENERGY = "FOCUS_ENERGY_EFFECT" }
for id, move in pairs(moves) do
  if not move.name then
    data.moves[id] = { id = id, name = id, type = "NORMAL", power = 40, accuracy = 100, pp = 10,
      effect = ORIGINAL_EFFECT[id] or "NO_ADDITIONAL_EFFECT" }
  end
end
local matchups = data.type_chart.matchups
matchups[#matchups + 1] = { attacker = "GHOST", defender = "PSYCHIC_TYPE", multiplier = 0 }
matchups[#matchups + 1] = { attacker = "FIRE", defender = "ICE", multiplier = 20 }
local function species(id, kinds, more)
  local def = {}
  for key, value in pairs(data.pokemon.FIXMON_A) do def[key] = value end
  def.id, def.name, def.types, def.evolutions = id, id, kinds, {}
  for key, value in pairs(more or {}) do def[key] = value end
  data.pokemon[id] = def
end
species("ZUBAT", { "POISON", "FLYING" }, { evolutions = { { method = "LEVEL", level = 22, species = "GOLBAT" } } })
species("GOLBAT", { "POISON", "FLYING" })
species("SLOWBRO", { "WATER", "PSYCHIC_TYPE" })
for i, move in ipairs({ "DIG", "MEGA_PUNCH", "TOXIC" }) do
  data.items["TM_" .. move] = { id = "TM_" .. move, name = "TM0" .. i, price = 2000,
    machine = { kind = "TM", move = move, number = i } }
end
data.text_pointers.ViridianMart = { TEXT_VIRIDIANMART_CLERK = { mart = { "TM_DIG" } } }
data.text_pointers.CeladonMart2F = { TEXT_CELADONMART2F_CLERK2 = { mart = { "TM_MEGA_PUNCH" } } }

for i, id in ipairs({ "SQUIRTLE", "BULBASAUR", "CHARMANDER" }) do
  species(id, { "NORMAL" })
  data.trainers.OPP_RIVAL1 = data.trainers.OPP_RIVAL1 or { id = "OPP_RIVAL1", name = "RIVAL1", parties = {} }
  data.trainers.OPP_RIVAL1.parties[i] = { { species = id, level = 5 } }
end
data.trainers.OPP_RIVAL1.parties[4] = { { species = "ZUBAT", level = 9 }, { species = "SQUIRTLE", level = 8 } }

local run = T.sdk.loadMod("mods/kanto_moves", { data = data })
T.eq(#run.errors, 0, "loads clean (" .. tostring(run.errors[1]) .. ")")
TypeChart.load(data)
require("src.render.Font").load(data)

-- ------- the data files

local STATUS_ONLY = { status = true }
for id, move in pairs(moves) do
  T.check(data.move_effects[data.moves[id].effect] ~= nil, id .. " has a known effect")
  T.check(tutors.fees[move.fee] ~= nil, id .. " has a fee")
  local power = data.moves[id].power
  if move.name and not STATUS_ONLY[move.category] and power < 40 then
    T.check(move.note ~= nil, id .. " is weak only if it does something else")
  end
end
local count = 0
for id, set in pairs(learnsets) do
  count = count + 1
  T.check(#set.start <= 4, id .. " starts with at most four moves")
  local last = 1
  for _, row in ipairs(set.learn) do
    T.check(moves[row[2]] ~= nil and row[1] >= last and row[1] <= 100, id .. " " .. row[2])
    last = row[1]
  end
  for _, list in ipairs({ set.start, set.machines }) do
    for _, move in ipairs(list) do T.check(moves[move] ~= nil, id .. " " .. move) end
  end
end
T.eq(count, 151, "every Pokemon has a learnset")
local kinds = {}
for _, tutor in ipairs(tutors.tutors) do
  T.check(not kinds[tutor.type], tutor.type .. " has one tutor")
  kinds[tutor.type] = true
end
for id, move in pairs(moves) do T.check(kinds[move.type], id .. " has a tutor") end

-- ------- battles

local save = SaveData.newGame()
local game = { data = data, save = save,
  stack = { top = function() end, push = function() end, pop = function() end } }
local rolls -- nil gives the lowest roll: everything hits and every effect lands
local function rng(low, high)
  if rolls then return rolls(low, high) end
  return low or 0
end
local function battle(mine, theirs, level)
  save.party = { Pokemon.new(data, mine or "GOLBAT", level or 50), Pokemon.new(data, "ZUBAT", 50) }
  local b = BattleState.newWild(game, theirs or "GOLBAT", 50)
  b.rng = rng
  for _, side in ipairs({ b.player, b.enemy }) do
    side.mon.stats.hp, side.mon.hp = 4000, 4000
    side.critBaseSpeed = 0 -- no critical hits
    side.curMoves = { { id = "SURF", pp = 10 } }
  end
  b.queue = {}
  return b
end
local said
local function drain(b) -- run everything queued, noting what it says
  said = said or {}
  while #b.queue > 0 do
    local row = table.remove(b.queue, 1)
    if row.text then said[#said + 1] = row.text end
    if row.fn then
      b.nextInsert = 0
      row.fn()
    end
  end
end
local function use(b, id, user, target)
  said, b.nextInsert = {}, 0
  user, target = user or b.player, target or b.enemy
  local before = target.mon.hp
  user.kept = user.kept or {}
  user.kept[id] = user.kept[id] or { id = id, pp = 10 }
  b:performMove(user, target, user.kept[id])
  drain(b)
  return before - target.mon.hp
end
local function heard(text)
  for _, line in ipairs(said) do if line:find(text, 1, true) then return true end end
  return false
end
local function endTurn(b)
  said, b.nextInsert = {}, 0
  b:endOfTurn()
  drain(b)
end

local b = battle("GOLBAT", "SLOWBRO")
T.check(use(b, "HAUNT") > 0, "Ghost moves hit Psychic Pokemon")
T.eq(TypeChart.effectiveness("GHOST", { "PSYCHIC_TYPE" }), 20, "for double")
T.check(b.enemy.confusedTurns ~= nil, "Haunt confuses")
use(b, "VENOM_LANCE")
T.eq(b.enemy.mon.status, "PSN", "Venom Lance poisons")

for move, stat in pairs({ TREMOR = "speed", CONSTRICT = "speed", SLAM = "defense",
    SCALE_DUST = "accuracy", PSYCHIC_M = "special" }) do
  b = battle()
  use(b, move)
  T.eq(b.enemy.stages[stat], -1, move .. " lowers " .. stat)
end
rolls = function(low, high) return high end
b = battle()
b.enemy.stages.evasion = -6
b.player.xAccuracy = true -- so only the side effect depends on the roll
use(b, "CONSTRICT")
T.eq(b.enemy.stages.speed, -1, "Constrict always lowers Speed")
use(b, "SLAM")
T.eq(b.enemy.stages.defense or 0, 0, "Slam does not always lower Defense")
rolls = nil

b = battle()
for _, case in ipairs({ { "BODY_SLAM", 4 }, { "EARTHQUAKE", 4, true }, { "DOUBLE_EDGE", 3 },
    { "THUNDERBOLT", 4 }, { "PSYCHIC_M", 4 } }) do
  if not case[3] then
    local hp = b.player.mon.hp
    local dealt = use(b, case[1])
    T.eq(hp - b.player.mon.hp, math.floor(dealt / case[2]), case[1] .. " recoil")
  end
end
b = battle()
use(b, "WYRM_BREATH")
T.eq(4000 - b.player.mon.hp, 500, "Wyrm Breath costs an eighth of full health")

rolls = function(_, high) return high end
for move, cost in pairs({ JUMP_KICK = 500, HI_JUMP_KICK = 1000 }) do
  b = battle()
  use(b, move)
  T.eq(4000 - b.player.mon.hp, cost, move .. " hurts on a miss")
end
rolls = nil

b = battle()
b.enemy.mon.hp = 1
use(b, "HYPER_BEAM")
T.check(b.player.mustRecharge, "Hyper Beam rests even after a knockout")

b = battle()
use(b, "HAMMER_KICK")
T.eq(b.player.stages.defense, -1, "Hammer Kick lowers its user's Defense")
b.player.stages.defense = -6
T.check(use(b, "HAMMER_KICK") > 0 and not heard("Nothing"), "quietly once it cannot go lower")

b = battle("GOLBAT", "SLOWBRO")
local function onTypes(move, ...)
  b.enemy.curTypes = { ... }
  return use(b, move)
end
local even = onTypes("BOILOVER", "NORMAL")
local wet = onTypes("BOILOVER", "WATER")
T.check(math.abs(wet - 2 * even) <= 2, "Boilover is strong against Water")
T.check(math.abs(onTypes("BOILOVER", "WATER", "ICE") - 4 * even) <= 4, "a second type still counts")
T.check(onTypes("FLAMETHROWER", "WATER") < onTypes("FLAMETHROWER", "NORMAL"), "other Fire moves are not")

-- power that changes
b = battle("GOLBAT", "GOLBAT", 100)
local first, second, third = use(b, "CINDER_RUSH"), use(b, "CINDER_RUSH"), use(b, "CINDER_RUSH")
T.check(first > second and second > third, "Cinder Rush fades")
T.eq(use(b, "CINDER_RUSH"), third, "to a floor")
use(b, "SURF")
T.eq(use(b, "CINDER_RUSH"), first, "and recovers after another move")

b = battle("GOLBAT", "GOLBAT", 100)
first = use(b, "WYRM_WRATH")
T.eq(b:menuLockedAction(b.player), b.player.kept.WYRM_WRATH, "Wyrm Wrath locks its user in")
second = use(b, "WYRM_WRATH")
T.check(not b.player.mustRecharge, "without resting early")
third = use(b, "WYRM_WRATH")
T.check(first < second and second < third, "Wyrm Wrath grows")
T.eq(b.player.kept.WYRM_WRATH.pp, 9, "for one PP")
T.eq(b:menuLockedAction(b.player).special, "recharge", "then its user rests")
T.check(not b.player.confusedTurns, "without confusion")

-- traps
b = battle()
use(b, "WRAP")
T.check(b.enemy.moveTrap and not b.player.trappingTurns, "Wrap traps without holding")
T.check(b:fightLockedAction(b.enemy) == nil, "so the target can act")
local hp = b.enemy.mon.hp
endTurn(b)
T.eq(hp - b.enemy.mon.hp, 250, "it hurts each turn")
for _ = 1, 6 do endTurn(b) end
T.eq(hp - b.enemy.mon.hp, 1000, "for four turns")
b = battle()
use(b, "CLAMP", b.enemy, b.player)
b.queue, said = {}, {}
b:resolveSwitch(save.party[2])
drain(b)
T.check(heard("is trapped!") and b.player.mon == save.party[1], "a trapped Pokemon cannot switch")
b.enemy.mon.hp = 0
b:resolveSwitch(save.party[2])
T.check(not b.player.moveTrap, "until the trapper is gone")

-- Bide
b = battle()
local plain = use(b, "SURF", b.enemy, b.player)
use(b, "BIDE")
T.eq(b:fightLockedAction(b.player).special, "bide", "Bide braces")
T.eq(use(b, "SURF", b.enemy, b.player), math.floor(plain / 2), "taking half damage")
hp, b.nextInsert = b.enemy.mon.hp, 0
b:continueBide(b.player, b.enemy)
T.eq(hp - b.enemy.mon.hp, math.floor(plain / 2) * 2, "and gives back double")

-- Rage
b = battle()
use(b, "RAGE")
T.check(b:menuLockedAction(b.player) == nil, "Rage does not lock")
use(b, "SURF", b.enemy, b.player)
T.eq(b.player.stages.attack, 1, "a hit raises Attack")
use(b, "SURF")
use(b, "SURF", b.enemy, b.player)
T.eq(b.player.stages.attack, 1, "until another move is used")

-- Skull Bash
b = battle()
T.eq(use(b, "SKULL_BASH"), 0, "Skull Bash waits a turn")
T.eq(b.player.stages.defense, 1, "raising Defense")
T.eq(b:menuLockedAction(b.player), b.player.kept.SKULL_BASH, "it is locked in")
T.check(use(b, "SKULL_BASH") > 0, "then hits")
T.eq(b.player.kept.SKULL_BASH.pp, 9, "for one PP")
T.check(b:menuLockedAction(b.player) == nil, "and is free again")
use(b, "SKULL_BASH")
b:clearVolatiles(b.player, false)
Runtime.emit("battle.turn_started", { battle = b })
T.eq(use(b, "SKULL_BASH"), 0, "a lost charge starts over")

-- freezing
local frz = data.statuses.FRZ
b = battle()
b.player.mon.status = "FRZ"
rolls = function() return 200 end
frz.beforeMove(b.player, rng, b)
T.eq(b.player.mon.status, "FRZ", "a frozen Pokemon stays frozen")
rolls = nil
local acts = frz.beforeMove(b.player, rng, b)
T.check(b.player.mon.status == nil and not acts, "or thaws and loses the turn")
b.player.mon.status, b.player.mustRecharge = "FRZ", true
endTurn(b)
T.check(not b.player.mustRecharge, "a frozen Pokemon does not wait to rest first")

-- critical hits and accuracy
local seen
Runtime.call("battle.crit", function(c) seen = c.ruleset.focusEnergyBug end,
  { attacker = { focusEnergy = true }, ruleset = { focusEnergyBug = true } })
T.eq(seen, false, "Focus Energy helps")
Runtime.call("battle.accuracy", function(c) seen = c.user.xAccuracy end,
  { move = data.moves.GUILLOTINE, user = { xAccuracy = true } })
T.check(not seen, "X Accuracy does not help a knockout move")
Runtime.call("battle.accuracy", function(c) seen = c.user.xAccuracy end,
  { move = data.moves.SURF, user = { xAccuracy = true } })
T.check(seen, "but still helps others")
T.eq(data.moves.EARTHQUAKE.counterable, true, "Counter answers physical moves")
T.eq(data.moves.SURF.counterable, false, "and no special ones")
T.check(MoveEffects.RECORDS.TRAPPING_EFFECT ~= nil, "the engine's own effects are left alone")

-- ------- shops

local dig, tremor = data.items.TM_DIG, data.items.TM_TREMOR
local viridian = data.text_pointers.ViridianMart.TEXT_VIRIDIANMART_CLERK.mart
T.eq(table.concat(viridian, " "), "TM_DIG TM_TREMOR TM_EARTHQUAKE", "a shop gains TMs")
T.eq(dig.price, 2000, "TMs keep their resale value")
T.check(tremor.price / 2 <= 2500 and tremor.machine.number > 3, "new TMs are worth little")

local ShopMenu = require("src.ui.ShopMenu")
save.inventory, save.money = { TM_TOXIC = 1 }, 100000
local shelf = data.text_pointers.CeladonMart2F.TEXT_CELADONMART2F_CLERK2.mart
local menu = ShopMenu.new(game, viridian)
menu.items[1].onSelect()
T.eq(dig.price .. dig.name, "16000DIG", "buying shows the move and its price")
menu.items[2].onSelect()
T.eq(dig.price .. dig.name, "2000TM01", "selling does not")
menu.items[1].onSelect()
ShopMenu.new(game, shelf)
T.eq(dig.price, 2000, "a shop left open is put right by the next")
T.eq(ShopMenu.kantoMovesNew ~= ShopMenu.new, true, "the shop is wrapped once")
T.check(run.loader.modSave.kanto_moves.found.TM_TOXIC, "a TM in the bag is remembered")

local label = run.loader.exports.kanto_moves.machineLabel
local function row(id, text) return label(data, { value = id, label = text or data.items[id].name }) end
T.eq(row("TM_DIG"), "TM01 DIG", "item lists name a TM's move")
local long = row("TM_MEGA_PUNCH")
T.eq(long, "TM02 MEGA_PU.", "a long name is cut short")
T.eq(row("TM_DIG", "DIG"), nil, "a list that names the move is left alone")
T.eq(label(data, { cancel = true, label = "CANCEL" }), nil, "so is CANCEL")
local ListMenu = require("src.ui.ListMenu")
local bag = { game = game, scroll = 0, rows = 4, items = { { value = "TM_DIG", label = "TM01" } } }
local drawRows = ListMenu.kantoMovesDraw
T.check(drawRows ~= ListMenu.drawItemBox, "item lists are wrapped once")
setmetatable(bag, { __index = ListMenu })
bag:drawItemBox()
T.eq(bag.items[1].label, "TM01", "only the drawing changes")

-- ------- tutors

local lessons = run.loader.exports.kanto_moves.lessons
local function taught(id, level, kind, known)
  local out = {}
  for _, row in ipairs(lessons(data, { species = id, level = level, moves = known or {} }, kind)) do
    out[row.id] = row.level
  end
  return out
end
T.eq(taught("GOLBAT", 50, "GHOST").CONFUSE_RAY ~= nil, true, "a tutor teaches moves of its type")
T.check(taught("GOLBAT", 5, "FLYING").DRILL_PECK == nil, "none the Pokemon has not reached")
T.check(taught("GOLBAT", 100, "FLYING").FLY == nil, "no HMs")
local wing = taught("GOLBAT", 100, "FLYING").WING_ATTACK
T.check(wing, "level-up moves can be learned again, even ones sold as TMs")
T.check(taught("GOLBAT", 100, "FLYING", { { id = "WING_ATTACK" } }).WING_ATTACK == nil,
  "but not one it knows")
for move in pairs(tutors.extra) do
  for _, shop in ipairs(shops.shops) do
    for _, row in ipairs(shop) do T.check(row[1] ~= move, move .. " is not a cheap TM") end
  end
end

-- ------- learnsets keep the order moves should come in

for _, line in ipairs({ { "SQUIRTLE", "WARTORTLE", "BLASTOISE" }, { "CHARMANDER", "CHARMELEON", "CHARIZARD" },
  { "BULBASAUR", "IVYSAUR", "VENUSAUR" }, { "GEODUDE", "GRAVELER", "GOLEM" }, { "OMANYTE", "OMASTAR" },
  { "WEEDLE", "BEEDRILL" }, { "PARAS", "PARASECT" }, { "VENONAT", "VENOMOTH" }, { "KRABBY", "KINGLER" } }) do
  for i = 2, #line do
    local before = {}
    for _, row in ipairs(learnsets[line[i - 1]].learn) do before[row[2]] = row[1] end
    for _, row in ipairs(learnsets[line[i]].learn) do
      local level = before[row[2]]
      T.check(not level or line[i] == "BEEDRILL" or level <= row[1],
        line[i] .. " does not learn " .. row[2] .. " before " .. line[i - 1])
    end
  end
end
for _, id in ipairs({ "RAICHU", "CLEFABLE", "NINETALES", "WIGGLYTUFF", "ARCANINE" }) do
  T.eq(#learnsets[id].learn, 0, id .. " learns nothing more by level")
end

-- ------- the first rival battle

local STARTER_TYPE = { SQUIRTLE = "WATER", BULBASAUR = "GRASS", CHARMANDER = "FIRE" }
local function hasOwnType(id, known)
  for _, move in ipairs(known) do if moves[move].type == STARTER_TYPE[id] then return true end end
  return false
end
for i = 1, 3 do
  local mon = data.trainers.OPP_RIVAL1.parties[i][1]
  T.check(hasOwnType(mon.species, mon.moves), "the rival's " .. mon.species .. " has a move of its type")
  T.check(not hasOwnType(mon.species, Pokemon.movesAtLevel(data.pokemon[mon.species], 5)),
    "yours does not")
end
T.eq(data.trainers.OPP_RIVAL1.parties[4][2].moves, nil, "his later teams keep the usual moves")

-- ------- the status screen and the battle box

local Font = require("src.render.Font")
local SummaryMenu = require("src.ui.SummaryMenu")
local drawn
local draw = Font.draw
Font.draw = function(text, x, y) drawn[#drawn + 1] = ("%s@%d,%d"):format(text, x, y) end
local function shows(text)
  for _, line in ipairs(drawn) do if line == text then return true end end
  return false
end
local key
local mon = Pokemon.new(data, "ZUBAT", 30)
mon.moves = { { id = "GUST", pp = 5 }, { id = "TOXIC", pp = 5 } }
local summary = setmetatable({ mon = mon, page = 1, whiteHold = 0, game = { data = data,
  save = { player = { id = 1, name = "RED" }, options = {} },
  input = { wasPressed = function(_, name) return name == key end } } }, SummaryMenu)
local function press(name) key = name summary:update(0) key = nil end
press("down")
T.eq(summary.kantoMove, nil, "the first page has no cursor")
summary.page = 2
data.moves.TOXIC.power = 0
drawn = {}
summary:draw()
T.check(shows("SPEC@120,72") and shows("FLYING@16,80"), "each move shows its kind and type")
T.check(shows("STAT@120,88"), "so does a status move")
T.check(not shows("SPECIAL@72,32"), "experience comes first")
press("down")
drawn = {}
summary:draw()
T.check(shows("SPECIAL@72,32") and shows(("POWER%5d@72,40"):format(moves.GUST.power or data.moves.GUST.power)), "down shows the first move")
press("down")
drawn = {}
summary:draw()
T.check(shows("POWER   --@72,40"), "a status move has no power")
press("down")
T.eq(summary.kantoMove, 0, "past the last move is the experience again")

local box = setmetatable({ phase = "moveSelect", moveIndex = 1, data = data, shown = {},
  player = { curMoves = mon.moves } }, { __index = BattleState })
drawn = {}
box:drawTextArea()
T.check(shows("SPEC@48,72"), "the battle box names the kind")
drawn = {}
TypeChart.displayName("FLYING", data)
T.eq(#drawn, 0, "and only the battle box")
Font.draw = draw

T.finish("kanto_moves")
