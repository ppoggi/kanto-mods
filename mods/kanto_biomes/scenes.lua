-- Which background a battle gets.  Every name is a file in each of the
-- assets/battle/gen1 to gen5 folders, one per BATTLE STYLE.
--
-- Checked in this order:
--   1. water      surfing, fishing, or a trainer listed in swimmers
--   2. maps       a map id, or a prefix ending in * for a whole building
--   3. the "scene" of the map's biome in biomes.lua
--   4. outdoors or indoors, for everywhere else
return {
  water = "water",
  swimmers = { OPP_SWIMMER = true },
  maps = {
    PEWTER_GYM = "gym_brock", CERULEAN_GYM = "gym_misty",
    VERMILION_GYM = "gym_surge", CELADON_GYM = "gym_erika",
    FUCHSIA_GYM = "gym_koga", SAFFRON_GYM = "gym_sabrina",
    CINNABAR_GYM = "gym", VIRIDIAN_GYM = "gym_giovanni", -- "gym" is Blaine's red
    FIGHTING_DOJO = "gym",
    LORELEIS_ROOM = "league", BRUNOS_ROOM = "league", AGATHAS_ROOM = "league",
    LANCES_ROOM = "league", CHAMPIONS_ROOM = "league",
    ["SILPH_CO_*"] = "office", ["ROCKET_HIDEOUT_*"] = "office",
    ["SS_ANNE_*"] = "ship", ["POKEMON_MANSION_*"] = "mansion",
  },
  -- What drifts in the Gen 5 style, in pixels a second.  With "sky", clouds pass
  -- behind the scenery (<name>_sky.png and _move.png); otherwise dust or snow
  -- floats in front of it (_move.png).
  moving = {
    grassland = { sky = true, speed = 4 }, coast = { sky = true, speed = 4 },
    mountain = { sky = true, speed = 4 }, city = { sky = true, speed = 4 },
    water = { sky = true, speed = 4 },
    cave = { speed = 2 }, ice = { speed = 3 }, elite = { speed = 3 },
  },
  outdoors = "city",
  indoors = "room",
}
