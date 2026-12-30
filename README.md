# Kanto Mods

Four mods for [gen1recomp](https://github.com/bryanthaboi/gen1recomp), for Red
and Blue. What each one changes, in full: https://ppoggi.github.io/kanto-mods/
The [Pokemon tab](https://ppoggi.github.io/kanto-mods/#pokemon) looks up any Pokemon or move.

| Mod | What it does |
|---|---|
| [Kanto Biomes](mods/kanto_biomes) | Wild areas share a pool of Pokemon by habitat. Towns get tall grass, and battles get full-screen backgrounds in five styles, with your whole Pokemon in view. |
| [Kanto Level Caps](mods/kanto_level_caps) | A level cap that rises with each badge, with the whole game moved to match. |
| [Kanto Moves](mods/kanto_moves) | Every move reviewed, 30 new ones, new learnsets, TM shops and move tutors. [Where the tutors are](https://ppoggi.github.io/kanto-mods/#tutors). |
| [Kanto Leaders](mods/kanto_leaders) | Better teams and choices for the big battles, and a Hard Mode above level 100 with legendaries and gym rematches. Needs Kanto Moves. |

## Install

In the launcher, open **Mods**, **Search**, **Indexes**, **Add index**, and enter
`ppoggi/kanto-mods`. Then install the mods from the list. Or download a `.zip` from [docs/download](docs/download) and use
**Import mod .zip**.

To update, choose **Refresh all** under **Indexes**, then **Update** in the **Search** list.
To update from a `.zip`, delete the installed mod first.

You need your own copy of the game. Nothing here contains game data.

## Making a change

Copy the folders in `mods` into the `mods` folder of gen1recomp to run and test them.
After raising a version in a `manifest.json`, run `python3 tools/pack.py` to rebuild
the downloads and the list the launcher reads.

## Credit

Based on the Pokemon Gen 1 Recompilation Project by BOIS CLUB GAMES, LLC
(https://github.com/bryanthaboi/gen1recomp)

An unofficial fan project, not connected to or endorsed by Nintendo, Creatures Inc.,
GAME FREAK or The Pokémon Company.
