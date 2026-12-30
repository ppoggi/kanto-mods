-- What the Old Rod hooks, always at level 5: { species, weight }, first forms only.
-- "sea" is for seaBiomes and seaMaps; everywhere else, other towns included, is "river".
-- The Good and Super Rods use each biome's water pool in biomes.lua.
return {
  oldRodLevel = 5,
  seaBiomes = { COAST = true, ICE = true },
  seaMaps = { PALLET_TOWN = true, CINNABAR_ISLAND = true },
  oldRod = {
    river = {
      { "MAGIKARP", 40 }, { "POLIWAG", 20 }, { "GOLDEEN", 20 },
      { "PSYDUCK", 10 }, { "SLOWPOKE", 10 },
    },
    sea = {
      { "MAGIKARP", 40 }, { "TENTACOOL", 20 }, { "KRABBY", 15 },
      { "HORSEA", 10 }, { "SHELLDER", 8 }, { "STARYU", 7 },
    },
  },
}
