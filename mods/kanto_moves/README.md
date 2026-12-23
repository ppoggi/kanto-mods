# Kanto Moves

Moves rebalanced around what each type should feel like, 19 new moves, new
learnsets, TMs in every town and a move tutor for each type. For Red and Blue.
Yellow is untested: some of its maps and learnsets differ.

## Moves

- **Physical and special** is set per move, as in Generation 4, not per type.
- **Strong moves cost something**: recoil, a rest, a miss or a condition. Weak
  signature moves are stronger. Every number is in `moves.lua`.
- **Ghost** does double damage to Psychic.
- **Frozen** Pokemon have about a one in three chance to thaw each turn, and lose
  that turn.
- **Wrap, Bind, Clamp and Fire Spin**: the target can act but not switch, and
  loses 1/16 of its health each turn for four or five turns.
- **Bide** braces for one turn at half damage, then gives back double.
- **Rage** does not lock; hits raise Attack until another move is used.
- **Focus Energy** works, and **Counter** answers any physical move.

## Seeing them

- In battle, the box with a move's type also says PHYS, SPEC or STAT.
- On the status screen, press A for the moves. Each shows its type and kind, and Up
  or Down picks one to see its power and accuracy.

## Learning them

- Moves from the original game keep their original levels, apart from a few that fill
  gaps or are too strong to come early. Added moves fit between them.
- A Pokemon that has not evolved learns moves sooner. After a stone, it learns only
  what its new form adds, so evolving early has a cost. Tutors can make up for it.
- Your first Pokemon has no Grass, Fire or Water move at first, but the rival's does.
- What a Pokemon can learn follows its body and habits, with no exceptions.
- **TMs** are sold in every town's Mart by the town's theme. They are used up, but
  can be bought again. Selling one pays what it always did.
- **Celadon** sells more, plus any TM you have already found. TMs used up before
  this mod was added are not known to it.
- **Tutors** teach moves of one type for 2,000, 5,000 or 10,000, once the Pokemon
  has reached the move's usual level. They teach what it learns by level, and
  moves that suit it but that nothing else gives. A move sold as a TM is only
  taught to a Pokemon that learns it by level.

| Type | Tutor | From |
|---|---|---|
| Rock, Water, Electric, Poison, Psychic, Fire, Ground | the guide in that gym | that badge |
| Grass | the gym guide in the Celadon Diner | the Rainbow Badge |
| Bug | the old man past Viridian Forest | the start |
| Flying | Bill | helping him |
| Ghost | Mr. Fuji | the Poke Flute |
| Ice | a trainer in the Seafoam Islands | the start |
| Fighting | the Karate Master | beating him |
| Dragon, Normal | the guide at Indigo Plateau, Professor Oak | the Elite Four |

## Good to know

- Pokemon in a saved game keep their moves. Trainers use the new learnsets.
- New moves borrow the animation of an old one, and Metronome never picks them.
- It works alone or with Kanto Biomes and Kanto Level Caps.
- The bag, the selling list and the PC show a TM with its move, such as "TM28 DIG".
- The engine has no hook for switching, TM shop prices or item list rows, so the mod wraps
  those functions and is marked as patching engine code.

## Try it

```sh
python3 tools/modkit.py validate mods/kanto_moves
luajit mods/kanto_moves/tests/kanto_moves_test.lua
```
