# Kanto Biomes

Groups Kanto's wild areas into biomes, where every area in a biome shares one
pool of wild Pokemon. For Red, Blue and Yellow.

| Biome | Where |
|---|---|
| Grassland | Routes 1, 11, 15, 16, 22, Safari Zone East |
| Forest | Routes 2, 5-8, Viridian Forest |
| Mountain | Routes 3, 4, 9, 10, 23 |
| Cave | Mt. Moon, Diglett's Cave, Rock Tunnel |
| Wetland | Routes 24, 25, Safari Zone Center and North |
| Coast | Routes 12-14, 17-21 |
| Savanna | Safari Zone West |
| Ice Cavern | Seafoam Islands |
| Haunted | Pokemon Tower, Pokemon Mansion |
| Power Plant | Power Plant |
| City | Viridian, Pewter, Cerulean, Vermilion, Celadon, Fuchsia |
| Elite Cave | Victory Road, Cerulean Cave |

The map decides how often Pokemon appear and the range of levels. The biome
decides the species, and evolved forms only join in where the levels reach them,
so a shared pool works on both early and late routes. Stronger Pokemon are
rarer, down to 1% for Mew, Dragonite and the final starters.

- **City**: the six towns get a patch of tall grass to find its Pokemon in.
- **Elite Cave**: fully evolved Pokemon with strong move sets, which they keep
  when caught. Some know Explosion or Selfdestruct. Victory Road's wild levels
  are raised to 40-48. Mew is only in Cerulean Cave.
- **Surfing**: Cerulean Cave and the bottom two Seafoam floors now have wild
  Pokemon in their water, Lapras among them.
- **Fishing**: the Good and Super Rods use the biome's water pool. The Old Rod
  hooks a few first forms at level 5, Magikarp most often: one list for rivers and
  towns, one for the sea, Pallet Town and Cinnabar Island.
- **Rods come sooner**: the salesman before Mt. Moon sells the Old Rod for 500 instead
  of a Magikarp, and the Fishing Guru in Vermilion gives the Good Rod. His older
  brother in Fuchsia trades a Seadra for a Pidgeotto, so he can visit his brothers.

Every Pokemon lives in a biome except Bulbasaur, Charmander and Squirtle, whose
evolutions do, and the four legendaries.

From level 40, a quarter of the wild Graveler, Machoke, Haunter and Kadabra appear
as Golem, Machamp, Gengar and Alakazam, so nothing needs a trade.

Other gifts, trainers and legendary encounters are unchanged.

Kanto Level Caps is a companion mod that raises levels across the game. With it
on, half of the Pokemon that would have outgrown an area appear evolved. The Elite
Cave only has fully evolved Pokemon either way.

## Battle backgrounds

Battles are fought in front of the place you are in: one scene per biome, plus
the Mansion, open water (surfing, fishing and swimmers), gyms in each leader's
color, the Elite Four, offices, the S.S. Anne and a plain room. They work in both
battle layouts, and cover the whole window when BATTLE BG is WHITE. There are five
styles to choose from, one for each of the first five generations. The black-and-white color modes (OG, OG INV, CLASSIC) keep the
original white field.

The engine has no hook for this, so the mod wraps some of its battle drawing
code and is marked as patching engine code. If an engine update changes that
code, the backgrounds switch themselves off and everything else keeps working.

## Try it

```sh
python3 tools/modkit.py validate mods/kanto_biomes
luajit mods/kanto_biomes/tests/kanto_biomes_test.lua
```

Then start the game and check it is on in the F10 mod manager.

## Options

- **BIOME POKEMON**: ALWAYS, HALF or RARELY. How often the biome replaces the
  map's own species.
- **BIOME BANNER**: name the biome when you enter it.
- **BIOME COLORS**: tint maps by biome. Only the SGB color mode (and OG YELLOW)
  uses map palettes, so this has no effect in the other modes.
- **BATTLE SCENES**: draw the battle backgrounds.
- **BATTLE STYLE**: GEN 1 to GEN 5. It can be changed at any time.
- **YOUR POKEMON**: FULL BODY shows your whole Pokemon, made from its front picture
  and turned to face the foe. ORIGINAL shows the game's back pictures. It takes
  effect from the next battle.
- **FULL SCREEN**: also cover the empty space around the battle.
- **GEN 5 MOVEMENT**: let clouds, dust and snow drift in the GEN 5 style.

To change them, open the START menu, choose MODS, Kanto Biomes, then OPTIONS.

## Changing the biomes

Everything is in `biomes.lua`: move a map to another biome, edit a pool, or add
a whole new biome. The format is described at the top of that file. Town grass is
in `towns.lua`, and `scenes.lua` picks the battle backgrounds.
