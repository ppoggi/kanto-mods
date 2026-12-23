-- Every level this mod sets.  Edit this file to rebalance the game.

return {
  -- by badges held, from none to all eight; then after beating the Champion
  caps = { 15, 25, 35, 45, 55, 65, 75, 85, 95 },
  championCap = 100,

  -- experience multiplier, by the same steps
  boost = { 2, 1.25, 2, 1.25, 1.25, 2.5, 3, 8, 5 },
  championBoost = 5,

  -- { lowest, highest } per map.  A map's own levels are stretched onto the
  -- range in order, so its strongest trainer ends up at the top of it.
  areas = {
    -- no badges, cap 15
    ROUTE_1 = { wild = { 2, 5 } },
    ROUTE_22 = { wild = { 3, 6 } },
    ROUTE_2 = { wild = { 3, 6 } },
    VIRIDIAN_CITY = { wild = { 3, 6 } },
    VIRIDIAN_FOREST = { wild = { 4, 8 }, trainers = { 7, 10 } },
    PEWTER_CITY = { wild = { 6, 9 } },
    PEWTER_GYM = { trainers = { 11, 15 } },

    -- 1 badge, cap 25
    ROUTE_3 = { wild = { 10, 14 }, trainers = { 14, 17 } },
    ROUTE_4 = { wild = { 13, 17 }, trainers = { 22, 22 } },
    MT_MOON_1F = { wild = { 13, 16 }, trainers = { 16, 19 } },
    MT_MOON_B1F = { wild = { 14, 17 } },
    MT_MOON_B2F = { wild = { 15, 18 }, trainers = { 18, 21 } },
    CERULEAN_CITY = { wild = { 15, 19 }, trainers = { 21, 21 } },
    ROUTE_24 = { wild = { 16, 20 }, trainers = { 18, 21 } },
    ROUTE_25 = { wild = { 17, 21 }, trainers = { 19, 22 } },
    CERULEAN_GYM = { trainers = { 20, 25 } },

    -- 2 badges, cap 35
    ROUTE_5 = { wild = { 20, 24 } },
    ROUTE_6 = { wild = { 21, 25 }, trainers = { 25, 28 } },
    VERMILION_CITY = { wild = { 22, 26 } },
    ROUTE_11 = { wild = { 23, 28 }, trainers = { 27, 31 } },
    DIGLETTS_CAVE = { wild = { 24, 30 } },
    SS_ANNE_1F_ROOMS = { trainers = { 27, 30 } },
    SS_ANNE_2F_ROOMS = { trainers = { 27, 31 } },
    SS_ANNE_B1F_ROOMS = { trainers = { 27, 31 } },
    SS_ANNE_BOW = { trainers = { 27, 30 } },
    VERMILION_GYM = { trainers = { 30, 35 } },

    -- 3 badges, cap 45
    ROUTE_9 = { wild = { 29, 33 }, trainers = { 34, 38 } },
    ROUTE_10 = { wild = { 30, 34 }, trainers = { 35, 40 } },
    ROCK_TUNNEL_1F = { wild = { 31, 35 }, trainers = { 36, 39 } },
    ROCK_TUNNEL_B1F = { wild = { 33, 37 }, trainers = { 37, 40 } },
    ROUTE_8 = { wild = { 33, 38 }, trainers = { 38, 42 } },
    ROUTE_7 = { wild = { 33, 38 } },
    CELADON_CITY = { wild = { 34, 39 } },
    GAME_CORNER = { trainers = { 40, 40 } },
    ROCKET_HIDEOUT_B1F = { trainers = { 38, 41 } },
    ROCKET_HIDEOUT_B2F = { trainers = { 39, 39 } },
    ROCKET_HIDEOUT_B3F = { trainers = { 40, 41 } },
    ROCKET_HIDEOUT_B4F = { trainers = { 40, 44 } },
    CELADON_GYM = { trainers = { 40, 45 } },

    -- 4 badges, cap 55
    POKEMON_TOWER_3F = { wild = { 38, 42 }, trainers = { 43, 45 } },
    POKEMON_TOWER_4F = { wild = { 38, 43 }, trainers = { 43, 45 } },
    POKEMON_TOWER_5F = { wild = { 39, 44 }, trainers = { 44, 46 } },
    POKEMON_TOWER_6F = { wild = { 40, 45 }, trainers = { 44, 46 } },
    POKEMON_TOWER_7F = { wild = { 41, 46 }, trainers = { 45, 48 } },
    ROUTE_12 = { wild = { 40, 46 }, trainers = { 46, 50 } },
    ROUTE_13 = { wild = { 41, 47 }, trainers = { 48, 51 } },
    ROUTE_14 = { wild = { 42, 48 }, trainers = { 48, 52 } },
    ROUTE_15 = { wild = { 42, 48 }, trainers = { 49, 52 } },
    ROUTE_16 = { wild = { 41, 47 }, trainers = { 48, 51 } },
    ROUTE_17 = { wild = { 42, 48 }, trainers = { 48, 52 } },
    ROUTE_18 = { wild = { 43, 49 }, trainers = { 50, 52 } },
    FUCHSIA_CITY = { wild = { 43, 49 } },
    SAFARI_ZONE_CENTER = { wild = { 44, 50 } },
    SAFARI_ZONE_EAST = { wild = { 44, 51 } },
    SAFARI_ZONE_NORTH = { wild = { 45, 52 } },
    SAFARI_ZONE_WEST = { wild = { 45, 52 } },
    FUCHSIA_GYM = { trainers = { 49, 55 } },

    -- 7 badges, cap 85
    POWER_PLANT = { wild = { 70, 78 } },

    -- 5 badges, cap 65
    FIGHTING_DOJO = { trainers = { 58, 62 } },
    SILPH_CO_2F = { trainers = { 55, 58 } },
    SILPH_CO_3F = { trainers = { 56, 58 } },
    SILPH_CO_4F = { trainers = { 56, 59 } },
    SILPH_CO_5F = { trainers = { 56, 59 } },
    SILPH_CO_6F = { trainers = { 57, 59 } },
    SILPH_CO_7F = { trainers = { 57, 60 } },
    SILPH_CO_8F = { trainers = { 57, 60 } },
    SILPH_CO_9F = { trainers = { 58, 60 } },
    SILPH_CO_10F = { trainers = { 58, 61 } },
    SILPH_CO_11F = { trainers = { 58, 63 } },
    SAFFRON_GYM = { trainers = { 60, 65 } },

    -- 6 badges, cap 75
    ROUTE_19 = { wild = { 56, 68 }, trainers = { 65, 69 } },
    ROUTE_20 = { wild = { 56, 68 }, trainers = { 66, 70 } },
    ROUTE_21 = { wild = { 56, 68 }, trainers = { 67, 71 } },
    SEAFOAM_ISLANDS_1F = { wild = { 58, 64 } },
    SEAFOAM_ISLANDS_B1F = { wild = { 59, 65 } },
    SEAFOAM_ISLANDS_B2F = { wild = { 60, 66 } },
    SEAFOAM_ISLANDS_B3F = { wild = { 61, 68 } },
    SEAFOAM_ISLANDS_B4F = { wild = { 62, 70 } },
    POKEMON_MANSION_1F = { wild = { 60, 66 }, trainers = { 68, 70 } },
    POKEMON_MANSION_2F = { wild = { 61, 67 }, trainers = { 69, 71 } },
    POKEMON_MANSION_3F = { wild = { 62, 68 }, trainers = { 69, 72 } },
    POKEMON_MANSION_B1F = { wild = { 64, 70 }, trainers = { 70, 72 } },
    CINNABAR_GYM = { trainers = { 69, 75 } },

    -- 7 badges, cap 85
    VIRIDIAN_GYM = { trainers = { 76, 85 } },

    -- 8 badges, cap 95
    ROUTE_23 = { wild = { 74, 82 } },
    VICTORY_ROAD_1F = { wild = { 78, 85 }, trainers = { 85, 87 } },
    VICTORY_ROAD_2F = { wild = { 79, 86 }, trainers = { 85, 89 } },
    VICTORY_ROAD_3F = { wild = { 80, 87 }, trainers = { 86, 89 } },
    LORELEIS_ROOM = { trainers = { 88, 91 } },
    BRUNOS_ROOM = { trainers = { 88, 92 } },
    AGATHAS_ROOM = { trainers = { 89, 93 } },
    LANCES_ROOM = { trainers = { 90, 94 } },

    -- after the Champion, cap 100
    CERULEAN_CAVE_1F = { wild = { 88, 94 } },
    CERULEAN_CAVE_2F = { wild = { 90, 96 } },
    CERULEAN_CAVE_B1F = { wild = { 92, 98 } },
  },

  -- The rival is not on the map like other trainers, and shares some maps with
  -- them, so each meeting has its own range.
  rivals = {
    OPP_RIVAL1 = { ROUTE_22 = { 9, 10 }, CERULEAN_CITY = { 18, 21 } },
    OPP_RIVAL2 = {
      SS_ANNE_2F = { 28, 32 }, POKEMON_TOWER_2F = { 43, 48 },
      SILPH_CO_7F = { 57, 62 }, ROUTE_22 = { 82, 88 },
    },
    OPP_RIVAL3 = { CHAMPIONS_ROOM = { 91, 95 } },
  },

  -- places to fish that have no wild levels of their own
  fishing = {
    VERMILION_DOCK = { 22, 26 }, CERULEAN_GYM = { 15, 19 }, CINNABAR_ISLAND = { 58, 68 },
  },

  -- one-time battles: map, species, { level now, new level }
  battles = {
    ROUTE_12 = { SNORLAX = { 30, 48 } },
    ROUTE_16 = { SNORLAX = { 30, 48 } },
    POKEMON_TOWER_6F = { MAROWAK = { 30, 48 } },
    SEAFOAM_ISLANDS_B4F = { ARTICUNO = { 50, 72 } },
    POWER_PLANT = { VOLTORB = { 40, 75 }, ELECTRODE = { 43, 78 }, ZAPDOS = { 50, 80 } },
    VICTORY_ROAD_2F = { MOLTRES = { 50, 90 } },
    CERULEAN_CAVE_B1F = { MEWTWO = { 70, 100 } },
  },

  -- gifts: species, { level now, new level }
  gifts = {
    MAGIKARP = { 5, 15 }, EEVEE = { 25, 38 }, LAPRAS = { 15, 60 },
    HITMONLEE = { 30, 60 }, HITMONCHAN = { 30, 60 },
    OMANYTE = { 30, 65 }, KABUTO = { 30, 65 }, AERODACTYL = { 30, 65 },
    -- Yellow's gift starters
    BULBASAUR = { 10, 18 }, CHARMANDER = { 10, 18 }, SQUIRTLE = { 10, 24 },
  },
}
