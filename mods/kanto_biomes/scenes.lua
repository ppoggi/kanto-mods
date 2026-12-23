-- Which background a battle gets.  Every name is a file in assets/battle.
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
  outdoors = "city",
  indoors = "room",
}
