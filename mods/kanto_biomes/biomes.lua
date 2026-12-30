-- The biome data: edit this file to change what lives where.
--
--   name     shown on the banner and in the START menu (keep it short)
--   palette  an engine palette name, or nil to leave the map's own colors
--   scene    the battle background: a file in assets/battle (see scenes.lua)
--   maps     the map ids that belong to the biome (a map has one biome)
--   land     the pool shared by grass and cave floors
--   water    the pool used while surfing and with the Good and Super Rods
--   levels   { lowest, highest } per map: raises a map's wild levels
--   surf     { lowest, highest } per map: wild Pokemon while surfing, for maps
--            that have water but nothing living in it
--   moves    up to four moves per species, replacing what a wild one would know
--
-- A pool row is { SPECIES, weight, min, max }.  Weight is relative to the rest
-- of the pool, or a fixed share of encounters when written as "1%".  Stronger
-- Pokemon have lower weights, and nothing should end up below 1%.
--
-- min/max are the wild levels a species can have, and may be left out.  It
-- appears on every map whose levels reach that range.  The level comes from
-- the map, raised to min if it rolled lower.  So one pool serves both an early
-- route and a late one.  Keep at least one row per pool without min or max.
-- Add only = { MAP, ... } to keep a row to some of the maps.
--
-- If a mod raises an area's levels at least 10 past a species' evolution level
-- (45 for a stone), half of them appear evolved there.  Species with a fixed
-- share never gain from this.  Add young = true to keep a row as it is.
--
-- From level 40, a quarter of the Pokemon that evolve by trading have evolved.
--
-- A map's biome follows its landscape, and a species' biome follows where its
-- Pokedex entries and habitat say it lives.
--
-- The Safari Zone is split: Center and North are Wetland, East is Grassland and
-- West is Savanna.
--
-- Left out on purpose: Bulbasaur, Charmander and Squirtle, so the starter you
-- pick matters (their evolutions are here), and the four legendaries, which
-- are met once each.

-- rods never hook anything above level 23, so evolved forms start there
local FRESH = {
  { "POLIWAG", 30 }, { "POLIWHIRL", 12, 23 },
  { "GOLDEEN", 30 }, { "SEAKING", 10, 23 },
  { "PSYDUCK", 20 }, { "GOLDUCK", 8, 23 },
  { "SLOWPOKE", 15 }, { "MAGIKARP", 15 },
}

local SEA = {
  { "TENTACOOL", 30 }, { "TENTACRUEL", 4, 30 },
  { "MAGIKARP", 12 }, { "GYARADOS", 3, 20 },
  { "HORSEA", 12, young = true }, { "SEADRA", 4, 32 },
  { "KRABBY", 9 }, { "KINGLER", 3, 28 },
  { "STARYU", 8, young = true }, { "SHELLDER", 8 },
}

-- the sea pool plus some rows of its own
local function sea(rows)
  for _, row in ipairs(SEA) do rows[#rows + 1] = row end
  return rows
end

local COAST_SEA = sea({
  { "VAPOREON", "5%", 25 }, { "WARTORTLE", 4, 16 }, { "BLASTOISE", "1%", 36 },
  { "STARMIE", 6, 35 }, { "DRAGONAIR", 3, 35 },
})
local ICE_SEA = sea({
  { "LAPRAS", 4, 25 }, { "CLOYSTER", 6, 35 },
  { "OMANYTE", 4, 30, young = true }, { "KABUTO", 4, 30, young = true },
})

local TOWER = {
  "POKEMON_TOWER_1F", "POKEMON_TOWER_2F", "POKEMON_TOWER_3F", "POKEMON_TOWER_4F",
  "POKEMON_TOWER_5F", "POKEMON_TOWER_6F", "POKEMON_TOWER_7F",
}
local MANSION = {
  "POKEMON_MANSION_1F", "POKEMON_MANSION_2F", "POKEMON_MANSION_3F", "POKEMON_MANSION_B1F",
}

return {
  GRASSLAND = {
    name = "GRASSLAND",
    scene = "grassland",
    maps = {
      "ROUTE_1", "ROUTE_11", "ROUTE_15", "ROUTE_16", "ROUTE_22",
      "SAFARI_ZONE_EAST",
    },
    land = {
      { "PIDGEY", 13 }, { "PIDGEOTTO", 5, 18 },
      { "RATTATA", 14 }, { "RATICATE", 5, 20 },
      { "NIDORAN_M", 6 }, { "NIDORINO", 4, 16 }, { "NIDOKING", 2, 36 },
      { "NIDORAN_F", 6 }, { "NIDORINA", 4, 16 }, { "NIDOQUEEN", 2, 36 },
      { "ODDISH", 8, 8 }, { "GLOOM", 4, 21 }, { "VILEPLUME", 3, 30 },
      { "EKANS", 5, 9 }, { "ARBOK", 3, 22 },
      { "JIGGLYPUFF", 5 }, { "WIGGLYTUFF", 3, 30 }, { "DROWZEE", 5, 9 },
      { "HYPNO", 2, 26 },
      { "GROWLITHE", 5, 12 }, { "VULPIX", 5, 12 }, { "NINETALES", 3, 30 },
      { "DODUO", 5, 18 }, { "PONYTA", 5, 18 }, { "RAPIDASH", 2, 40 },
      { "FARFETCHD", 5, 15 }, { "LICKITUNG", 4, 18 },
      { "TAUROS", 2, 18 }, { "KANGASKHAN", 2, 20 }, { "SCYTHER", 2, 20 },
    },
    water = FRESH,
  },

  FOREST = {
    name = "FOREST",
    scene = "forest",
    palette = "VIRIDIAN",
    maps = {
      "ROUTE_2", "ROUTE_5", "ROUTE_6", "ROUTE_7", "ROUTE_8",
      "VIRIDIAN_FOREST",
    },
    land = {
      { "CATERPIE", 12, nil, 14 }, { "METAPOD", 5, 4, 18 }, { "BUTTERFREE", 4, 10 },
      { "WEEDLE", 12, nil, 14 }, { "KAKUNA", 5, 4, 18 }, { "BEEDRILL", 4, 10 },
      { "PIDGEY", 7 }, { "PIDGEOTTO", 5, 18 }, { "PIDGEOT", 3, 36 },
      { "PIKACHU", 5 },
      { "BELLSPROUT", 7, 8 }, { "WEEPINBELL", 3, 21 },
      { "PARAS", 5, 8 }, { "PARASECT", 3, 24 },
      { "VENONAT", 5, 6 }, { "VENOMOTH", 3, 31 },
      { "EXEGGCUTE", 5, 6 }, { "TANGELA", 4, 20 }, { "PINSIR", 3, 12 },
      { "SCYTHER", 2, 12 },
      -- rare gifts and evolved forms
      { "IVYSAUR", 3, 16 }, { "VENUSAUR", "1%", 32 }, { "EXEGGUTOR", 5, 30 },
    },
    water = FRESH,
  },

  MOUNTAIN = {
    name = "MOUNTAIN",
    scene = "mountain",
    palette = "PEWTER",
    maps = { "ROUTE_3", "ROUTE_4", "ROUTE_9", "ROUTE_10", "ROUTE_23" },
    land = {
      { "SPEAROW", 16 }, { "FEAROW", 6, 20 },
      { "MANKEY", 11 }, { "PRIMEAPE", 5, 28 },
      { "GEODUDE", 8 }, { "GRAVELER", 3, 25 },
      { "SANDSHREW", 8 }, { "SANDSLASH", 3, 22 },
      { "EKANS", 5 }, { "ARBOK", 3, 22 },
      { "MACHOP", 5, 10 }, { "MACHOKE", 3, 28 }, { "CUBONE", 5, 14 },
      { "MAROWAK", 3, 28 },
      { "RHYHORN", 4, 15 }, { "RHYDON", 2, 42 }, { "RAPIDASH", 2, 40 },
      -- rare gifts
      { "CHARMELEON", 3, 16 }, { "CHARIZARD", "1%", 36 },
    },
    water = FRESH,
  },

  CAVE = {
    name = "CAVE",
    scene = "cave",
    maps = {
      "MT_MOON_1F", "MT_MOON_B1F", "MT_MOON_B2F", "DIGLETTS_CAVE",
      "ROCK_TUNNEL_1F", "ROCK_TUNNEL_B1F",
    },
    land = {
      { "ZUBAT", 20 }, { "GOLBAT", 6, 22 },
      { "GEODUDE", 16 }, { "GRAVELER", 6, 25 },
      { "DIGLETT", 10 }, { "DUGTRIO", 4, 26 },
      { "PARAS", 7 }, { "PARASECT", 3, 24 },
      { "MACHOP", 7, 13 }, { "MACHOKE", 4, 28 },
      { "ONIX", 5, 13 }, { "CLEFAIRY", 5 },
      -- rare evolved forms
      { "CLEFABLE", 5, 28 },
    },
    water = FRESH,
  },

  WETLAND = {
    name = "WETLAND",
    scene = "wetland",
    palette = "CELADON",
    maps = {
      "ROUTE_24", "ROUTE_25", "SAFARI_ZONE_CENTER", "SAFARI_ZONE_NORTH",
    },
    land = {
      { "POLIWAG", 14 }, { "POLIWHIRL", 6, 25 }, { "PSYDUCK", 14 },
      { "GOLDUCK", 5, 33 },
      { "SLOWPOKE", 10 }, { "SLOWBRO", 4, 37 },
      { "BELLSPROUT", 10 }, { "WEEPINBELL", 5, 21 },
      { "PARAS", 7 }, { "PARASECT", 3, 24 },
      { "TANGELA", 5, 14 }, { "FARFETCHD", 6, 12 },
      -- rare gifts and evolved forms
      { "WARTORTLE", 3, 16 }, { "VAPOREON", "5%", 25 }, { "POLIWRATH", 5, 30 },
      { "VICTREEBEL", 5, 30 },
    },
    water = {
      { "POLIWAG", 30 }, { "POLIWHIRL", 12, 23 },
      { "GOLDEEN", 30 }, { "SEAKING", 10, 23 },
      { "PSYDUCK", 20 }, { "SLOWPOKE", 15 }, { "MAGIKARP", 15 },
      { "DRATINI", 6, 15 },
    },
  },

  COAST = {
    name = "COAST",
    scene = "coast",
    palette = "CERULEAN",
    maps = {
      "ROUTE_12", "ROUTE_13", "ROUTE_14", "ROUTE_17", "ROUTE_18", "ROUTE_19",
      "ROUTE_20", "ROUTE_21",
    },
    land = {
      { "KRABBY", 16 }, { "KINGLER", 5, 28 }, { "SPEAROW", 14 },
      { "FEAROW", 6, 20 },
      { "SHELLDER", 10, young = true }, { "STARYU", 10, young = true },
      { "SLOWPOKE", 10 }, { "SLOWBRO", 4, 37 },
      -- rare gifts
      { "WARTORTLE", 4, 16 }, { "BLASTOISE", "1%", 36 }, { "VAPOREON", "5%", 25 },
    },
    water = COAST_SEA,
  },

  SAVANNA = {
    name = "SAVANNA",
    scene = "savanna",
    palette = "SAFFRON",
    maps = { "SAFARI_ZONE_WEST" },
    land = {
      { "DODUO", 16 }, { "DODRIO", 3, 31 },
      { "SPEAROW", 12 }, { "FEAROW", 6, 20 },
      { "RATTATA", 7 }, { "RATICATE", 6, 20 },
      { "NIDORAN_M", 6 }, { "NIDORINO", 4, 16 },
      { "NIDORAN_F", 6 }, { "NIDORINA", 4, 16 },
      { "EKANS", 6 }, { "ARBOK", 3, 22 },
      { "PONYTA", 6 }, { "DROWZEE", 5 }, { "RHYHORN", 4 },
      { "TAUROS", 2 }, { "KANGASKHAN", 2 }, { "LICKITUNG", 4 },
      -- rare evolved forms
      { "NIDOKING", 3, 36 }, { "NIDOQUEEN", 3, 36 },
    },
    water = FRESH,
  },

  ICE = {
    name = "ICE CAVERN",
    scene = "ice",
    palette = "CYANMON",
    maps = {
      "SEAFOAM_ISLANDS_1F", "SEAFOAM_ISLANDS_B1F", "SEAFOAM_ISLANDS_B2F",
      "SEAFOAM_ISLANDS_B3F", "SEAFOAM_ISLANDS_B4F",
    },
    land = {
      { "SEEL", 24, young = true }, { "DEWGONG", 3, 34 },
      { "SHELLDER", 17 }, { "ZUBAT", 12 }, { "GOLBAT", 6, 22 },
      { "SLOWPOKE", 12 }, { "SLOWBRO", 5, 37 },
      { "KRABBY", 8 }, { "JYNX", 4, 25 },
    },
    water = ICE_SEA,
    surf = { SEAFOAM_ISLANDS_B3F = { 30, 40 }, SEAFOAM_ISLANDS_B4F = { 30, 40 } },
  },

  -- The hardest areas in the game: fully evolved Pokemon only.  Every row fits every level, so the pool is
  -- the same on each floor apart from Mew.
  ELITE = {
    name = "ELITE CAVE",
    scene = "elite",
    maps = {
      "VICTORY_ROAD_1F", "VICTORY_ROAD_2F", "VICTORY_ROAD_3F",
      "CERULEAN_CAVE_1F", "CERULEAN_CAVE_2F", "CERULEAN_CAVE_B1F",
    },
    land = {
      { "GOLBAT", 14 }, { "DUGTRIO", 12 }, { "GOLEM", 12 },
      { "MACHAMP", 10 }, { "RHYDON", 10 },
      { "HYPNO", 8 }, { "WEEZING", 8 }, { "MUK", 8 },
      { "ARCANINE", 5 }, { "MAGMAR", 5 }, { "ELECTABUZZ", 5 },
      { "ALAKAZAM", 5 }, { "GENGAR", 5 },
      { "SNORLAX", 2 }, { "KABUTOPS", 2 }, { "OMASTAR", 2 }, { "AERODACTYL", 2 },
      { "DRAGONITE", "1%" },
      { "MEW", "1%", only = {
        "CERULEAN_CAVE_1F", "CERULEAN_CAVE_2F", "CERULEAN_CAVE_B1F" } },
    },
    -- Victory Road has no water
    water = { { "SLOWBRO", 45 }, { "GYARADOS", 35 }, { "LAPRAS", 20 } },
    levels = {
      VICTORY_ROAD_1F = { 40, 48 }, VICTORY_ROAD_2F = { 40, 48 },
      VICTORY_ROAD_3F = { 40, 48 },
    },
    surf = { CERULEAN_CAVE_1F = { 46, 53 }, CERULEAN_CAVE_B1F = { 55, 67 } },
    -- hardest hitting moves, then type coverage; all learnable by level or TM
    moves = {
      GOLBAT = { "MEGA_DRAIN", "WING_ATTACK", "HYPER_BEAM", "CONFUSE_RAY" },
      DUGTRIO = { "EARTHQUAKE", "ROCK_SLIDE", "HYPER_BEAM", "TOXIC" },
      GOLEM = { "EARTHQUAKE", "ROCK_SLIDE", "FIRE_BLAST", "EXPLOSION" },
      MACHAMP = { "SUBMISSION", "EARTHQUAKE", "ROCK_SLIDE", "HYPER_BEAM" },
      RHYDON = { "EARTHQUAKE", "ROCK_SLIDE", "SUBMISSION", "HYPER_BEAM" },
      HYPNO = { "PSYCHIC_M", "SUBMISSION", "HYPER_BEAM", "THUNDER_WAVE" },
      WEEZING = { "SLUDGE", "THUNDERBOLT", "FIRE_BLAST", "EXPLOSION" },
      MUK = { "SLUDGE", "THUNDERBOLT", "FIRE_BLAST", "EXPLOSION" },
      ARCANINE = { "FIRE_BLAST", "DIG", "HYPER_BEAM", "TOXIC" },
      MAGMAR = { "FIRE_BLAST", "PSYCHIC_M", "SUBMISSION", "HYPER_BEAM" },
      ELECTABUZZ = { "THUNDERBOLT", "PSYCHIC_M", "SUBMISSION", "HYPER_BEAM" },
      ALAKAZAM = { "PSYCHIC_M", "SUBMISSION", "HYPER_BEAM", "THUNDER_WAVE" },
      GENGAR = { "THUNDERBOLT", "PSYCHIC_M", "HYPNOSIS", "EXPLOSION" },
      SNORLAX = { "EARTHQUAKE", "BLIZZARD", "HYPER_BEAM", "SELFDESTRUCT" },
      KABUTOPS = { "SURF", "BLIZZARD", "SUBMISSION", "HYPER_BEAM" },
      OMASTAR = { "SURF", "BLIZZARD", "SUBMISSION", "HYPER_BEAM" },
      AERODACTYL = { "SKY_ATTACK", "FIRE_BLAST", "HYPER_BEAM", "TOXIC" },
      DRAGONITE = { "BLIZZARD", "THUNDERBOLT", "FIRE_BLAST", "HYPER_BEAM" },
      MEW = { "PSYCHIC_M", "EARTHQUAKE", "BLIZZARD", "HYPER_BEAM" },
      SLOWBRO = { "SURF", "PSYCHIC_M", "BLIZZARD", "THUNDER_WAVE" },
      GYARADOS = { "SURF", "BLIZZARD", "THUNDERBOLT", "HYPER_BEAM" },
      LAPRAS = { "SURF", "BLIZZARD", "THUNDERBOLT", "PSYCHIC_M" },
    },
    -- With Kanto Moves on, these replace the sets above.  They follow its rules
    -- for who can learn what, and Hyper Beam is a special move there.
    kantoMoves = {
      GOLBAT = { "MEGA_DRAIN", "WING_ATTACK", "SLUDGE", "CONFUSE_RAY" },
      DUGTRIO = { "EARTHQUAKE", "ROCK_SLIDE", "DOUBLE_EDGE", "SLASH" },
      GOLEM = { "EARTHQUAKE", "ROCK_SLIDE", "DOUBLE_EDGE", "EXPLOSION" },
      MACHAMP = { "SUBMISSION", "EARTHQUAKE", "ROCK_SLIDE", "DOUBLE_EDGE" },
      RHYDON = { "EARTHQUAKE", "ROCK_SLIDE", "SUBMISSION", "DOUBLE_EDGE" },
      HYPNO = { "PSYCHIC_M", "DREAM_EATER", "HYPNOSIS", "HYPER_BEAM" },
      WEEZING = { "TWIN_FUMES", "DOUBLE_EDGE", "TOXIC", "EXPLOSION" },
      MUK = { "GRIME_SLAM", "BODY_SLAM", "MEGA_PUNCH", "EXPLOSION" },
      ARCANINE = { "CINDER_RUSH", "FIRE_BLAST", "EARTHQUAKE", "DOUBLE_EDGE" },
      MAGMAR = { "FLAMETHROWER", "BOILOVER", "MAGMA_SURGE", "DOUBLE_EDGE" },
      ELECTABUZZ = { "THUNDERBOLT", "VOLT_RUSH", "DOUBLE_EDGE", "MEGA_PUNCH" },
      ALAKAZAM = { "PSYCHIC_M", "HYPER_BEAM", "THUNDER_WAVE", "RECOVER" },
      GENGAR = { "HAUNT", "PSYCHIC_M", "HYPNOSIS", "SLUDGE" },
      SNORLAX = { "EARTHQUAKE", "ROCK_SLIDE", "BODY_SLAM", "DOUBLE_EDGE" },
      KABUTOPS = { "WATERFALL", "ROCK_SLIDE", "SCYTHE_RUSH", "SLASH" },
      OMASTAR = { "SURF", "BLIZZARD", "MEGA_DRAIN", "ROCK_SLIDE" },
      AERODACTYL = { "SKY_ATTACK", "WYRM_WRATH", "DOUBLE_EDGE", "ROCK_SLIDE" },
      DRAGONITE = { "WYRM_WRATH", "WING_ATTACK", "EARTHQUAKE", "TIDEBREAKER" },
      GYARADOS = { "TIDEBREAKER", "BLIZZARD", "WYRM_WRATH", "CYCLONE" },
      LAPRAS = { "TIDEBREAKER", "BLIZZARD", "PSYCHIC_M", "BODY_SLAM" },
      SLOWBRO = { "TIDEBREAKER", "PSYCHIC_M", "BLIZZARD", "THUNDER_WAVE" },
    },
  },

  -- The Tower is for ghosts, the Mansion for poison and fire.
  HAUNTED = {
    name = "HAUNTED",
    scene = "tower",
    palette = "LAVENDER",
    maps = {
      "POKEMON_TOWER_1F", "POKEMON_TOWER_2F", "POKEMON_TOWER_3F",
      "POKEMON_TOWER_4F", "POKEMON_TOWER_5F", "POKEMON_TOWER_6F",
      "POKEMON_TOWER_7F",
      "POKEMON_MANSION_1F", "POKEMON_MANSION_2F",
      "POKEMON_MANSION_3F", "POKEMON_MANSION_B1F",
    },
    land = {
      { "GASTLY", 26, only = TOWER, young = true }, { "GASTLY", 26, nil, 30, only = MANSION },
      { "HAUNTER", 6, 25 },
      { "CUBONE", 7, only = TOWER }, { "MAROWAK", 3, 28 },
      { "ZUBAT", 6 }, { "GOLBAT", 4, 22 },
      { "KOFFING", 15, only = MANSION }, { "WEEZING", 3, 35, only = MANSION },
      { "GRIMER", 11, only = MANSION }, { "MUK", 3, 38, only = MANSION },
      { "RATICATE", 6, 20, only = MANSION }, { "MAGMAR", 3, only = MANSION },
    },
  },

  POWER = {
    name = "POWER PLANT",
    scene = "power",
    palette = "VERMILION",
    maps = { "POWER_PLANT" },
    land = {
      { "VOLTORB", 21 }, { "ELECTRODE", 3, 30 },
      { "MAGNEMITE", 21 }, { "MAGNETON", 6, 30 },
      { "PIKACHU", 14 }, { "ELECTABUZZ", 4 }, { "GRIMER", 5 },
      -- rare gifts and evolved forms
      { "JOLTEON", "5%", 25 }, { "PORYGON", 3, 25 }, { "RAICHU", 5, 30 },
    },
  },

  -- Towns have no tall grass of their own; towns.lua plants it.
  CITY = {
    name = "CITY",
    scene = "city",
    maps = {
      "VIRIDIAN_CITY", "PEWTER_CITY", "CERULEAN_CITY", "VERMILION_CITY",
      "CELADON_CITY", "FUCHSIA_CITY",
    },
    land = {
      { "RATTATA", 17 }, { "RATICATE", 6, 20 },
      { "PIDGEY", 14 }, { "PIDGEOTTO", 6, 18 },
      { "MEOWTH", 13 }, { "PERSIAN", 3, 28 },
      { "GRIMER", 7, 15 }, { "KOFFING", 7, 15 },
      { "VOLTORB", 6, 15 }, { "MAGNEMITE", 6, 15 },
      { "GROWLITHE", 6, 10 }, { "ABRA", 4, 8 },
      { "MR_MIME", 3, 20 }, { "JYNX", 3, 25 }, { "CHANSEY", 2, 20 },
      -- rare gifts and evolved forms
      { "EEVEE", 3, 20 }, { "FLAREON", "5%", 25 }, { "KADABRA", 4, 20 },
      { "HITMONLEE", 3, 20 }, { "HITMONCHAN", 3, 20 }, { "DITTO", 4, 20 },
    },
    water = {
      { "MAGIKARP", 25 }, { "GOLDEEN", 20 }, { "POLIWAG", 15 },
      { "KRABBY", 15 }, { "TENTACOOL", 10 }, { "SHELLDER", 10 },
      { "GRIMER", 10, 15 },
    },
  },
}
