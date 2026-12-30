# Kanto Leaders

Better moves and smarter choices for the gym leaders, your rival, the Elite Four and
the Champion, and a Hard Mode above level 100. For Red and Blue. Needs Kanto Moves.

- **Gym leaders** from Misty on have the same Pokemon with better moves. Brock is
  unchanged, since he comes first.
- **Your rival** has the same Pokemon with better moves, which improve as they level
  up. The first battle, in Oak's lab, is unchanged.
- **The Elite Four** have moves for the types that beat them, and some new
  Pokemon: Bruno has Primeape and Poliwrath in place of Onix, Agatha has Weezing in
  place of Haunter, and Lance has Charizard and Seadra in place of the Dragonairs.
- **The Champion** has the same three teams with better moves.
- **Choices** go by the damage a move would really do. If nothing would knock you
  out, they sometimes use a status move, but not one that would fail.

## Hard Mode

After you become Champion, talk to the trainer beside the door to the Elite Four
at the Indigo Plateau. The Elite Four and the Champion then use levels 101 to 112
until you win, lose or leave. Lorelei adds Articuno, and the Champion has all three
starters.

The same trainer offers a battle with any of the eight gym leaders, as often as you
like. Each has six Pokemon at levels 101 to 107, with Zapdos, Moltres, Mew and Mewtwo
among them. Winning pays money but gives no second badge.

With Kanto Level Caps, the usual levels follow its curve. Hard Mode is the same
with or without it.

Every team is in `teams.lua`.

## Try it

```sh
luajit mods/kanto_leaders/tests/kanto_leaders_test.lua
```

`modkit.py validate` loads a mod by itself, so it reports Kanto Moves as missing.
