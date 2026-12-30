# Kanto Level Caps

Pokemon stop leveling at a cap that rises with each badge, and every wild area
and trainer is moved to match, so the game uses levels 1 to 100. For Red, Blue
and Yellow.

| Badges | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | Champion |
|---|---|---|---|---|---|---|---|---|---|---|
| Cap | 15 | 25 | 35 | 45 | 55 | 65 | 75 | 85 | 95 | 100 |

- **At the cap** a Pokemon gains no experience, Rare Candy has no effect and the
  Day Care stops. It still earns stat experience.
- **Above the cap** a caught Pokemon can be used, but will not level until the
  cap passes it. The cap counts badges, not which ones.
- **Experience** is multiplied by 1.25 to 8, depending on your badges.
- **Trainers** have the same number of Pokemon, evolved to suit their levels.
  Trade evolutions count too: from level 40 for a trainer who had the middle form in
  the original game, and from 50 for one who had the first. A Pokemon with no move above 40 power gets one TM move it can learn.
- **Fishing** uses the area's wild levels. With Kanto Biomes on, the Old Rod stays at 5.
- **Gifts, prizes, Snorlax and the legendaries** have new levels too.

It works alone or with Kanto Biomes. Together, this mod sets the levels and
Kanto Biomes picks the Pokemon.

Every number is in `levels.lua`.

The engine has no hook for the ghost Marowak's level, so the mod wraps the
function that starts wild battles and is marked as patching engine code.

## Try it

```sh
python3 tools/modkit.py validate mods/kanto_level_caps
luajit mods/kanto_level_caps/tests/kanto_level_caps_test.lua
```
