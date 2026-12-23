-- Tall grass for the City biome.
--
--   levels  lowest and highest wild level
--   grass   { x, y, was }: a map block (2x2 steps) to turn into tall grass.
--           "was" is the block expected there; if the town looks different
--           (another mod, another version) that patch is skipped.
--
-- Every patch was checked so that no door, sign, person or exit needs you to
-- step in it.  Check that again if you move one.
return {
  rate = 10, -- chance out of 256 per step; routes use 15 to 25
  block = 11, -- the outdoor tileset's tall grass block
  towns = {
    VIRIDIAN_CITY = { levels = { 3, 5 }, grass = {
      { 12, 1, 49 }, { 13, 1, 49 }, { 12, 2, 49 }, { 13, 2, 49 } } },
    PEWTER_CITY = { levels = { 5, 8 }, grass = { -- both sides of the museum
      { 3, 1, 116 }, { 4, 1, 116 }, { 3, 2, 116 }, { 4, 2, 116 },
      { 15, 1, 116 }, { 16, 1, 116 }, { 15, 2, 116 }, { 16, 2, 116 } } },
    -- the yard behind the badge house
    CERULEAN_CITY = { levels = { 10, 14 }, grass = {
      { 6, 4, 85 }, { 7, 4, 85 }, { 8, 4, 85 } } },
    VERMILION_CITY = { levels = { 13, 17 }, grass = { -- around the building site
      { 14, 2, 49 }, { 15, 2, 49 }, { 16, 2, 49 }, { 16, 3, 49 }, { 16, 4, 49 },
      { 14, 5, 49 }, { 15, 5, 49 }, { 16, 5, 49 } } },
    CELADON_CITY = { levels = { 20, 25 }, grass = {
      { 1, 1, 10 }, { 2, 1, 10 }, { 3, 1, 10 }, { 4, 1, 10 }, { 5, 1, 10 } } },
    FUCHSIA_CITY = { levels = { 25, 30 }, grass = {
      { 9, 16, 116 }, { 10, 16, 116 }, { 11, 16, 116 } } },
  },
}
