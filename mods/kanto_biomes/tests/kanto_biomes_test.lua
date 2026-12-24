-- luajit mods/kanto_biomes/tests/kanto_biomes_test.lua   (from the repo root)
-- Needs no ROM: Kanto's species, map and palette ids come from the tracked
-- import manifests, on top of the engine's fixture dataset.
package.path = "./?.lua;./?/init.lua;" .. package.path
love = love or require("tests.love_stub")

local T = require("tests.modkit")
local Runtime = require("src.mods.Runtime")
local Json = require("src.link.Json")
local WorldAPI = require("src.world.WorldAPI")
local Overworld = require("src.world.OverworldController")

local file = assert(io.open("tools/rom_manifest.json"))
local kanto = Json.decode(file:read("*a"))
file:close()

local function set(list)
  local out = {}
  for _, id in ipairs(list) do out[id] = true end
  return out
end

-- ------- a synthetic Kanto: every species, and three maps with wild tables

local data = require("tests.modkit.fixtures").fresh()
for i, id in ipairs(kanto.dexOrder) do
  local mon = {}
  for k, v in pairs(data.pokemon.FIXMON_C) do mon[k] = v end
  mon.id, mon.name, mon.dex, mon.index = id, id, i, i
  data.pokemon[id] = mon
end
local function flat(level, species)
  return { rate = 256, slots = { { level = level, species = species } }, buckets = { 256 } }
end
data.encounters.ROUTE_1 = { grass = flat(3, "FIXMON_A") }
data.encounters.ROUTE_7 = { grass = flat(20, "FIXMON_B") }
data.encounters.ROUTE_20 = { water = flat(35, "FIXMON_B") }
data.encounters.PALLET_TOWN = { grass = flat(3, "FIXMON_A") }
data.encounters.VICTORY_ROAD_1F = { grass = { rate = 256, buckets = { 128, 256 },
  slots = { { level = 22, species = "FIXMON_A" }, { level = 43, species = "FIXMON_B" } } } }
data.encounters.CERULEAN_CAVE_B1F = { grass = flat(60, "FIXMON_A") }
for _, id in ipairs({ "CERULEAN_CAVE_B1F", "SEAFOAM_ISLANDS_B4F" }) do
  local map = {}
  for k, v in pairs(data.maps.FIX_TOWN) do map[k] = v end
  map.id = id
  data.maps[id] = map
end
for _, id in ipairs({ "PSYCHIC_M", "SUBMISSION", "HYPER_BEAM", "THUNDER_WAVE" }) do
  local move = {}
  for k, v in pairs(select(2, next(data.moves))) do move[k] = v end
  move.id, move.name, move.pp = id, id, 7
  data.moves[id] = move
end


-- Viridian as the real map is where the patches go, Pewter with a different
-- layout, to show a mismatch leaves the town alone
local towns = dofile("mods/kanto_biomes/towns.lua")
local function town(id, matches)
  local blocks = {}
  for i = 1, 20 * 18 do blocks[i] = 1 end
  if matches then
    for _, s in ipairs(towns.towns[id].grass) do blocks[s[2] * 20 + s[1] + 1] = s[3] end
  end
  local map = {}
  for k, v in pairs(data.maps.FIX_TOWN) do map[k] = v end
  map.id, map.width, map.height, map.blocks = id, 20, 18, blocks
  map.warps, map.signs, map.objects, map.connections = {}, {}, {}, {}
  data.maps[id] = map
end
town("VIRIDIAN_CITY", true)
town("PEWTER_CITY", false)

-- a map raised far past what lives there, for the evolving rule
data.encounters.ROUTE_5 = { grass = flat(40, "FIXMON_A") }
data.encounters.SAFARI_ZONE_NORTH = { grass = flat(50, "FIXMON_A") }
data.encounters.POKEMON_TOWER_3F = { grass = flat(40, "FIXMON_A") }
local function evolves(from, to, level)
  data.pokemon[from].evolutions = { { method = "LEVEL", level = level, species = to } }
end
evolves("PIDGEY", "PIDGEOTTO", 18)
evolves("PIDGEOTTO", "PIDGEOT", 36)
evolves("IVYSAUR", "VENUSAUR", 32)
evolves("GASTLY", "HAUNTER", 25)

local run = T.sdk.loadMod("mods/kanto_biomes", { data = data })
T.eq(#run.errors, 0, "loads clean (" .. tostring(run.errors[1]) .. ")")
local api = run.loader.exports.kanto_biomes
local options = { share = 100, colors = true, banner = true }
run.loader.modOptions.kanto_biomes = options

-- ------- the data file

-- rods stop at level 23, where the original game already hooks these
local ROD_FLOOR = { POLIWHIRL = 23, SEAKING = 23, GOLDUCK = 23 }

local mapIds, species, palettes = set({}), set(kanto.dexOrder), set(kanto.paletteOrder)
for id in pairs(kanto.maps) do mapIds[id] = true end

-- a species must not appear below the level it evolves at
local EVOLVED = {
  -- the original game has Metapod and Kakuna from level 4
  METAPOD = 4, BUTTERFREE = 10, KAKUNA = 4, BEEDRILL = 10, PIDGEOTTO = 18,
  RATICATE = 20, FEAROW = 20, ARBOK = 22, SANDSLASH = 22, NIDORINA = 16,
  NIDORINO = 16, GOLBAT = 22, GLOOM = 21, PARASECT = 24, VENOMOTH = 31,
  DUGTRIO = 26, GOLDUCK = 33, PRIMEAPE = 28, POLIWHIRL = 25, MACHOKE = 28,
  WEEPINBELL = 21, TENTACRUEL = 30, GRAVELER = 25, RAPIDASH = 40, SLOWBRO = 37,
  MAGNETON = 30, DODRIO = 31, DEWGONG = 34, MUK = 38, HAUNTER = 25, HYPNO = 26,
  KINGLER = 28, ELECTRODE = 30, MAROWAK = 28, WEEZING = 35, SEADRA = 32,
  IVYSAUR = 16, VENUSAUR = 32, CHARMELEON = 16, CHARIZARD = 36, WARTORTLE = 16,
  BLASTOISE = 36, PIDGEOT = 36, KADABRA = 16,
  SEAKING = 33, PERSIAN = 28, RHYDON = 42, GYARADOS = 20, DRAGONAIR = 30,
}

local poolSpecies, owner = {}, {}
for id, biome in pairs(api.biomes) do
  for _, mapId in ipairs(biome.maps) do
    T.check(mapIds[mapId], id .. " map exists: " .. mapId)
    T.check(not owner[mapId], mapId .. " has only one biome")
    owner[mapId] = id
  end
  T.check(biome.palette == nil or palettes[biome.palette], id .. " palette exists")
  T.check(#biome.name <= 18, id .. " name fits the screen")
  for _, terrain in ipairs({ "land", "water" }) do
    local always = biome[terrain] == nil
    for _, row in ipairs(biome[terrain] or {}) do
      T.check(species[row[1]], id .. " species exists: " .. row[1])
      if not row[3] and not row[4] then always = true end
      if row.only then
        for _, mapId in ipairs(row.only) do
          T.check(owner[mapId] == id or set(biome.maps)[mapId], id .. " only: " .. mapId)
        end
      end
      -- the elite caves are above every evolution level
      if EVOLVED[row[1]] and id ~= "ELITE" then
        local floor = terrain == "water" and ROD_FLOOR[row[1]] or EVOLVED[row[1]]
        T.check((row[3] or 1) >= floor, id .. " level floor: " .. row[1])
      end
      poolSpecies[row[1]] = true
    end
    T.check(always, id .. " " .. terrain .. " has a row for every level")
  end
end
for id, moves in pairs(api.biomes.ELITE.kantoMoves) do
  T.check(api.biomes.ELITE.moves[id], id .. " has a set without Kanto Moves too")
  T.eq(#moves, 4, id .. " has four moves with Kanto Moves")
end
for id, moves in pairs(api.biomes.ELITE.moves) do
  T.check(species[id], "move set species exists: " .. id)
  T.eq(#moves, 4, id .. " has four moves")
end
for _, terrain in ipairs({ "land", "water" }) do
  for _, row in ipairs(api.biomes.ELITE[terrain]) do
    T.check(api.biomes.ELITE.moves[row[1]], row[1] .. " has a move set")
  end
end
for _, id in ipairs({ "SAFFRON_CITY", "LAVENDER_TOWN", "PALLET_TOWN", "CINNABAR_ISLAND" }) do
  T.check(not owner[id], id .. " has no biome")
end
for i = 1, 25 do
  T.check(owner["ROUTE_" .. i], "ROUTE_" .. i .. " has a biome")
end

-- everything lives in a biome except the starters' first forms and the legendaries
local absent = set({ "BULBASAUR", "CHARMANDER", "SQUIRTLE",
  "ARTICUNO", "ZAPDOS", "MOLTRES", "MEWTWO" })
for _, id in ipairs(kanto.dexOrder) do
  T.eq(poolSpecies[id] or false, not absent[id], id .. (absent[id] and " is not wild" or " is in a biome"))
end

-- ------- real rolls through the engine's own rollEncounter

local function roll(mapId, terrain, count)
  local def = data.encounters[mapId]
  if terrain == "water" then def = { grass = def.water } end
  local counts, levels = {}, {}
  for _ = 1, count do
    local enc = Overworld.rollEncounter({ map = { id = mapId } }, def, terrain)
    if enc then
      counts[enc.species] = (counts[enc.species] or 0) + 1
      levels[enc.level] = true
    end
  end
  return counts, levels
end

math.randomseed(1)
local N = 20000
local r1, l1 = roll("ROUTE_1", "grass", N)
local r7, l7 = roll("ROUTE_7", "grass", N)
T.check(r1.PIDGEY and r7.PIDGEY and r1.NIDORAN_M and r7.NIDORAN_M,
  "two routes in one biome share a pool")
T.check(not r1.FIXMON_A and not r7.FIXMON_B, "the maps' own species are replaced")
T.check(l1[3] and not l1[20] and l7[20] and not l7[3], "each map keeps its own levels")
T.check(not r1.PIDGEOTTO and r7.PIDGEOTTO, "evolved forms wait for higher levels")
T.check(roll("ROUTE_20", "water", 500).TENTACOOL, "surfing uses the water pool")
T.eq(roll("PALLET_TOWN", "grass", 100).FIXMON_A, 100, "a map with no biome is untouched")

-- ------- rarity

data.encounters.ROUTE_23 = { grass = { rate = 256, buckets = { 250, 256 },
  slots = { { level = 26, species = "FIXMON_A" }, { level = 43, species = "FIXMON_B" } } } }
do
  local count, lowest = 0, 100
  for _ = 1, 60000 do
    local enc = Overworld.rollEncounter({ map = { id = "ROUTE_23" } },
      data.encounters.ROUTE_23, "grass")
    if enc.species == "CHARIZARD" then
      count, lowest = count + 1, math.min(lowest, enc.level)
    end
  end
  T.check(math.abs(count / 60000 - 0.01) < 0.002,
    "a 1% Pokemon is 1% even if few encounters reach its level: " .. count / 600)
  T.eq(lowest, 36, "and its level is raised to its minimum")
end

-- ------- outgrown Pokemon

local world = WorldAPI.new({ data = data }, "test")
local function near(mapId, terrain, counts, label)
  local dist, total = world:effectiveEncounters(mapId, terrain).dist, 0
  for _, w in pairs(dist) do total = total + w end
  T.check(math.abs(total - 256) < 1e-6, label .. ": weights keep their total")
  local worst = 0
  for id in pairs(dist) do
    worst = math.max(worst, math.abs(dist[id] / total - (counts[id] or 0) / N))
  end
  for id in pairs(counts) do T.check(dist[id], label .. ": previewed " .. id) end
  T.check(worst < 0.02, label .. ": preview matches rolls, off by " .. worst)
end

do
  local r5 = roll("ROUTE_5", "grass", N)
  T.check(r5.PIDGEY and r5.PIDGEOTTO and not r5.PIDGEOT, "an outgrown Pokemon appears in both forms")
  local before = api.biomes.GRASSLAND.land[1][2]
  local own = api.biomes.GRASSLAND.land[2][2]
  T.check(math.abs(r5.PIDGEY / r5.PIDGEOTTO - (before / 2) / (own + before / 2)) < 0.12,
    "half of them evolved: " .. r5.PIDGEY .. " to " .. r5.PIDGEOTTO)
  near("ROUTE_5", "grass", r5, "ROUTE_5")
  local north = roll("SAFARI_ZONE_NORTH", "grass", N)
  T.check(north.PIDGEY and north.PIDGEOTTO and north.PIDGEOT, "all three if two are outgrown")
  T.check(not north.CATERPIE and not north.METAPOD, "early bugs stay in the early game")
  T.check(north.IVYSAUR and math.abs(north.VENUSAUR / N - 0.01) < 0.004,
    "but a 1% Pokemon stays at 1%")
  local tower = roll("POKEMON_TOWER_3F", "grass", N)
  T.check(tower.GASTLY and tower.HAUNTER and not tower.KOFFING and not tower.MAGMAR,
    "the Tower keeps Gastly and leaves poison and fire to the Mansion")
end

-- ------- elite cave

local FULLY_EVOLVED = set({ "GOLBAT", "DUGTRIO", "GOLEM", "MACHAMP", "RHYDON", "HYPNO",
  "WEEZING", "MUK", "ARCANINE", "MAGMAR", "ELECTABUZZ", "ALAKAZAM", "GENGAR", "SNORLAX",
  "KABUTOPS", "OMASTAR", "AERODACTYL", "DRAGONITE", "MEW", "SLOWBRO", "GYARADOS", "LAPRAS" })

local vr, vrLevels = roll("VICTORY_ROAD_1F", "indoor", N)
local cc = roll("CERULEAN_CAVE_B1F", "indoor", N)
for _, id in ipairs({ "land", "water" }) do
  for _, row in ipairs(api.biomes.ELITE[id]) do
    T.check(FULLY_EVOLVED[row[1]], row[1] .. " is fully evolved")
  end
end
T.check(vr.GOLBAT and vr.DRAGONITE and not vr.ZUBAT, "Victory Road uses the elite pool")
T.check(cc.MEW and not vr.MEW, "Mew is only in Cerulean Cave")
T.check(vrLevels[40] and vrLevels[48] and not vrLevels[22], "Victory Road's levels are raised")
local surf = data.encounters.CERULEAN_CAVE_B1F.water
T.eq(surf.rate, 5, "Cerulean Cave has wild Pokemon in its water")
T.eq(surf.slots[1].level .. "-" .. surf.slots[10].level, "55-67", "at the cave's own levels")
T.check(data.encounters.CERULEAN_CAVE_B1F.grass, "and keeps its floor table")
T.eq(data.encounters.ROUTE_20.water.rate, 256, "water that already has Pokemon is left alone")
data.encounters.CERULEAN_CAVE_B1F.water.rate = 256
data.encounters.SEAFOAM_ISLANDS_B4F.water.rate = 256
local lake = roll("CERULEAN_CAVE_B1F", "water", 2000)
T.check(lake.SLOWBRO and lake.GYARADOS and lake.LAPRAS and not lake.GOLBAT, "elite water pool")
T.check(roll("SEAFOAM_ISLANDS_B4F", "water", 5000).LAPRAS, "Lapras swims in Seafoam")

-- ------- town grass

local viridian, planted = data.maps.VIRIDIAN_CITY.blocks, 0
for _, block in ipairs(viridian) do if block == 11 then planted = planted + 1 end end
T.eq(planted, #towns.towns.VIRIDIAN_CITY.grass, "every Viridian patch is planted")
T.eq(#viridian, 360, "and the map keeps its size")
for _, block in ipairs(data.maps.PEWTER_CITY.blocks) do
  if block == 11 then T.check(false, "a town with another layout must not be edited") end
end
T.check(not data.encounters.PEWTER_CITY, "and gets no wild table")
local city, cityLevels = roll("VIRIDIAN_CITY", "grass", N)
T.check(city.RATTATA and city.MEOWTH and not city.GRIMER, "early towns get early city Pokemon")
for level in pairs(cityLevels) do T.check(level >= 3 and level <= 5, "Viridian level " .. level) end

-- ------- fishing

local function fish(rod, mapId, enc)
  return Runtime.call("encounter.fishing", function() return enc end, rod, mapId, {})
end
local caught = {}
for _ = 1, 2000 do
  local enc = fish("SUPER_ROD", "ROUTE_24", { species = "FIXMON_A", level = 15 })
  caught[enc.species] = true
  if enc.level ~= 15 then T.check(false, "fishing must keep the level") end
end
T.check(caught.DRATINI and caught.GOLDEEN and not caught.FIXMON_A, "rods use the biome's water pool")
T.eq(fish("OLD_ROD", "ROUTE_24", { species = "MAGIKARP", level = 5 }).species, "MAGIKARP",
  "the Old Rod is unchanged")
T.eq(fish("SUPER_ROD", "ROUTE_24", nil), nil, "no bite is still no bite")
T.eq(fish("GOOD_ROD", "PALLET_TOWN", { species = "FIXMON_A", level = 10 }).species, "FIXMON_A",
  "no biome, no change")

-- ------- the preview agrees with the rolls

near("ROUTE_1", "grass", r1, "ROUTE_1")
near("ROUTE_7", "grass", r7, "ROUTE_7")
options.share = 50
local half = roll("ROUTE_7", "grass", N)
T.check(math.abs(half.FIXMON_B / N - 0.5) < 0.02, "HALF keeps half the map's own species")
near("ROUTE_7", "grass", half, "ROUTE_7 at HALF")
options.share = 100

-- ------- colors

local function palette(mapId)
  return Runtime.call("map.palette", function(n) return n end, "ROUTE", { id = mapId }, {})
end
T.eq(palette("ROUTE_2"), "VIRIDIAN", "a biome recolors its maps")
T.eq(palette("PALLET_TOWN"), "ROUTE", "other maps keep their palette")
options.colors = false
T.eq(palette("ROUTE_2"), "ROUTE", "the option turns colors off")
options.colors = true

-- ------- battle backgrounds

local function hasArt(scene)
  for style = 1, 5 do
    local f = io.open(("mods/kanto_biomes/assets/battle/gen%d/%s.png"):format(style, scene), "rb")
    if not f then return false end
    f:seek("set", 16) -- the width and height in a PNG header
    local size = f:read(8)
    f:close()
    if size ~= "\0\0\1\64\0\0\0\248" then return false end -- 320 x 248
  end
  return true
end
for id, biome in pairs(api.biomes) do T.check(hasArt(biome.scene), id .. " has a background") end
local scenes = dofile("mods/kanto_biomes/scenes.lua")
for id, scene in pairs(scenes.maps) do
  T.check(hasArt(scene), id .. " has a background")
  local prefix, found = id:gsub("%*$", ""), false
  for mapId in pairs(mapIds) do
    if mapId == id or (id ~= prefix and mapId:sub(1, #prefix) == prefix) then found = true end
  end
  T.check(found, "scenes.lua map exists: " .. id)
end
for _, scene in ipairs({ scenes.water, scenes.outdoors, scenes.indoors }) do
  T.check(hasArt(scene), scene .. " background exists")
end
for scene, layers in pairs(scenes.moving) do
  for _, part in ipairs(layers.sky and { "_sky", "_move" } or { "_move" }) do
    local f = io.open("mods/kanto_biomes/assets/battle/gen5/" .. scene .. part .. ".png", "rb")
    T.check(f, scene .. part .. " exists")
    if f then f:close() end
  end
end
local scene = api.battleScene
T.eq(scene("CERULEAN_GYM", "GYM"), "gym_misty", "each gym has its leader's color")
T.eq(scene("SILPH_CO_7F", "FACILITY"), "office", "a prefix covers a whole building")
T.eq(scene("POKEMON_MANSION_1F", "FACILITY"), "mansion", "a building can differ from its biome")
T.eq(scene("POKEMON_TOWER_3F", "CEMETERY"), "tower", "otherwise the biome decides")
T.eq(scene("SAFFRON_CITY", "OVERWORLD"), "city", "outdoors with no biome")
T.eq(scene("OAKS_LAB", "DOJO"), "room", "indoors with no biome")

-- ------- banner

local Font = require("src.render.Font")
local drawn, now = {}, 0
local saved = { Font.draw, Font.drawBox, Font.width, love.timer.getTime }
Font.draw = function(text) drawn[#drawn + 1] = text end
Font.drawBox = function() end
Font.width = function(text) return #text * 8 end
love.timer.getTime = function() return now end
local overworld, menu = {}, {}
local top = overworld
local game = { overworld = overworld, stack = { top = function() return top end } }
local view = { gameX = 0, gameY = 0, gameWidth = 160, gameHeight = 144, scale = 1,
               dpiX = 1, dpiY = 1 }
local function frame(t)
  now, drawn = t, {}
  Runtime.call("render.hud", function() end, game, view)
  return drawn[1]
end
local function enter(mapId) Runtime.emit("map.entered", { mapId = mapId }) end

enter("ROUTE_1")
top = menu
T.eq(frame(0), nil, "no banner over a menu or fade")
top = overworld
T.eq(frame(10), "GRASSLAND", "the banner names the biome once visible")
T.eq(frame(12), "GRASSLAND", "and stays up briefly")
T.eq(frame(13), nil, "then goes away")
enter("ROUTE_22")
T.eq(frame(14), nil, "no repeat inside the same biome")
enter("ROUTE_2")
T.eq(frame(15), "FOREST", "a new biome shows again")
-- scale is framebuffer pixels; the drawing space is window units
local scaleBy, savedScale = nil, love.graphics.scale
love.graphics.scale = function(x) scaleBy = x end
view.scale, view.dpiX, view.dpiY = 6, 2, 2
frame(16)
T.eq(scaleBy, 3, "the banner is the right size on a HiDPI screen")
love.graphics.scale = savedScale
Font.draw, Font.drawBox, Font.width, love.timer.getTime = unpack(saved)

-- ------- full-body Pokemon

local function picture(path, side, kind)
  return (Runtime.call("pokemon.sprite", function(p) return p end, path,
    { side = side, kind = kind, species = "PIDGEY", data = data }))
end
local BACK = "fixture/back/pidgeyb.png"
data.pokemon.PIDGEY.spriteFront, data.pokemon.PIDGEY.spriteBack = "fixture/front/pidgey.png", BACK
T.check(picture(BACK, "back", "battle"):find("^kanto_biomes/full/.*front/pidgey%.png$"),
  "your side of a battle uses the front picture")
T.eq(picture(BACK, "back", "hof"), BACK, "the Hall of Fame keeps the back picture")
T.eq(picture("fixture/front/pidgey.png", "front", "battle"),
  "fixture/front/pidgey.png", "the foe's picture is unchanged")
T.eq(picture("mods/other/pidgey_back.png", "back", "battle"), "mods/other/pidgey_back.png",
  "another mod's back picture is left alone")

-- ------- START menu row

local rows = Runtime.call("ui.start_menu.items", function(_, items) return items end,
  {}, { { label = "ITEM" }, { label = "SAVE" } })
T.eq(rows[2].label, "BIOME", "BIOME sits above SAVE")

local Screens = require("src.ui.Screens")
Screens.invalidate()
local menuGame = { data = data, save = { pokedex = {
  seen = { PIDGEY = true, RATTATA = true }, owned = { PIDGEY = true } } } }
run.loader.game = menuGame
local function openList()
  return Screens.get(menuGame, "KantoBiomesList").new(menuGame)
end
local list = openList()
T.eq(list.title, "NO BIOME HERE", "the list opens safely with no biome")
T.eq(#list.items, 0, "and is empty")
menuGame.overworld = { isOverworld = true, map = { id = "ROUTE_1" } }
list = openList()
T.eq(list.title, "GRASSLAND", "the list is titled after the current biome")
local byId = {}
for _, item in ipairs(list.items) do byId[item.value] = item end
T.eq(byId.PIDGEY.right, "OWN", "owned species are marked")
T.eq(byId.RATTATA.right, "SEEN", "seen species are marked")
T.eq(byId.VULPIX.label, "?????", "unseen species stay hidden")

-- ------- move sets

local Logger = require("src.core.Logger")
local logged, logError = 0, Logger.error
function Logger.error(...) -- a broken event handler is only logged
  logged = logged + 1
  return logError(...)
end
local function startBattle(kind, mapId, id)
  menuGame.overworld.map.id = mapId
  local moves = { { id = "TELEPORT", pp = 20 } }
  Runtime.emit("battle.started", { kind = kind,
    battle = { enemy = { mon = { species = id, moves = moves }, curMoves = moves } } })
  local ids = {}
  for i, move in ipairs(moves) do ids[i] = move.id .. move.pp end
  return table.concat(ids, " ")
end
T.eq(startBattle("wild", "CERULEAN_CAVE_B1F", "ALAKAZAM"),
  "PSYCHIC_M7 SUBMISSION7 HYPER_BEAM7 THUNDER_WAVE7", "elite Pokemon get their move set")
T.eq(startBattle("wild", "ROUTE_1", "ALAKAZAM"), "TELEPORT20", "only in the elite caves")
T.eq(startBattle("trainer", "CERULEAN_CAVE_B1F", "ALAKAZAM"), "TELEPORT20", "and not for trainers")
T.eq(startBattle("trainer", "ROUTE_1", "ALAKAZAM"), "TELEPORT20", "anywhere")
T.eq(logged, 0, "no battle start logs an error")
T.eq(startBattle("wild", "CERULEAN_CAVE_B1F", "MEWTWO"), "TELEPORT20", "Mewtwo keeps its own moves")

run.release()
Screens.invalidate()
T.finish("kanto_biomes")
