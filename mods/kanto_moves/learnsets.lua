-- What each Pokemon learns.  "start" is known from the first level, "learn" is
-- { level, move }, and "machines" are the TMs and HMs it can use.
-- Every move has to suit the body and habits of the Pokemon; only Mew learns them all.
--
-- "learn" keeps every move of the original game at its original level, except where it
-- was no better than a move already known: Leer next to Tail Whip (Rhyhorn, Rhydon,
-- Kangaskhan, Tauros, Flareon), and moves of Rhyhorn, Rhydon, Meowth, Persian, Tauros,
-- Snorlax and Chansey that had to come earlier, later or not at all.  Another move
-- is only added in a gap of ten levels or more, where it is a move of the Pokemon's own
-- type or a Normal one, at least five levels from the moves around it and eight from
-- an attack of the same type (Magneton's Static Burst is a level short, and
-- Farfetch'd's Wing Attack sits in a gap of eight).  The moves only one Pokemon learns,
-- such as Leek Slash and Stone Coil, go where they help it most.  Every other
-- move that suits it is in "tutors": { lowest level, move }, taught by the tutor of
-- that type.  A move in both can be taught earlier than it is learned.
return {
  BULBASAUR = {
    start = { "TACKLE", "GROWL" },
    learn = {
      { 7, "LEECH_SEED" }, { 13, "VINE_WHIP" }, { 20, "POISONPOWDER" },
      { 27, "RAZOR_LEAF" }, { 34, "GROWTH" }, { 41, "SLEEP_POWDER" },
      { 48, "SOLARBEAM" },
    },
    tutors = {
      { 8, "ABSORB" }, { 9, "ACID" }, { 24, "MEGA_DRAIN" }, { 30, "SLUDGE" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "TAKE_DOWN", "DOUBLE_EDGE", "RAGE", "MEGA_DRAIN",
      "SOLARBEAM", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "REST", "SUBSTITUTE",
      "ABSORB", "SLUDGE", "CUT",
    },
  },
  IVYSAUR = {
    start = { "TACKLE", "GROWL", "LEECH_SEED" },
    learn = {
      { 7, "LEECH_SEED" }, { 13, "VINE_WHIP" }, { 22, "POISONPOWDER" },
      { 30, "RAZOR_LEAF" }, { 38, "GROWTH" }, { 46, "SLEEP_POWDER" },
      { 54, "SOLARBEAM" },
    },
    tutors = {
      { 8, "ABSORB" }, { 9, "ACID" }, { 26, "MEGA_DRAIN" }, { 32, "SLUDGE" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "TAKE_DOWN", "DOUBLE_EDGE", "RAGE", "MEGA_DRAIN",
      "SOLARBEAM", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "REST", "SUBSTITUTE",
      "ABSORB", "SLUDGE", "CUT",
    },
  },
  VENUSAUR = {
    start = { "TACKLE", "GROWL", "LEECH_SEED", "VINE_WHIP" },
    learn = {
      { 7, "LEECH_SEED" }, { 13, "VINE_WHIP" }, { 22, "POISONPOWDER" },
      { 30, "RAZOR_LEAF" }, { 35, "SLUDGE" }, { 43, "GROWTH" }, { 55, "SLEEP_POWDER" },
      { 65, "SOLARBEAM" },
    },
    tutors = {
      { 8, "ABSORB" }, { 9, "ACID" }, { 26, "MEGA_DRAIN" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "HYPER_BEAM",
      "RAGE", "MEGA_DRAIN", "SOLARBEAM", "EARTHQUAKE", "FISSURE", "MIMIC",
      "DOUBLE_TEAM", "REFLECT", "BIDE", "SKULL_BASH", "REST", "SUBSTITUTE", "TREMOR",
      "ABSORB", "SLUDGE", "HEADBUTT", "CUT", "STRENGTH",
    },
  },
  CHARMANDER = {
    start = { "SCRATCH", "GROWL" },
    learn = {
      { 9, "EMBER" }, { 15, "LEER" }, { 22, "RAGE" }, { 30, "SLASH" },
      { 38, "FLAMETHROWER" }, { 46, "FIRE_SPIN" }, { 54, "FIRE_BLAST" },
    },
    tutors = {
      { 24, "DRAGON_RAGE" }, { 34, "FIRE_PUNCH" }, { 41, "BOILOVER" },
    },
    machines = {
      "MEGA_PUNCH", "SWORDS_DANCE", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE", "DRAGON_RAGE",
      "MIMIC", "DOUBLE_TEAM", "BIDE", "METRONOME", "FIRE_BLAST", "SKULL_BASH", "REST",
      "SUBSTITUTE", "EMBER", "FLAMETHROWER", "WYRM_WRATH", "WYRM_BREATH", "SLASH",
      "THRASH", "FIRE_PUNCH", "CUT", "STRENGTH",
    },
  },
  CHARMELEON = {
    start = { "SCRATCH", "GROWL", "EMBER" },
    learn = {
      { 9, "EMBER" }, { 15, "LEER" }, { 24, "RAGE" }, { 33, "SLASH" },
      { 42, "FLAMETHROWER" }, { 56, "FIRE_SPIN" }, { 61, "FIRE_BLAST" },
    },
    tutors = {
      { 26, "DRAGON_RAGE" }, { 36, "FIRE_PUNCH" }, { 43, "BOILOVER" },
      { 50, "WYRM_BREATH" }, { 54, "WYRM_WRATH" },
    },
    machines = {
      "MEGA_PUNCH", "SWORDS_DANCE", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE", "DRAGON_RAGE",
      "MIMIC", "DOUBLE_TEAM", "BIDE", "METRONOME", "FIRE_BLAST", "SKULL_BASH", "REST",
      "SUBSTITUTE", "EMBER", "FLAMETHROWER", "WYRM_WRATH", "WYRM_BREATH", "SLASH",
      "THRASH", "FIRE_PUNCH", "CUT", "STRENGTH",
    },
  },
  CHARIZARD = {
    start = { "SCRATCH", "GROWL", "EMBER", "LEER" },
    learn = {
      { 9, "EMBER" }, { 15, "LEER" }, { 24, "RAGE" }, { 36, "SLASH" },
      { 41, "RAZOR_WIND" }, { 46, "FLAMETHROWER" }, { 55, "FIRE_SPIN" },
      { 61, "FIRE_BLAST" },
    },
    tutors = {
      { 26, "DRAGON_RAGE" }, { 36, "FIRE_PUNCH" }, { 45, "BOILOVER" },
      { 52, "WYRM_BREATH" }, { 56, "WYRM_WRATH" }, { 58, "SKY_ATTACK" },
    },
    machines = {
      "MEGA_PUNCH", "RAZOR_WIND", "SWORDS_DANCE", "WHIRLWIND", "MEGA_KICK", "TOXIC",
      "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "HYPER_BEAM", "SUBMISSION", "COUNTER",
      "SEISMIC_TOSS", "RAGE", "DRAGON_RAGE", "EARTHQUAKE", "FISSURE", "MIMIC",
      "DOUBLE_TEAM", "REFLECT", "BIDE", "METRONOME", "FIRE_BLAST", "SKULL_BASH",
      "SKY_ATTACK", "REST", "SUBSTITUTE", "TREMOR", "EMBER", "FLAMETHROWER",
      "WYRM_WRATH", "WYRM_BREATH", "HEADBUTT", "SLASH", "THRASH", "WING_ATTACK",
      "FIRE_PUNCH", "CUT", "FLY", "STRENGTH",
    },
  },
  SQUIRTLE = {
    start = { "TACKLE", "TAIL_WHIP" },
    learn = {
      { 8, "BUBBLE" }, { 15, "WATER_GUN" }, { 22, "BITE" }, { 28, "WITHDRAW" },
      { 35, "SKULL_BASH" }, { 42, "HYDRO_PUMP" },
    },
    tutors = {
      { 24, "BUBBLEBEAM" },
    },
    machines = {
      "MEGA_PUNCH", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "BUBBLEBEAM", "WATER_GUN", "ICE_BEAM", "BLIZZARD", "SUBMISSION", "COUNTER",
      "SEISMIC_TOSS", "RAGE", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "METRONOME",
      "SKULL_BASH", "REST", "SUBSTITUTE", "HYDRO_PUMP", "HEADBUTT", "THRASH",
      "AURORA_BEAM", "ICE_PUNCH", "SURF", "STRENGTH",
    },
  },
  WARTORTLE = {
    start = { "TACKLE", "TAIL_WHIP", "BUBBLE" },
    learn = {
      { 8, "BUBBLE" }, { 15, "WATER_GUN" }, { 24, "BITE" }, { 31, "WITHDRAW" },
      { 39, "SKULL_BASH" }, { 47, "HYDRO_PUMP" },
    },
    tutors = {
      { 26, "BUBBLEBEAM" }, { 38, "SLASH" },
    },
    machines = {
      "MEGA_PUNCH", "SWORDS_DANCE", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "BUBBLEBEAM", "WATER_GUN", "ICE_BEAM", "BLIZZARD", "SUBMISSION",
      "COUNTER", "SEISMIC_TOSS", "RAGE", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE",
      "METRONOME", "SKULL_BASH", "REST", "SUBSTITUTE", "HYDRO_PUMP", "HEADBUTT",
      "SLASH", "THRASH", "AURORA_BEAM", "ICE_PUNCH", "CUT", "SURF", "STRENGTH",
    },
  },
  BLASTOISE = {
    start = { "TACKLE", "TAIL_WHIP", "BUBBLE", "WATER_GUN" },
    learn = {
      { 8, "BUBBLE" }, { 15, "WATER_GUN" }, { 24, "BITE" }, { 31, "WITHDRAW" },
      { 37, "BUBBLEBEAM" }, { 42, "SKULL_BASH" }, { 52, "HYDRO_PUMP" },
    },
    tutors = {
      { 26, "BUBBLEBEAM" }, { 40, "SLASH" }, { 50, "TIDEBREAKER" },
    },
    machines = {
      "MEGA_PUNCH", "SWORDS_DANCE", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "BUBBLEBEAM", "WATER_GUN", "ICE_BEAM", "BLIZZARD", "HYPER_BEAM",
      "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE", "EARTHQUAKE", "FISSURE", "MIMIC",
      "DOUBLE_TEAM", "REFLECT", "BIDE", "METRONOME", "SKULL_BASH", "REST", "SUBSTITUTE",
      "TREMOR", "HYDRO_PUMP", "HEADBUTT", "SLASH", "THRASH", "AURORA_BEAM", "ICE_PUNCH",
      "TIDEBREAKER", "CUT", "SURF", "STRENGTH",
    },
  },
  CATERPIE = {
    start = { "TACKLE", "STRING_SHOT" },
    learn = {},
    machines = {
      "TOXIC", "TAKE_DOWN", "DOUBLE_EDGE", "RAGE", "MIMIC", "DOUBLE_TEAM", "BIDE",
      "REST", "SUBSTITUTE",
    },
  },
  METAPOD = {
    start = { "HARDEN" },
    learn = {},
    machines = {
      "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "RAGE", "MIMIC", "DOUBLE_TEAM",
      "REFLECT", "BIDE", "SKULL_BASH", "REST", "SUBSTITUTE", "HEADBUTT",
    },
  },
  BUTTERFREE = {
    start = { "CONFUSION" },
    learn = {
      { 12, "CONFUSION" }, { 15, "POISONPOWDER" }, { 16, "STUN_SPORE" },
      { 17, "SLEEP_POWDER" }, { 21, "SUPERSONIC" }, { 26, "WHIRLWIND" },
      { 32, "PSYBEAM" }, { 40, "SCALE_DUST" }, { 48, "RAZOR_WIND" },
    },
    machines = {
      "RAZOR_WIND", "WHIRLWIND", "TOXIC", "TAKE_DOWN", "DOUBLE_EDGE", "HYPER_BEAM",
      "RAGE", "MEGA_DRAIN", "PSYCHIC_M", "TELEPORT", "MIMIC", "DOUBLE_TEAM", "REFLECT",
      "BIDE", "SWIFT", "DREAM_EATER", "SKY_ATTACK", "REST", "THUNDER_WAVE", "PSYWAVE",
      "SUBSTITUTE", "ABSORB", "SLUDGE", "CONFUSION", "PSYBEAM", "WING_ATTACK",
      "FLASH",
    },
  },
  WEEDLE = {
    start = { "POISON_STING", "STRING_SHOT" },
    learn = {},
    tutors = {
      { 12, "PIN_MISSILE" }, { 15, "VENOM_LANCE" }, { 20, "SLUDGE" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "TAKE_DOWN", "DOUBLE_EDGE", "RAGE", "MIMIC",
      "DOUBLE_TEAM", "BIDE", "REST", "SUBSTITUTE", "POISON_STING", "VENOM_LANCE",
      "SLUDGE",
    },
  },
  KAKUNA = {
    start = { "HARDEN" },
    learn = {},
    machines = {
      "SWORDS_DANCE", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "RAGE",
      "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "SKULL_BASH", "REST", "SUBSTITUTE",
      "POISON_STING", "VENOM_LANCE", "SLUDGE", "HEADBUTT",
    },
  },
  BEEDRILL = {
    start = { "FURY_ATTACK" },
    learn = {
      { 12, "FURY_ATTACK" }, { 16, "FOCUS_ENERGY" }, { 20, "TWINEEDLE" },
      { 25, "RAGE" }, { 30, "PIN_MISSILE" }, { 35, "AGILITY" },
      { 40, "VENOM_LANCE" },
    },
    tutors = {
      { 11, "POISON_STING" }, { 22, "VENOM_LANCE" }, { 24, "WING_ATTACK" },
      { 33, "BODY_SLAM" }, { 40, "MANTIS_BLOW" },
    },
    machines = {
      "RAZOR_WIND", "SWORDS_DANCE", "WHIRLWIND", "TOXIC", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "HYPER_BEAM", "RAGE", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE",
      "SWIFT", "SKULL_BASH", "SKY_ATTACK", "REST", "SUBSTITUTE", "POISON_STING",
      "VENOM_LANCE", "SLUDGE", "THRASH", "WING_ATTACK", "JETSTREAM", "CUT",
    },
  },
  PIDGEY = {
    start = { "GUST" },
    learn = {
      { 5, "SAND_ATTACK" }, { 12, "QUICK_ATTACK" }, { 19, "WHIRLWIND" },
      { 28, "WING_ATTACK" }, { 36, "AGILITY" }, { 44, "MIRROR_MOVE" },
      { 56, "SKY_ATTACK" },
    },
    tutors = {
      { 5, "PECK" }, { 5, "TACKLE" }, { 34, "DRILL_PECK" },
    },
    machines = {
      "RAZOR_WIND", "WHIRLWIND", "TOXIC", "TAKE_DOWN", "DOUBLE_EDGE", "RAGE", "MIMIC",
      "DOUBLE_TEAM", "REFLECT", "BIDE", "SWIFT", "SKULL_BASH", "SKY_ATTACK", "REST",
      "SUBSTITUTE", "WING_ATTACK", "JETSTREAM", "DRILL_PECK", "FLY",
    },
  },
  PIDGEOTTO = {
    start = { "GUST", "SAND_ATTACK" },
    learn = {
      { 5, "SAND_ATTACK" }, { 12, "QUICK_ATTACK" }, { 21, "WHIRLWIND" },
      { 31, "WING_ATTACK" }, { 40, "AGILITY" }, { 49, "MIRROR_MOVE" },
      { 56, "SKY_ATTACK" },
    },
    tutors = {
      { 5, "PECK" }, { 5, "TACKLE" }, { 36, "DRILL_PECK" }, { 42, "BODY_SLAM" },
    },
    machines = {
      "RAZOR_WIND", "SWORDS_DANCE", "WHIRLWIND", "TOXIC", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "RAGE", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "SWIFT",
      "SKULL_BASH", "SKY_ATTACK", "REST", "SUBSTITUTE", "SLASH", "THRASH",
      "WING_ATTACK", "JETSTREAM", "DRILL_PECK", "CUT", "FLY",
    },
  },
  PIDGEOT = {
    start = { "GUST", "SAND_ATTACK", "QUICK_ATTACK" },
    learn = {
      { 5, "SAND_ATTACK" }, { 12, "QUICK_ATTACK" }, { 21, "WHIRLWIND" },
      { 31, "WING_ATTACK" }, { 39, "DRILL_PECK" }, { 44, "AGILITY" },
      { 49, "DOUBLE_EDGE" }, { 54, "MIRROR_MOVE" }, { 59, "SKY_ATTACK" },
    },
    tutors = {
      { 5, "TACKLE" }, { 44, "BODY_SLAM" },
    },
    machines = {
      "RAZOR_WIND", "SWORDS_DANCE", "WHIRLWIND", "TOXIC", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "HYPER_BEAM", "RAGE", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE",
      "SWIFT", "SKULL_BASH", "SKY_ATTACK", "REST", "SUBSTITUTE", "SLASH", "THRASH",
      "WING_ATTACK", "JETSTREAM", "DRILL_PECK", "CUT", "FLY",
    },
  },
  RATTATA = {
    start = { "TACKLE", "TAIL_WHIP" },
    learn = {
      { 7, "QUICK_ATTACK" }, { 14, "HYPER_FANG" }, { 23, "FOCUS_ENERGY" },
      { 34, "SUPER_FANG" },
    },
    tutors = {
      { 22, "SLAM" }, { 40, "BODY_SLAM" },
    },
    machines = {
      "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "RAGE", "DIG", "MIMIC",
      "DOUBLE_TEAM", "BIDE", "SWIFT", "SKULL_BASH", "REST", "SUBSTITUTE", "TREMOR",
      "THRASH",
    },
  },
  RATICATE = {
    start = { "TACKLE", "TAIL_WHIP", "QUICK_ATTACK" },
    learn = {
      { 7, "QUICK_ATTACK" }, { 14, "HYPER_FANG" }, { 27, "FOCUS_ENERGY" },
      { 41, "SUPER_FANG" }, { 52, "DOUBLE_EDGE" },
    },
    tutors = {
      { 24, "SLAM" }, { 42, "BODY_SLAM" },
    },
    machines = {
      "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "HYPER_BEAM", "RAGE", "DIG",
      "MIMIC", "DOUBLE_TEAM", "BIDE", "SWIFT", "SKULL_BASH", "REST", "SUBSTITUTE",
      "TREMOR", "THRASH",
    },
  },
  SPEAROW = {
    start = { "PECK", "GROWL" },
    learn = {
      { 9, "LEER" }, { 15, "FURY_ATTACK" }, { 22, "MIRROR_MOVE" },
      { 29, "DRILL_PECK" }, { 36, "AGILITY" }, { 50, "DOUBLE_EDGE" },
      { 56, "SKY_ATTACK" },
    },
    tutors = {
      { 5, "TACKLE" }, { 24, "WING_ATTACK" }, { 40, "BODY_SLAM" },
    },
    machines = {
      "RAZOR_WIND", "WHIRLWIND", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "RAGE", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "SWIFT", "SKULL_BASH",
      "SKY_ATTACK", "REST", "SUBSTITUTE", "THRASH", "WING_ATTACK", "JETSTREAM",
      "DRILL_PECK", "FLY",
    },
  },
  FEAROW = {
    start = { "PECK", "GROWL", "LEER" },
    learn = {
      { 9, "LEER" }, { 15, "FURY_ATTACK" }, { 25, "MIRROR_MOVE" },
      { 34, "DRILL_PECK" }, { 43, "AGILITY" }, { 50, "DOUBLE_EDGE" },
      { 56, "SKY_ATTACK" },
    },
    tutors = {
      { 5, "TACKLE" }, { 26, "WING_ATTACK" }, { 42, "BODY_SLAM" },
    },
    machines = {
      "RAZOR_WIND", "SWORDS_DANCE", "WHIRLWIND", "TOXIC", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "HYPER_BEAM", "RAGE", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE",
      "SWIFT", "SKULL_BASH", "SKY_ATTACK", "REST", "SUBSTITUTE", "SLASH", "THRASH",
      "WING_ATTACK", "JETSTREAM", "DRILL_PECK", "CUT", "FLY",
    },
  },
  EKANS = {
    start = { "WRAP", "LEER" },
    learn = {
      { 10, "POISON_STING" }, { 17, "BITE" }, { 24, "GLARE" }, { 31, "SCREECH" },
      { 38, "ACID" },
    },
    tutors = {
      { 20, "VENOM_LANCE" }, { 30, "SLUDGE" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "RAGE", "DIG",
      "MIMIC", "DOUBLE_TEAM", "BIDE", "SKULL_BASH", "REST", "SUBSTITUTE", "TREMOR",
      "DREAD_GAZE", "POISON_STING", "VENOM_LANCE", "SLUDGE", "THRASH", "STRENGTH",
    },
  },
  ARBOK = {
    start = { "WRAP", "LEER", "POISON_STING" },
    learn = {
      { 10, "POISON_STING" }, { 17, "BITE" }, { 22, "VENOM_LANCE" }, { 27, "GLARE" },
      { 36, "SCREECH" }, { 41, "COBRA_STRIKE" }, { 47, "ACID" },
    },
    tutors = {
      { 32, "SLUDGE" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "HYPER_BEAM",
      "RAGE", "DIG", "MIMIC", "DOUBLE_TEAM", "BIDE", "SKULL_BASH", "REST",
      "SUBSTITUTE", "TREMOR", "DREAD_GAZE", "POISON_STING", "VENOM_LANCE", "SLUDGE",
      "THRASH", "STRENGTH",
    },
  },
  PIKACHU = {
    start = { "THUNDERSHOCK", "GROWL" },
    learn = {
      { 9, "THUNDER_WAVE" }, { 16, "QUICK_ATTACK" }, { 21, "STATIC_BURST" },
      { 26, "SWIFT" }, { 33, "AGILITY" }, { 43, "THUNDER" },
    },
    tutors = {
      { 35, "THUNDERPUNCH" }, { 37, "MEGA_PUNCH" }, { 41, "THUNDERBOLT" },
    },
    machines = {
      "MEGA_PUNCH", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE", "THUNDERBOLT", "THUNDER",
      "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "METRONOME", "SWIFT", "REST",
      "THUNDER_WAVE", "SUBSTITUTE", "THUNDERSHOCK", "STATIC_BURST", "THUNDERPUNCH",
      "FLASH",
    },
  },
  RAICHU = {
    start = { "THUNDERSHOCK", "GROWL", "THUNDER_WAVE" },
    learn = {},
    machines = {
      "MEGA_PUNCH", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "HYPER_BEAM", "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE", "THUNDERBOLT",
      "THUNDER", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "METRONOME", "SWIFT",
      "SKULL_BASH", "REST", "THUNDER_WAVE", "SUBSTITUTE", "THUNDERSHOCK",
      "STATIC_BURST", "THRASH", "THUNDERPUNCH", "FLASH",
    },
  },
  SANDSHREW = {
    start = { "SCRATCH" },
    learn = {
      { 10, "SAND_ATTACK" }, { 17, "SLASH" }, { 24, "POISON_STING" }, { 31, "SWIFT" },
      { 38, "FURY_SWIPES" }, { 50, "EARTHQUAKE" },
    },
    tutors = {
      { 12, "ROCK_THROW" }, { 16, "TREMOR" }, { 34, "DIG" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "RAGE",
      "EARTHQUAKE", "FISSURE", "DIG", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE",
      "SKULL_BASH", "REST", "ROCK_SLIDE", "SUBSTITUTE", "TREMOR", "ROCK_THROW",
      "BOULDER_BASH", "HEADBUTT", "SLASH", "CUT", "STRENGTH",
    },
  },
  SANDSLASH = {
    start = { "SCRATCH", "SAND_ATTACK" },
    learn = {
      { 10, "SAND_ATTACK" }, { 17, "SLASH" }, { 22, "TREMOR" }, { 27, "POISON_STING" },
      { 36, "SWIFT" }, { 41, "DIG" }, { 47, "FURY_SWIPES" }, { 52, "EARTHQUAKE" },
    },
    tutors = {
      { 12, "ROCK_THROW" }, { 28, "SPIKE_CANNON" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "HYPER_BEAM",
      "RAGE", "EARTHQUAKE", "FISSURE", "DIG", "MIMIC", "DOUBLE_TEAM", "REFLECT",
      "BIDE", "SKULL_BASH", "REST", "ROCK_SLIDE", "SUBSTITUTE", "TREMOR", "ROCK_THROW",
      "BOULDER_BASH", "HEADBUTT", "SLASH", "THRASH", "CUT", "STRENGTH",
    },
  },
  NIDORAN_F = {
    start = { "GROWL", "TACKLE" },
    learn = {
      { 8, "SCRATCH" }, { 14, "POISON_STING" }, { 21, "TAIL_WHIP" }, { 29, "BITE" },
      { 36, "FURY_SWIPES" }, { 43, "DOUBLE_KICK" },
    },
    tutors = {
      { 8, "ACID" }, { 20, "VENOM_LANCE" }, { 30, "SLUDGE" },
    },
    machines = {
      "SWORDS_DANCE", "MEGA_KICK", "TOXIC", "HORN_DRILL", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "RAGE", "MIMIC", "DOUBLE_TEAM", "BIDE", "SKULL_BASH", "REST",
      "SUBSTITUTE", "POISON_STING", "VENOM_LANCE", "SLUDGE", "HEADBUTT", "SLASH", "CUT",
    },
  },
  NIDORINA = {
    start = { "GROWL", "TACKLE", "SCRATCH" },
    learn = {
      { 8, "SCRATCH" }, { 14, "POISON_STING" }, { 23, "TAIL_WHIP" }, { 32, "BITE" },
      { 41, "FURY_SWIPES" }, { 50, "DOUBLE_KICK" },
    },
    tutors = {
      { 8, "ACID" }, { 22, "VENOM_LANCE" }, { 32, "SLUDGE" }, { 36, "HORN_ATTACK" },
    },
    machines = {
      "SWORDS_DANCE", "MEGA_KICK", "TOXIC", "HORN_DRILL", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "RAGE", "DIG", "MIMIC", "DOUBLE_TEAM", "BIDE", "SKULL_BASH",
      "REST", "SUBSTITUTE", "TREMOR", "POISON_STING", "VENOM_LANCE", "SLUDGE",
      "HEADBUTT", "SLASH", "CUT",
    },
  },
  NIDOQUEEN = {
    start = { "TACKLE", "SCRATCH", "TAIL_WHIP", "BODY_SLAM" },
    learn = {
      { 8, "SCRATCH" }, { 14, "POISON_STING" }, { 23, "BODY_SLAM" }, { 31, "TREMOR" },
      { 41, "DIG" }, { 52, "EARTHQUAKE" },
    },
    machines = {
      "MEGA_PUNCH", "SWORDS_DANCE", "MEGA_KICK", "TOXIC", "HORN_DRILL", "BODY_SLAM",
      "TAKE_DOWN", "DOUBLE_EDGE", "HYPER_BEAM", "SUBMISSION", "COUNTER",
      "SEISMIC_TOSS", "RAGE", "EARTHQUAKE", "FISSURE", "DIG", "MIMIC", "DOUBLE_TEAM",
      "REFLECT", "BIDE", "METRONOME", "SKULL_BASH", "REST", "ROCK_SLIDE", "SUBSTITUTE",
      "TREMOR", "ROCK_THROW", "BOULDER_BASH", "POISON_STING", "VENOM_LANCE", "SLUDGE",
      "HEADBUTT", "SLASH", "THRASH", "CUT", "SURF", "STRENGTH",
    },
  },
  NIDORAN_M = {
    start = { "LEER", "TACKLE" },
    learn = {
      { 8, "HORN_ATTACK" }, { 14, "POISON_STING" }, { 21, "FOCUS_ENERGY" },
      { 29, "FURY_ATTACK" }, { 36, "HORN_DRILL" }, { 43, "DOUBLE_KICK" },
    },
    tutors = {
      { 20, "VENOM_LANCE" },
    },
    machines = {
      "SWORDS_DANCE", "MEGA_KICK", "TOXIC", "HORN_DRILL", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "RAGE", "MIMIC", "DOUBLE_TEAM", "BIDE", "SKULL_BASH", "REST",
      "SUBSTITUTE", "POISON_STING", "VENOM_LANCE", "SLUDGE", "HEADBUTT", "THRASH",
    },
  },
  NIDORINO = {
    start = { "LEER", "TACKLE", "HORN_ATTACK" },
    learn = {
      { 8, "HORN_ATTACK" }, { 14, "POISON_STING" }, { 23, "FOCUS_ENERGY" },
      { 32, "FURY_ATTACK" }, { 41, "HORN_DRILL" }, { 50, "DOUBLE_KICK" },
    },
    tutors = {
      { 22, "VENOM_LANCE" },
    },
    machines = {
      "SWORDS_DANCE", "MEGA_KICK", "TOXIC", "HORN_DRILL", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "RAGE", "DIG", "MIMIC", "DOUBLE_TEAM", "BIDE", "SKULL_BASH",
      "REST", "SUBSTITUTE", "TREMOR", "POISON_STING", "VENOM_LANCE", "SLUDGE",
      "HEADBUTT", "THRASH",
    },
  },
  NIDOKING = {
    start = { "TACKLE", "HORN_ATTACK", "POISON_STING", "THRASH" },
    learn = {
      { 8, "HORN_ATTACK" }, { 14, "POISON_STING" }, { 23, "THRASH" }, { 31, "TREMOR" },
      { 41, "DIG" }, { 52, "EARTHQUAKE" },
    },
    machines = {
      "MEGA_PUNCH", "SWORDS_DANCE", "MEGA_KICK", "TOXIC", "HORN_DRILL", "BODY_SLAM",
      "TAKE_DOWN", "DOUBLE_EDGE", "HYPER_BEAM", "SUBMISSION", "COUNTER",
      "SEISMIC_TOSS", "RAGE", "EARTHQUAKE", "FISSURE", "DIG", "MIMIC", "DOUBLE_TEAM",
      "REFLECT", "BIDE", "METRONOME", "SKULL_BASH", "REST", "ROCK_SLIDE", "SUBSTITUTE",
      "TREMOR", "ROCK_THROW", "BOULDER_BASH", "POISON_STING", "VENOM_LANCE", "SLUDGE",
      "HEADBUTT", "SLASH", "THRASH", "CUT", "SURF", "STRENGTH",
    },
  },
  CLEFAIRY = {
    start = { "POUND", "GROWL" },
    learn = {
      { 13, "SING" }, { 18, "DOUBLESLAP" }, { 24, "MINIMIZE" }, { 31, "METRONOME" },
      { 39, "DEFENSE_CURL" }, { 48, "LIGHT_SCREEN" }, { 54, "DOUBLE_EDGE" },
    },
    tutors = {
      { 22, "SWIFT" }, { 34, "MEGA_PUNCH" },
    },
    machines = {
      "MEGA_PUNCH", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE", "PSYCHIC_M", "TELEPORT",
      "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "METRONOME", "SWIFT", "SKULL_BASH",
      "REST", "THUNDER_WAVE", "PSYWAVE", "SUBSTITUTE", "CONFUSION", "PSYBEAM",
      "STRENGTH", "FLASH",
    },
  },
  CLEFABLE = {
    start = { "SING", "DOUBLESLAP", "MINIMIZE", "METRONOME" },
    learn = {},
    machines = {
      "MEGA_PUNCH", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "HYPER_BEAM", "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE", "PSYCHIC_M",
      "TELEPORT", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "METRONOME", "SWIFT",
      "SKULL_BASH", "REST", "THUNDER_WAVE", "PSYWAVE", "SUBSTITUTE", "CONFUSION",
      "PSYBEAM", "STRENGTH", "FLASH",
    },
  },
  VULPIX = {
    start = { "EMBER", "TAIL_WHIP" },
    learn = {
      { 16, "QUICK_ATTACK" }, { 21, "ROAR" }, { 28, "CONFUSE_RAY" },
      { 35, "FLAMETHROWER" }, { 42, "FIRE_SPIN" }, { 54, "FIRE_BLAST" },
    },
    tutors = {
      { 26, "DREAD_GAZE" }, { 41, "BOILOVER" },
    },
    machines = {
      "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "RAGE", "DIG", "MIMIC",
      "DOUBLE_TEAM", "BIDE", "FIRE_BLAST", "SWIFT", "SKULL_BASH", "REST", "SUBSTITUTE",
      "TREMOR", "DREAD_GAZE", "EMBER", "FLAMETHROWER", "THRASH", "CINDER_RUSH",
    },
  },
  NINETALES = {
    start = { "EMBER", "TAIL_WHIP", "QUICK_ATTACK", "ROAR" },
    learn = {},
    machines = {
      "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "HYPER_BEAM", "RAGE", "DIG",
      "PSYCHIC_M", "TELEPORT", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "FIRE_BLAST",
      "SWIFT", "SKULL_BASH", "DREAM_EATER", "REST", "THUNDER_WAVE", "PSYWAVE",
      "SUBSTITUTE", "TREMOR", "DREAD_GAZE", "CONFUSION", "PSYBEAM", "EMBER",
      "FLAMETHROWER", "THRASH", "CINDER_RUSH", "FLASH",
    },
  },
  JIGGLYPUFF = {
    start = { "SING" },
    learn = {
      { 9, "POUND" }, { 14, "DISABLE" }, { 19, "DEFENSE_CURL" }, { 24, "DOUBLESLAP" },
      { 29, "REST" }, { 34, "BODY_SLAM" }, { 39, "DOUBLE_EDGE" },
    },
    tutors = {
      { 5, "TACKLE" }, { 22, "SWIFT" }, { 34, "MEGA_PUNCH" },
    },
    machines = {
      "MEGA_PUNCH", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE", "PSYCHIC_M", "TELEPORT",
      "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "METRONOME", "SWIFT", "SKULL_BASH",
      "DREAM_EATER", "REST", "THUNDER_WAVE", "PSYWAVE", "SUBSTITUTE", "CONFUSION",
      "PSYBEAM", "STRENGTH", "FLASH",
    },
  },
  WIGGLYTUFF = {
    start = { "SING", "DISABLE", "DEFENSE_CURL", "DOUBLESLAP" },
    learn = {},
    machines = {
      "MEGA_PUNCH", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "HYPER_BEAM", "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE", "PSYCHIC_M",
      "TELEPORT", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "METRONOME", "SWIFT",
      "SKULL_BASH", "DREAM_EATER", "REST", "THUNDER_WAVE", "PSYWAVE", "SUBSTITUTE",
      "CONFUSION", "PSYBEAM", "STRENGTH", "FLASH",
    },
  },
  ZUBAT = {
    start = { "LEECH_LIFE", "GUST" },
    learn = {
      { 10, "SUPERSONIC" }, { 15, "BITE" }, { 21, "CONFUSE_RAY" },
      { 28, "WING_ATTACK" }, { 36, "HAZE" }, { 56, "SKY_ATTACK" },
    },
    tutors = {
      { 6, "POISON_STING" }, { 8, "ACID" }, { 20, "VENOM_LANCE" }, { 26, "RAZOR_WIND" },
      { 30, "SLUDGE" },
    },
    machines = {
      "RAZOR_WIND", "SWORDS_DANCE", "WHIRLWIND", "TOXIC", "TAKE_DOWN", "DOUBLE_EDGE",
      "RAGE", "MEGA_DRAIN", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "SKY_ATTACK",
      "REST", "SUBSTITUTE", "ABSORB", "POISON_STING", "VENOM_LANCE", "SLUDGE",
      "WING_ATTACK",
    },
  },
  GOLBAT = {
    start = { "LEECH_LIFE", "SCREECH", "BITE", "GUST" },
    learn = {
      { 10, "SUPERSONIC" }, { 15, "BITE" }, { 21, "CONFUSE_RAY" },
      { 26, "VENOM_LANCE" }, { 32, "WING_ATTACK" }, { 37, "SLUDGE" }, { 43, "HAZE" },
      { 56, "SKY_ATTACK" },
    },
    tutors = {
      { 6, "POISON_STING" }, { 8, "ACID" }, { 30, "RAZOR_WIND" },
    },
    machines = {
      "RAZOR_WIND", "SWORDS_DANCE", "WHIRLWIND", "TOXIC", "TAKE_DOWN", "DOUBLE_EDGE",
      "HYPER_BEAM", "RAGE", "MEGA_DRAIN", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE",
      "SKY_ATTACK", "REST", "SUBSTITUTE", "ABSORB", "POISON_STING", "VENOM_LANCE",
      "SLUDGE", "WING_ATTACK", "FLY",
    },
  },
  ODDISH = {
    start = { "ABSORB" },
    learn = {
      { 15, "POISONPOWDER" }, { 17, "STUN_SPORE" }, { 19, "SLEEP_POWDER" },
      { 24, "ACID" }, { 33, "PETAL_DANCE" }, { 38, "SLUDGE" }, { 46, "SOLARBEAM" },
    },
    tutors = {
      { 24, "MEGA_DRAIN" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "TAKE_DOWN", "DOUBLE_EDGE", "RAGE", "MEGA_DRAIN",
      "SOLARBEAM", "DIG", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "REST",
      "SUBSTITUTE", "TREMOR", "ABSORB", "SLUDGE", "CUT",
    },
  },
  GLOOM = {
    start = { "ABSORB", "POISONPOWDER", "STUN_SPORE" },
    learn = {
      { 15, "POISONPOWDER" }, { 17, "STUN_SPORE" }, { 19, "SLEEP_POWDER" },
      { 28, "ACID" }, { 38, "PETAL_DANCE" }, { 43, "SLUDGE" }, { 52, "SOLARBEAM" },
    },
    tutors = {
      { 26, "MEGA_DRAIN" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "TAKE_DOWN", "DOUBLE_EDGE", "RAGE", "MEGA_DRAIN",
      "SOLARBEAM", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "REST", "SUBSTITUTE",
      "ABSORB", "SLUDGE", "CUT",
    },
  },
  VILEPLUME = {
    start = { "STUN_SPORE", "SLEEP_POWDER", "ACID", "PETAL_DANCE" },
    learn = {
      { 15, "POISONPOWDER" }, { 17, "STUN_SPORE" }, { 19, "SLEEP_POWDER" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "TAKE_DOWN", "DOUBLE_EDGE", "HYPER_BEAM", "RAGE",
      "MEGA_DRAIN", "SOLARBEAM", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "REST",
      "SUBSTITUTE", "ABSORB", "SLUDGE", "CUT",
    },
  },
  PARAS = {
    start = { "SCRATCH" },
    learn = {
      { 13, "STUN_SPORE" }, { 20, "LEECH_LIFE" }, { 27, "SPORE" }, { 34, "SLASH" },
      { 41, "GROWTH" },
    },
    tutors = {
      { 24, "MEGA_DRAIN" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "TAKE_DOWN", "DOUBLE_EDGE", "RAGE", "MEGA_DRAIN",
      "SOLARBEAM", "DIG", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "REST",
      "SUBSTITUTE", "TREMOR", "ABSORB", "SLASH", "CUT",
    },
  },
  PARASECT = {
    start = { "SCRATCH", "STUN_SPORE", "LEECH_LIFE" },
    learn = {
      { 13, "STUN_SPORE" }, { 20, "LEECH_LIFE" }, { 25, "MEGA_DRAIN" }, { 30, "SPORE" },
      { 39, "SLASH" }, { 48, "GROWTH" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "TAKE_DOWN", "DOUBLE_EDGE", "HYPER_BEAM", "RAGE",
      "MEGA_DRAIN", "SOLARBEAM", "DIG", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE",
      "REST", "SUBSTITUTE", "TREMOR", "ABSORB", "SLASH", "CUT",
    },
  },
  VENONAT = {
    start = { "TACKLE", "DISABLE" },
    learn = {
      { 8, "ACID" }, { 24, "POISONPOWDER" }, { 27, "LEECH_LIFE" }, { 30, "STUN_SPORE" },
      { 35, "PSYBEAM" }, { 38, "SLEEP_POWDER" }, { 43, "PSYCHIC_M" },
    },
    tutors = {
      { 32, "SLUDGE" },
    },
    machines = {
      "TOXIC", "TAKE_DOWN", "DOUBLE_EDGE", "RAGE", "MEGA_DRAIN", "PSYCHIC_M",
      "TELEPORT", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "SWIFT", "DREAM_EATER",
      "REST", "THUNDER_WAVE", "PSYWAVE", "SUBSTITUTE", "ABSORB", "SLUDGE", "CONFUSION",
      "PSYBEAM", "FLASH",
    },
  },
  VENOMOTH = {
    start = { "TACKLE", "DISABLE", "POISONPOWDER", "LEECH_LIFE" },
    learn = {
      { 8, "ACID" }, { 24, "POISONPOWDER" }, { 27, "LEECH_LIFE" }, { 30, "STUN_SPORE" },
      { 38, "PSYBEAM" }, { 43, "SLEEP_POWDER" }, { 50, "PSYCHIC_M" },
    },
    tutors = {
      { 33, "SCALE_DUST" }, { 34, "SLUDGE" },
    },
    machines = {
      "RAZOR_WIND", "WHIRLWIND", "TOXIC", "TAKE_DOWN", "DOUBLE_EDGE", "HYPER_BEAM",
      "RAGE", "MEGA_DRAIN", "PSYCHIC_M", "TELEPORT", "MIMIC", "DOUBLE_TEAM", "REFLECT",
      "BIDE", "SWIFT", "DREAM_EATER", "SKY_ATTACK", "REST", "THUNDER_WAVE", "PSYWAVE",
      "SUBSTITUTE", "ABSORB", "SLUDGE", "CONFUSION", "PSYBEAM", "WING_ATTACK", "FLY",
      "FLASH",
    },
  },
  DIGLETT = {
    start = { "SCRATCH" },
    learn = {
      { 15, "GROWL" }, { 19, "DIG" }, { 24, "SAND_ATTACK" }, { 31, "SLASH" },
      { 40, "EARTHQUAKE" },
    },
    tutors = {
      { 12, "ROCK_THROW" }, { 17, "TREMOR" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "TAKE_DOWN", "DOUBLE_EDGE", "RAGE", "DIG", "MIMIC",
      "DOUBLE_TEAM", "BIDE", "REST", "ROCK_SLIDE", "SUBSTITUTE", "TREMOR", "ROCK_THROW",
      "BOULDER_BASH", "SLASH", "CUT",
    },
  },
  DUGTRIO = {
    start = { "SCRATCH", "GROWL", "DIG" },
    learn = {
      { 15, "GROWL" }, { 19, "DIG" }, { 24, "SAND_ATTACK" }, { 35, "SLASH" },
      { 47, "EARTHQUAKE" },
    },
    tutors = {
      { 12, "ROCK_THROW" }, { 17, "TREMOR" }, { 30, "BOULDER_BASH" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "TAKE_DOWN", "DOUBLE_EDGE", "HYPER_BEAM", "RAGE",
      "EARTHQUAKE", "FISSURE", "DIG", "MIMIC", "DOUBLE_TEAM", "BIDE", "SWIFT", "REST",
      "ROCK_SLIDE", "TRI_ATTACK", "SUBSTITUTE", "TREMOR", "ROCK_THROW", "BOULDER_BASH",
      "SLASH", "CUT",
    },
  },
  MEOWTH = {
    start = { "SCRATCH", "GROWL" },
    learn = {
      { 12, "BITE" }, { 17, "PAY_DAY" }, { 24, "SCREECH" }, { 33, "FURY_SWIPES" },
      { 39, "SLASH" }, { 44, "TAKE_DOWN" },
    },
    tutors = {
      { 5, "TACKLE" }, { 26, "SWIFT" }, { 40, "BODY_SLAM" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "PAY_DAY",
      "RAGE", "MIMIC", "DOUBLE_TEAM", "BIDE", "SWIFT", "SKULL_BASH", "REST",
      "SUBSTITUTE", "SLASH", "THRASH", "CUT",
    },
  },
  PERSIAN = {
    start = { "SCRATCH", "GROWL", "BITE", "SCREECH" },
    learn = {
      { 12, "BITE" }, { 17, "PAY_DAY" }, { 24, "SCREECH" }, { 37, "FURY_SWIPES" },
      { 44, "SLASH" }, { 51, "TAKE_DOWN" },
    },
    tutors = {
      { 26, "SWIFT" }, { 42, "BODY_SLAM" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "HYPER_BEAM",
      "PAY_DAY", "RAGE", "MIMIC", "DOUBLE_TEAM", "BIDE", "SWIFT", "SKULL_BASH", "REST",
      "SUBSTITUTE", "SLASH", "THRASH", "CUT",
    },
  },
  PSYDUCK = {
    start = { "SCRATCH", "BUBBLE" },
    learn = {
      { 10, "WATER_GUN" }, { 23, "BUBBLEBEAM" }, { 28, "TAIL_WHIP" }, { 31, "DISABLE" },
      { 36, "CONFUSION" }, { 43, "FURY_SWIPES" }, { 52, "HYDRO_PUMP" },
    },
    tutors = {
      { 36, "SLASH" },
    },
    machines = {
      "MEGA_PUNCH", "SWORDS_DANCE", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "BUBBLEBEAM", "WATER_GUN", "ICE_BEAM", "BLIZZARD", "SUBMISSION",
      "COUNTER", "SEISMIC_TOSS", "RAGE", "PSYCHIC_M", "TELEPORT", "MIMIC",
      "DOUBLE_TEAM", "REFLECT", "BIDE", "METRONOME", "SWIFT", "SKULL_BASH",
      "DREAM_EATER", "REST", "THUNDER_WAVE", "PSYWAVE", "SUBSTITUTE", "HYDRO_PUMP",
      "CONFUSION", "PSYBEAM", "SLASH", "AURORA_BEAM", "ICE_PUNCH", "CUT", "SURF",
      "STRENGTH", "FLASH",
    },
  },
  GOLDUCK = {
    start = { "SCRATCH", "TAIL_WHIP", "DISABLE", "BUBBLE" },
    learn = {
      { 10, "WATER_GUN" }, { 23, "BUBBLEBEAM" }, { 28, "TAIL_WHIP" }, { 31, "DISABLE" },
      { 39, "CONFUSION" }, { 48, "FURY_SWIPES" }, { 59, "HYDRO_PUMP" },
    },
    tutors = {
      { 38, "SLASH" },
    },
    machines = {
      "MEGA_PUNCH", "SWORDS_DANCE", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "BUBBLEBEAM", "WATER_GUN", "ICE_BEAM", "BLIZZARD", "HYPER_BEAM",
      "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE", "PSYCHIC_M", "TELEPORT", "MIMIC",
      "DOUBLE_TEAM", "REFLECT", "BIDE", "METRONOME", "SWIFT", "SKULL_BASH",
      "DREAM_EATER", "REST", "THUNDER_WAVE", "PSYWAVE", "SUBSTITUTE", "HYDRO_PUMP",
      "CONFUSION", "PSYBEAM", "SLASH", "AURORA_BEAM", "ICE_PUNCH", "CUT", "SURF",
      "STRENGTH", "FLASH",
    },
  },
  MANKEY = {
    start = { "SCRATCH", "LEER" },
    learn = {
      { 15, "KARATE_CHOP" }, { 21, "FURY_SWIPES" }, { 27, "FOCUS_ENERGY" },
      { 33, "SEISMIC_TOSS" }, { 39, "THRASH" }, { 46, "SUBMISSION" },
    },
    tutors = {
      { 5, "LOW_KICK" }, { 12, "ROCK_THROW" }, { 22, "DOUBLE_KICK" }, { 30, "STOMP" },
      { 42, "MANTIS_BLOW" },
    },
    machines = {
      "MEGA_PUNCH", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE", "MIMIC", "DOUBLE_TEAM", "BIDE",
      "METRONOME", "SWIFT", "SKULL_BASH", "REST", "ROCK_SLIDE", "SUBSTITUTE",
      "ROCK_THROW", "BOULDER_BASH", "THRASH", "STRENGTH",
    },
  },
  PRIMEAPE = {
    start = { "SCRATCH", "LEER", "KARATE_CHOP", "FURY_SWIPES" },
    learn = {
      { 15, "KARATE_CHOP" }, { 21, "FURY_SWIPES" }, { 27, "FOCUS_ENERGY" },
      { 37, "SEISMIC_TOSS" }, { 46, "THRASH" }, { 51, "SUBMISSION" },
    },
    tutors = {
      { 5, "LOW_KICK" }, { 12, "ROCK_THROW" }, { 22, "DOUBLE_KICK" }, { 32, "STOMP" },
      { 44, "MANTIS_BLOW" },
    },
    machines = {
      "MEGA_PUNCH", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "HYPER_BEAM", "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE", "MIMIC",
      "DOUBLE_TEAM", "BIDE", "METRONOME", "SWIFT", "SKULL_BASH", "REST", "ROCK_SLIDE",
      "SUBSTITUTE", "ROCK_THROW", "BOULDER_BASH", "THRASH", "STRENGTH",
    },
  },
  GROWLITHE = {
    start = { "BITE", "ROAR", "EMBER" },
    learn = {
      { 18, "EMBER" }, { 23, "LEER" }, { 30, "TAKE_DOWN" }, { 39, "AGILITY" },
      { 50, "FLAMETHROWER" },
    },
    tutors = {
      { 36, "CINDER_RUSH" }, { 40, "BOILOVER" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "RAGE", "DIG",
      "MIMIC", "DOUBLE_TEAM", "BIDE", "FIRE_BLAST", "SWIFT", "SKULL_BASH", "REST",
      "SUBSTITUTE", "TREMOR", "EMBER", "FLAMETHROWER", "SLASH", "THRASH", "CINDER_RUSH",
      "CUT",
    },
  },
  ARCANINE = {
    start = { "ROAR", "EMBER", "LEER", "TAKE_DOWN" },
    learn = {},
    machines = {
      "SWORDS_DANCE", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "HYPER_BEAM",
      "RAGE", "EARTHQUAKE", "FISSURE", "DIG", "MIMIC", "DOUBLE_TEAM", "BIDE",
      "FIRE_BLAST", "SWIFT", "SKULL_BASH", "REST", "SUBSTITUTE", "TREMOR", "EMBER",
      "FLAMETHROWER", "HEADBUTT", "SLASH", "THRASH", "CINDER_RUSH", "CUT", "STRENGTH",
    },
  },
  POLIWAG = {
    start = { "BUBBLE" },
    learn = {
      { 16, "HYPNOSIS" }, { 19, "WATER_GUN" }, { 25, "DOUBLESLAP" },
      { 31, "BODY_SLAM" }, { 38, "AMNESIA" }, { 45, "HYDRO_PUMP" },
    },
    tutors = {
      { 24, "BUBBLEBEAM" },
    },
    machines = {
      "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "BUBBLEBEAM", "WATER_GUN",
      "ICE_BEAM", "BLIZZARD", "RAGE", "MIMIC", "DOUBLE_TEAM", "BIDE", "REST",
      "SUBSTITUTE", "HYDRO_PUMP", "AURORA_BEAM", "SURF",
    },
  },
  POLIWHIRL = {
    start = { "BUBBLE", "HYPNOSIS", "WATER_GUN" },
    learn = {
      { 16, "HYPNOSIS" }, { 19, "WATER_GUN" }, { 26, "DOUBLESLAP" },
      { 33, "BODY_SLAM" }, { 41, "AMNESIA" }, { 49, "HYDRO_PUMP" },
    },
    tutors = {
      { 24, "BUBBLEBEAM" },
    },
    machines = {
      "MEGA_PUNCH", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "BUBBLEBEAM", "WATER_GUN", "ICE_BEAM", "BLIZZARD", "SUBMISSION", "COUNTER",
      "SEISMIC_TOSS", "RAGE", "MIMIC", "DOUBLE_TEAM", "BIDE", "METRONOME", "REST",
      "SUBSTITUTE", "HYDRO_PUMP", "AURORA_BEAM", "ICE_PUNCH", "SURF", "STRENGTH",
    },
  },
  POLIWRATH = {
    start = { "HYPNOSIS", "WATER_GUN", "DOUBLESLAP", "BODY_SLAM" },
    learn = {
      { 16, "HYPNOSIS" }, { 19, "WATER_GUN" }, { 31, "LOW_KICK" },
      { 40, "KARATE_CHOP" }, { 48, "SUBMISSION" }, { 56, "TIDEBREAKER" },
    },
    tutors = {
      { 35, "DOUBLE_KICK" }, { 50, "TIDEBREAKER" },
    },
    machines = {
      "MEGA_PUNCH", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "BUBBLEBEAM", "WATER_GUN", "ICE_BEAM", "BLIZZARD", "HYPER_BEAM", "SUBMISSION",
      "COUNTER", "SEISMIC_TOSS", "RAGE", "EARTHQUAKE", "FISSURE", "MIMIC",
      "DOUBLE_TEAM", "BIDE", "METRONOME", "SKULL_BASH", "REST", "SUBSTITUTE", "TREMOR",
      "HYDRO_PUMP", "HEADBUTT", "AURORA_BEAM", "ICE_PUNCH", "TIDEBREAKER", "SURF",
      "STRENGTH",
    },
  },
  ABRA = {
    start = { "TELEPORT" },
    learn = {},
    tutors = {
      { 5, "KINESIS" },
    },
    machines = {
      "MEGA_PUNCH", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE", "PSYCHIC_M", "TELEPORT",
      "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "METRONOME", "SWIFT", "SOFTBOILED",
      "REST", "THUNDER_WAVE", "PSYWAVE", "SUBSTITUTE", "CONFUSION", "PSYBEAM", "FLASH",
    },
  },
  KADABRA = {
    start = { "TELEPORT", "CONFUSION", "DISABLE" },
    learn = {
      { 16, "CONFUSION" }, { 20, "DISABLE" }, { 27, "PSYBEAM" }, { 31, "RECOVER" },
      { 38, "PSYCHIC_M" }, { 42, "REFLECT" },
    },
    tutors = {
      { 5, "KINESIS" },
    },
    machines = {
      "MEGA_PUNCH", "SWORDS_DANCE", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE", "PSYCHIC_M",
      "TELEPORT", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "METRONOME", "SWIFT",
      "SOFTBOILED", "DREAM_EATER", "REST", "THUNDER_WAVE", "PSYWAVE", "SUBSTITUTE",
      "CONFUSION", "PSYBEAM", "SLASH", "CUT", "FLASH",
    },
  },
  ALAKAZAM = {
    start = { "TELEPORT", "CONFUSION", "DISABLE" },
    learn = {
      { 16, "CONFUSION" }, { 20, "DISABLE" }, { 27, "PSYBEAM" }, { 31, "RECOVER" },
      { 38, "PSYCHIC_M" }, { 42, "REFLECT" },
    },
    tutors = {
      { 5, "KINESIS" },
    },
    machines = {
      "MEGA_PUNCH", "SWORDS_DANCE", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "HYPER_BEAM", "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE",
      "PSYCHIC_M", "TELEPORT", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "METRONOME",
      "SWIFT", "SOFTBOILED", "DREAM_EATER", "REST", "THUNDER_WAVE", "PSYWAVE",
      "SUBSTITUTE", "CONFUSION", "PSYBEAM", "SLASH", "CUT", "FLASH",
    },
  },
  MACHOP = {
    start = { "KARATE_CHOP" },
    learn = {
      { 20, "LOW_KICK" }, { 25, "LEER" }, { 32, "FOCUS_ENERGY" },
      { 39, "SEISMIC_TOSS" }, { 46, "SUBMISSION" },
    },
    tutors = {
      { 12, "ROCK_THROW" }, { 22, "DOUBLE_KICK" }, { 30, "STOMP" },
      { 42, "MANTIS_BLOW" },
    },
    machines = {
      "MEGA_PUNCH", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE", "MIMIC", "DOUBLE_TEAM", "BIDE",
      "METRONOME", "SKULL_BASH", "REST", "ROCK_SLIDE", "SUBSTITUTE", "ROCK_THROW",
      "BOULDER_BASH", "THRASH", "STRENGTH",
    },
  },
  MACHOKE = {
    start = { "KARATE_CHOP", "LOW_KICK", "LEER" },
    learn = {
      { 20, "LOW_KICK" }, { 25, "LEER" }, { 31, "DOUBLE_KICK" }, { 36, "FOCUS_ENERGY" },
      { 44, "SEISMIC_TOSS" }, { 52, "SUBMISSION" },
    },
    tutors = {
      { 12, "ROCK_THROW" }, { 32, "STOMP" }, { 44, "MANTIS_BLOW" },
    },
    machines = {
      "MEGA_PUNCH", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE", "EARTHQUAKE", "FISSURE",
      "MIMIC", "DOUBLE_TEAM", "BIDE", "METRONOME", "SKULL_BASH", "REST", "ROCK_SLIDE",
      "SUBSTITUTE", "TREMOR", "ROCK_THROW", "BOULDER_BASH", "HEADBUTT", "THRASH",
      "STRENGTH",
    },
  },
  MACHAMP = {
    start = { "KARATE_CHOP", "LOW_KICK", "LEER" },
    learn = {
      { 20, "LOW_KICK" }, { 25, "LEER" }, { 31, "DOUBLE_KICK" }, { 36, "FOCUS_ENERGY" },
      { 44, "SEISMIC_TOSS" }, { 52, "SUBMISSION" },
    },
    tutors = {
      { 14, "ROCK_THROW" }, { 34, "STOMP" }, { 44, "MANTIS_BLOW" },
    },
    machines = {
      "MEGA_PUNCH", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "HYPER_BEAM", "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE", "EARTHQUAKE",
      "FISSURE", "MIMIC", "DOUBLE_TEAM", "BIDE", "METRONOME", "SKULL_BASH", "REST",
      "ROCK_SLIDE", "SUBSTITUTE", "TREMOR", "ROCK_THROW", "BOULDER_BASH", "HEADBUTT",
      "THRASH", "STRENGTH",
    },
  },
  BELLSPROUT = {
    start = { "VINE_WHIP", "GROWTH" },
    learn = {
      { 13, "WRAP" }, { 15, "POISONPOWDER" }, { 18, "SLEEP_POWDER" },
      { 21, "STUN_SPORE" }, { 26, "ACID" }, { 33, "RAZOR_LEAF" }, { 42, "SLAM" },
      { 47, "SOLARBEAM" },
    },
    tutors = {
      { 5, "ABSORB" }, { 25, "MEGA_DRAIN" }, { 30, "SLUDGE" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "TAKE_DOWN", "DOUBLE_EDGE", "RAGE", "MEGA_DRAIN",
      "SOLARBEAM", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "REST", "SUBSTITUTE",
      "ABSORB", "SLUDGE", "CUT",
    },
  },
  WEEPINBELL = {
    start = { "VINE_WHIP", "GROWTH", "WRAP" },
    learn = {
      { 13, "WRAP" }, { 15, "POISONPOWDER" }, { 18, "SLEEP_POWDER" },
      { 23, "STUN_SPORE" }, { 29, "ACID" }, { 38, "RAZOR_LEAF" }, { 49, "SLAM" },
      { 54, "SOLARBEAM" },
    },
    tutors = {
      { 5, "ABSORB" }, { 27, "MEGA_DRAIN" }, { 32, "SLUDGE" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "TAKE_DOWN", "DOUBLE_EDGE", "RAGE", "MEGA_DRAIN",
      "SOLARBEAM", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "REST", "SUBSTITUTE",
      "ABSORB", "SLUDGE", "CUT",
    },
  },
  VICTREEBEL = {
    start = { "SLEEP_POWDER", "STUN_SPORE", "ACID", "RAZOR_LEAF" },
    learn = {
      { 13, "WRAP" }, { 15, "POISONPOWDER" }, { 18, "SLEEP_POWDER" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "TAKE_DOWN", "DOUBLE_EDGE", "HYPER_BEAM", "RAGE",
      "MEGA_DRAIN", "SOLARBEAM", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "REST",
      "SUBSTITUTE", "ABSORB", "SLUDGE", "CUT",
    },
  },
  TENTACOOL = {
    start = { "ACID", "BUBBLE" },
    learn = {
      { 7, "SUPERSONIC" }, { 13, "WRAP" }, { 18, "POISON_STING" }, { 22, "WATER_GUN" },
      { 27, "CONSTRICT" }, { 33, "BARRIER" }, { 40, "SCREECH" }, { 48, "HYDRO_PUMP" },
    },
    tutors = {
      { 24, "BUBBLEBEAM" }, { 30, "SLUDGE" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "BUBBLEBEAM",
      "WATER_GUN", "ICE_BEAM", "BLIZZARD", "RAGE", "MEGA_DRAIN", "MIMIC",
      "DOUBLE_TEAM", "BIDE", "REST", "SUBSTITUTE", "HYDRO_PUMP", "ABSORB",
      "POISON_STING", "VENOM_LANCE", "SLUDGE", "AURORA_BEAM", "GRIME_SLAM", "CUT",
      "SURF",
    },
  },
  TENTACRUEL = {
    start = { "ACID", "SUPERSONIC", "WRAP", "BUBBLE" },
    learn = {
      { 7, "SUPERSONIC" }, { 13, "WRAP" }, { 18, "POISON_STING" }, { 22, "WATER_GUN" },
      { 27, "CONSTRICT" }, { 35, "BARRIER" }, { 43, "SCREECH" }, { 50, "HYDRO_PUMP" },
    },
    tutors = {
      { 24, "BUBBLEBEAM" }, { 30, "SLUDGE" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "BUBBLEBEAM",
      "WATER_GUN", "ICE_BEAM", "BLIZZARD", "HYPER_BEAM", "RAGE", "MEGA_DRAIN", "MIMIC",
      "DOUBLE_TEAM", "BIDE", "REST", "SUBSTITUTE", "HYDRO_PUMP", "ABSORB",
      "POISON_STING", "VENOM_LANCE", "SLUDGE", "AURORA_BEAM", "GRIME_SLAM", "CUT",
      "SURF",
    },
  },
  GEODUDE = {
    start = { "TACKLE" },
    learn = {
      { 11, "DEFENSE_CURL" }, { 16, "ROCK_THROW" }, { 21, "SELFDESTRUCT" },
      { 26, "HARDEN" }, { 31, "EARTHQUAKE" }, { 36, "EXPLOSION" }, { 42, "ROCK_SLIDE" },
    },
    tutors = {
      { 16, "TREMOR" }, { 29, "DIG" }, { 30, "BOULDER_BASH" },
    },
    machines = {
      "MEGA_PUNCH", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE", "EARTHQUAKE", "FISSURE", "DIG",
      "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "METRONOME", "SELFDESTRUCT",
      "SKULL_BASH", "REST", "EXPLOSION", "ROCK_SLIDE", "SUBSTITUTE", "TREMOR",
      "ROCK_THROW", "BOULDER_BASH", "HEADBUTT", "STRENGTH",
    },
  },
  GRAVELER = {
    start = { "TACKLE", "DEFENSE_CURL" },
    learn = {
      { 11, "DEFENSE_CURL" }, { 16, "ROCK_THROW" }, { 21, "SELFDESTRUCT" },
      { 29, "HARDEN" }, { 36, "EARTHQUAKE" }, { 43, "EXPLOSION" }, { 48, "ROCK_SLIDE" },
    },
    tutors = {
      { 16, "TREMOR" }, { 30, "STOMP" }, { 32, "BOULDER_BASH" }, { 34, "DIG" },
    },
    machines = {
      "MEGA_PUNCH", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE", "EARTHQUAKE", "FISSURE", "DIG",
      "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "METRONOME", "SELFDESTRUCT",
      "SKULL_BASH", "REST", "EXPLOSION", "ROCK_SLIDE", "SUBSTITUTE", "TREMOR",
      "ROCK_THROW", "BOULDER_BASH", "HEADBUTT", "STRENGTH",
    },
  },
  GOLEM = {
    start = { "TACKLE", "DEFENSE_CURL" },
    learn = {
      { 11, "DEFENSE_CURL" }, { 16, "ROCK_THROW" }, { 21, "SELFDESTRUCT" },
      { 29, "HARDEN" }, { 36, "EARTHQUAKE" }, { 43, "EXPLOSION" }, { 48, "ROCK_SLIDE" },
    },
    tutors = {
      { 18, "TREMOR" }, { 32, "STOMP" }, { 34, "BOULDER_BASH" }, { 34, "DIG" },
      { 40, "SLASH" },
    },
    machines = {
      "MEGA_PUNCH", "SWORDS_DANCE", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "HYPER_BEAM", "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE",
      "EARTHQUAKE", "FISSURE", "DIG", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE",
      "METRONOME", "SELFDESTRUCT", "SKULL_BASH", "REST", "EXPLOSION", "ROCK_SLIDE",
      "SUBSTITUTE", "TREMOR", "ROCK_THROW", "BOULDER_BASH", "HEADBUTT", "SLASH", "CUT",
      "STRENGTH",
    },
  },
  PONYTA = {
    start = { "EMBER" },
    learn = {
      { 20, "DOUBLE_KICK" }, { 25, "BOILOVER" }, { 30, "TAIL_WHIP" }, { 32, "STOMP" },
      { 35, "GROWL" }, { 39, "FIRE_SPIN" }, { 43, "TAKE_DOWN" }, { 48, "AGILITY" },
      { 54, "CINDER_RUSH" },
    },
    machines = {
      "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "RAGE", "MIMIC",
      "DOUBLE_TEAM", "BIDE", "FIRE_BLAST", "SWIFT", "SKULL_BASH", "REST", "SUBSTITUTE",
      "EMBER", "FLAMETHROWER", "THRASH", "CINDER_RUSH",
    },
  },
  RAPIDASH = {
    start = { "EMBER", "TAIL_WHIP", "STOMP", "GROWL" },
    learn = {
      { 20, "DOUBLE_KICK" }, { 25, "BOILOVER" }, { 30, "TAIL_WHIP" }, { 32, "STOMP" },
      { 35, "GROWL" }, { 39, "FIRE_SPIN" }, { 47, "TAKE_DOWN" }, { 55, "AGILITY" },
      { 60, "CINDER_RUSH" },
    },
    machines = {
      "SWORDS_DANCE", "MEGA_KICK", "TOXIC", "HORN_DRILL", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "HYPER_BEAM", "RAGE", "MIMIC", "DOUBLE_TEAM", "BIDE",
      "FIRE_BLAST", "SWIFT", "SKULL_BASH", "REST", "SUBSTITUTE", "EMBER",
      "FLAMETHROWER", "HEADBUTT", "THRASH", "CINDER_RUSH",
    },
  },
  SLOWPOKE = {
    start = { "CONFUSION", "BUBBLE" },
    learn = {
      { 18, "DISABLE" }, { 22, "HEADBUTT" }, { 27, "GROWL" }, { 33, "WATER_GUN" },
      { 40, "AMNESIA" }, { 48, "PSYCHIC_M" }, { 54, "HYDRO_PUMP" },
    },
    tutors = {
      { 24, "BUBBLEBEAM" }, { 29, "PSYBEAM" },
    },
    machines = {
      "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "BUBBLEBEAM", "WATER_GUN",
      "ICE_BEAM", "BLIZZARD", "RAGE", "PSYCHIC_M", "TELEPORT", "MIMIC", "DOUBLE_TEAM",
      "REFLECT", "BIDE", "SWIFT", "REST", "THUNDER_WAVE", "PSYWAVE", "SUBSTITUTE",
      "HYDRO_PUMP", "CONFUSION", "PSYBEAM", "AURORA_BEAM", "SURF", "STRENGTH", "FLASH",
    },
  },
  SLOWBRO = {
    start = { "CONFUSION", "DISABLE", "HEADBUTT", "BUBBLE" },
    learn = {
      { 18, "DISABLE" }, { 22, "HEADBUTT" }, { 27, "GROWL" }, { 33, "WATER_GUN" },
      { 37, "WITHDRAW" }, { 44, "AMNESIA" }, { 55, "PSYCHIC_M" }, { 60, "HYDRO_PUMP" },
    },
    tutors = {
      { 24, "BUBBLEBEAM" }, { 29, "PSYBEAM" }, { 50, "TIDEBREAKER" },
    },
    machines = {
      "MEGA_PUNCH", "SWORDS_DANCE", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "BUBBLEBEAM", "WATER_GUN", "ICE_BEAM", "BLIZZARD", "HYPER_BEAM",
      "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE", "EARTHQUAKE", "FISSURE",
      "PSYCHIC_M", "TELEPORT", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "METRONOME",
      "SWIFT", "SKULL_BASH", "REST", "THUNDER_WAVE", "PSYWAVE", "SUBSTITUTE", "TREMOR",
      "HYDRO_PUMP", "CONFUSION", "PSYBEAM", "HEADBUTT", "SLASH", "AURORA_BEAM",
      "ICE_PUNCH", "TIDEBREAKER", "CUT", "SURF", "STRENGTH", "FLASH",
    },
  },
  MAGNEMITE = {
    start = { "TACKLE", "THUNDERSHOCK" },
    learn = {
      { 21, "SONICBOOM" }, { 25, "THUNDERSHOCK" }, { 29, "SUPERSONIC" },
      { 35, "THUNDER_WAVE" }, { 41, "SWIFT" }, { 47, "SCREECH" }, { 54, "THUNDER" },
    },
    tutors = {
      { 28, "STATIC_BURST" }, { 44, "THUNDERBOLT" },
    },
    machines = {
      "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "RAGE", "THUNDERBOLT",
      "THUNDER", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "SWIFT", "SKULL_BASH",
      "REST", "THUNDER_WAVE", "SUBSTITUTE", "THUNDERSHOCK", "STATIC_BURST", "HEADBUTT",
      "FLASH",
    },
  },
  MAGNETON = {
    start = { "TACKLE", "SONICBOOM", "THUNDERSHOCK" },
    learn = {
      { 21, "SONICBOOM" }, { 25, "THUNDERSHOCK" }, { 29, "SUPERSONIC" },
      { 34, "STATIC_BURST" }, { 38, "THUNDER_WAVE" }, { 46, "SWIFT" },
      { 54, "SCREECH" }, { 59, "THUNDER" },
    },
    tutors = {
      { 28, "STATIC_BURST" }, { 46, "THUNDERBOLT" },
    },
    machines = {
      "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "HYPER_BEAM", "RAGE",
      "THUNDERBOLT", "THUNDER", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "SWIFT",
      "SKULL_BASH", "REST", "THUNDER_WAVE", "TRI_ATTACK", "SUBSTITUTE", "THUNDERSHOCK",
      "STATIC_BURST", "HEADBUTT", "FLASH",
    },
  },
  FARFETCHD = {
    start = { "PECK", "SAND_ATTACK" },
    learn = {
      { 7, "LEER" }, { 15, "FURY_ATTACK" }, { 23, "SWORDS_DANCE" },
      { 27, "WING_ATTACK" }, { 31, "AGILITY" }, { 34, "LEEK_SLASH" }, { 39, "SLASH" },
      { 46, "DRILL_PECK" }, { 51, "DOUBLE_EDGE" }, { 56, "SKY_ATTACK" },
    },
    tutors = {
      { 20, "JETSTREAM" }, { 22, "WING_ATTACK" }, { 26, "SCYTHE_RUSH" },
      { 30, "RAZOR_WIND" }, { 34, "DRILL_PECK" },
    },
    machines = {
      "RAZOR_WIND", "SWORDS_DANCE", "WHIRLWIND", "TOXIC", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "HYPER_BEAM", "RAGE", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE",
      "SWIFT", "SKULL_BASH", "SKY_ATTACK", "REST", "SUBSTITUTE", "SLASH", "THRASH",
      "WING_ATTACK", "JETSTREAM", "DRILL_PECK", "SCYTHE_RUSH", "CUT", "FLY",
    },
  },
  DODUO = {
    start = { "PECK" },
    learn = {
      { 20, "GROWL" }, { 24, "FURY_ATTACK" }, { 30, "DRILL_PECK" }, { 36, "RAGE" },
      { 40, "TRI_ATTACK" }, { 44, "AGILITY" }, { 50, "DOUBLE_EDGE" },
      { 56, "SKY_ATTACK" },
    },
    tutors = {
      { 5, "TACKLE" }, { 22, "DOUBLE_KICK" }, { 40, "BODY_SLAM" },
    },
    machines = {
      "WHIRLWIND", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "RAGE", "MIMIC", "DOUBLE_TEAM", "BIDE", "SWIFT", "SKULL_BASH", "SKY_ATTACK",
      "REST", "TRI_ATTACK", "SUBSTITUTE", "THRASH", "DRILL_PECK", "FLY",
    },
  },
  DODRIO = {
    start = { "PECK", "GROWL", "FURY_ATTACK" },
    learn = {
      { 20, "GROWL" }, { 24, "FURY_ATTACK" }, { 30, "DRILL_PECK" }, { 35, "SLAM" },
      { 39, "RAGE" }, { 45, "TRI_ATTACK" }, { 51, "AGILITY" },
      { 56, "DOUBLE_EDGE" }, { 62, "SKY_ATTACK" },
    },
    tutors = {
      { 5, "TACKLE" }, { 22, "DOUBLE_KICK" }, { 42, "BODY_SLAM" },
    },
    machines = {
      "WHIRLWIND", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "HYPER_BEAM", "RAGE", "MIMIC", "DOUBLE_TEAM", "BIDE", "SWIFT", "SKULL_BASH",
      "SKY_ATTACK", "REST", "TRI_ATTACK", "SUBSTITUTE", "THRASH", "DRILL_PECK", "FLY",
    },
  },
  SEEL = {
    start = { "HEADBUTT", "BUBBLE" },
    learn = {
      { 10, "WATER_GUN" }, { 24, "BUBBLEBEAM" }, { 30, "GROWL" }, { 35, "AURORA_BEAM" },
      { 40, "REST" }, { 45, "TAKE_DOWN" }, { 50, "ICE_BEAM" }, { 55, "HYDRO_PUMP" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "HORN_DRILL", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "BUBBLEBEAM", "WATER_GUN", "ICE_BEAM", "BLIZZARD", "RAGE", "MIMIC",
      "DOUBLE_TEAM", "BIDE", "SKULL_BASH", "REST", "SUBSTITUTE", "HYDRO_PUMP",
      "HEADBUTT", "AURORA_BEAM", "SURF", "STRENGTH",
    },
  },
  DEWGONG = {
    start = { "HEADBUTT", "GROWL", "AURORA_BEAM", "BUBBLE" },
    learn = {
      { 10, "WATER_GUN" }, { 24, "BUBBLEBEAM" }, { 30, "GROWL" }, { 35, "AURORA_BEAM" },
      { 44, "REST" }, { 50, "TAKE_DOWN" }, { 56, "ICE_BEAM" }, { 61, "HYDRO_PUMP" },
    },
    tutors = {
      { 58, "BLIZZARD" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "HORN_DRILL", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "BUBBLEBEAM", "WATER_GUN", "ICE_BEAM", "BLIZZARD", "HYPER_BEAM", "RAGE", "MIMIC",
      "DOUBLE_TEAM", "BIDE", "SWIFT", "SKULL_BASH", "REST", "SUBSTITUTE", "HYDRO_PUMP",
      "HEADBUTT", "AURORA_BEAM", "TIDEBREAKER", "SURF", "STRENGTH",
    },
  },
  GRIMER = {
    start = { "POUND", "DISABLE" },
    learn = {
      { 10, "SMOG" }, { 20, "DOUBLESLAP" }, { 30, "POISON_GAS" }, { 33, "MINIMIZE" },
      { 37, "SLUDGE" }, { 42, "HARDEN" }, { 48, "SCREECH" }, { 55, "ACID_ARMOR" },
    },
    tutors = {
      { 38, "MEGA_PUNCH" }, { 39, "GRIME_SLAM" },
    },
    machines = {
      "MEGA_PUNCH", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE", "MIMIC", "DOUBLE_TEAM", "BIDE",
      "METRONOME", "SELFDESTRUCT", "REST", "EXPLOSION", "SUBSTITUTE", "SLUDGE",
      "GRIME_SLAM",
    },
  },
  MUK = {
    start = { "POUND", "DISABLE", "POISON_GAS" },
    learn = {
      { 10, "SMOG" }, { 20, "DOUBLESLAP" }, { 30, "POISON_GAS" }, { 33, "MINIMIZE" },
      { 37, "SLUDGE" }, { 45, "HARDEN" }, { 53, "SCREECH" }, { 60, "ACID_ARMOR" },
    },
    tutors = {
      { 38, "MEGA_PUNCH" }, { 41, "GRIME_SLAM" },
    },
    machines = {
      "MEGA_PUNCH", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "HYPER_BEAM", "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE", "EARTHQUAKE",
      "FISSURE", "MIMIC", "DOUBLE_TEAM", "BIDE", "METRONOME", "SELFDESTRUCT",
      "SKULL_BASH", "REST", "EXPLOSION", "SUBSTITUTE", "TREMOR", "SLUDGE", "HEADBUTT",
      "GRIME_SLAM", "STRENGTH",
    },
  },
  SHELLDER = {
    start = { "TACKLE", "WITHDRAW" },
    learn = {
      { 18, "SUPERSONIC" }, { 23, "CLAMP" }, { 30, "AURORA_BEAM" }, { 39, "LEER" },
      { 50, "ICE_BEAM" },
    },
    tutors = {
      { 30, "HEADBUTT" },
    },
    machines = {
      "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "BUBBLEBEAM", "WATER_GUN",
      "ICE_BEAM", "BLIZZARD", "RAGE", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE",
      "SELFDESTRUCT", "SKULL_BASH", "REST", "EXPLOSION", "SUBSTITUTE", "HYDRO_PUMP",
      "LICK", "HEADBUTT", "THRASH", "AURORA_BEAM", "SURF",
    },
  },
  CLOYSTER = {
    start = { "WITHDRAW", "SUPERSONIC", "CLAMP", "AURORA_BEAM" },
    learn = {
      { 50, "SPIKE_CANNON" },
    },
    machines = {
      "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "BUBBLEBEAM", "WATER_GUN",
      "ICE_BEAM", "BLIZZARD", "HYPER_BEAM", "RAGE", "MIMIC", "DOUBLE_TEAM", "REFLECT",
      "BIDE", "SELFDESTRUCT", "SKULL_BASH", "REST", "EXPLOSION", "SUBSTITUTE",
      "HYDRO_PUMP", "HEADBUTT", "THRASH", "AURORA_BEAM", "SURF",
    },
  },
  GASTLY = {
    start = { "LICK", "CONFUSE_RAY", "NIGHT_SHADE" },
    learn = {
      { 8, "SMOG" }, { 17, "ACID" }, { 27, "HYPNOSIS" }, { 35, "DREAM_EATER" },
      { 42, "HAUNT" },
    },
    tutors = {
      { 30, "SLUDGE" },
    },
    machines = {
      "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "RAGE", "MEGA_DRAIN",
      "PSYCHIC_M", "TELEPORT", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE",
      "SELFDESTRUCT", "SWIFT", "DREAM_EATER", "REST", "THUNDER_WAVE", "PSYWAVE",
      "EXPLOSION", "SUBSTITUTE", "LICK", "HAUNT", "ABSORB", "SLUDGE", "CONFUSION",
      "PSYBEAM", "GRIME_SLAM", "FLASH",
    },
  },
  HAUNTER = {
    start = { "LICK", "CONFUSE_RAY", "NIGHT_SHADE" },
    learn = {
      { 8, "SMOG" }, { 17, "ACID" }, { 29, "HYPNOSIS" }, { 38, "DREAM_EATER" },
      { 43, "HAUNT" },
    },
    tutors = {
      { 28, "DREAD_GAZE" }, { 32, "SLUDGE" },
    },
    machines = {
      "MEGA_PUNCH", "SWORDS_DANCE", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE", "MEGA_DRAIN",
      "PSYCHIC_M", "TELEPORT", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "METRONOME",
      "SELFDESTRUCT", "SWIFT", "SKULL_BASH", "DREAM_EATER", "REST", "THUNDER_WAVE",
      "PSYWAVE", "EXPLOSION", "SUBSTITUTE", "LICK", "DREAD_GAZE", "HAUNT", "ABSORB",
      "SLUDGE", "CONFUSION", "PSYBEAM", "SLASH", "THRASH", "GRIME_SLAM", "CUT", "FLASH",
    },
  },
  GENGAR = {
    start = { "LICK", "CONFUSE_RAY", "NIGHT_SHADE" },
    learn = {
      { 8, "SMOG" }, { 17, "ACID" }, { 29, "HYPNOSIS" }, { 38, "DREAM_EATER" },
      { 43, "HAUNT" },
    },
    tutors = {
      { 30, "DREAD_GAZE" }, { 34, "SLUDGE" },
    },
    machines = {
      "MEGA_PUNCH", "SWORDS_DANCE", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "HYPER_BEAM", "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE",
      "MEGA_DRAIN", "PSYCHIC_M", "TELEPORT", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE",
      "METRONOME", "SELFDESTRUCT", "SWIFT", "SKULL_BASH", "DREAM_EATER", "REST",
      "THUNDER_WAVE", "PSYWAVE", "EXPLOSION", "SUBSTITUTE", "LICK", "DREAD_GAZE",
      "HAUNT", "ABSORB", "SLUDGE", "CONFUSION", "PSYBEAM", "SLASH", "THRASH",
      "GRIME_SLAM", "CUT", "STRENGTH", "FLASH",
    },
  },
  ONIX = {
    start = { "TACKLE", "SCREECH" },
    learn = {
      { 15, "BIND" }, { 19, "ROCK_THROW" }, { 25, "RAGE" }, { 29, "STONE_COIL" },
      { 33, "SLAM" }, { 38, "DIG" }, { 43, "HARDEN" }, { 50, "EARTHQUAKE" },
    },
    tutors = {
      { 16, "TREMOR" }, { 30, "BOULDER_BASH" }, { 42, "ROCK_SLIDE" },
    },
    machines = {
      "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "HYPER_BEAM", "RAGE",
      "EARTHQUAKE", "FISSURE", "DIG", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE",
      "SELFDESTRUCT", "SKULL_BASH", "REST", "EXPLOSION", "ROCK_SLIDE", "SUBSTITUTE",
      "TREMOR", "ROCK_THROW", "BOULDER_BASH", "HEADBUTT", "THRASH", "STRENGTH",
    },
  },
  DROWZEE = {
    start = { "POUND", "HYPNOSIS" },
    learn = {
      { 12, "DISABLE" }, { 17, "CONFUSION" }, { 24, "HEADBUTT" }, { 29, "POISON_GAS" },
      { 32, "PSYCHIC_M" }, { 37, "MEDITATE" },
    },
    tutors = {
      { 28, "PSYBEAM" },
    },
    machines = {
      "MEGA_PUNCH", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE", "PSYCHIC_M", "TELEPORT",
      "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "METRONOME", "SWIFT", "DREAM_EATER",
      "REST", "THUNDER_WAVE", "PSYWAVE", "SUBSTITUTE", "CONFUSION", "PSYBEAM", "FLASH",
    },
  },
  HYPNO = {
    start = { "POUND", "HYPNOSIS", "DISABLE", "CONFUSION" },
    learn = {
      { 12, "DISABLE" }, { 17, "CONFUSION" }, { 24, "HEADBUTT" }, { 33, "POISON_GAS" },
      { 37, "PSYCHIC_M" }, { 43, "MEDITATE" },
    },
    tutors = {
      { 30, "PSYBEAM" },
    },
    machines = {
      "MEGA_PUNCH", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "HYPER_BEAM", "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE", "PSYCHIC_M",
      "TELEPORT", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "METRONOME", "SWIFT",
      "DREAM_EATER", "REST", "THUNDER_WAVE", "PSYWAVE", "SUBSTITUTE", "CONFUSION",
      "PSYBEAM", "FLASH",
    },
  },
  KRABBY = {
    start = { "BUBBLE", "LEER" },
    learn = {
      { 10, "WATER_GUN" }, { 20, "VICEGRIP" }, { 25, "GUILLOTINE" }, { 30, "STOMP" },
      { 35, "CRABHAMMER" }, { 40, "HARDEN" },
    },
    tutors = {
      { 30, "PINCER_SNAP" }, { 36, "SLASH" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "BUBBLEBEAM",
      "WATER_GUN", "ICE_BEAM", "BLIZZARD", "RAGE", "DIG", "MIMIC", "DOUBLE_TEAM",
      "REFLECT", "BIDE", "SKULL_BASH", "REST", "SUBSTITUTE", "TREMOR", "HYDRO_PUMP",
      "HEADBUTT", "SLASH", "THRASH", "AURORA_BEAM", "CUT", "SURF", "STRENGTH",
    },
  },
  KINGLER = {
    start = { "BUBBLE", "LEER", "VICEGRIP" },
    learn = {
      { 10, "WATER_GUN" }, { 20, "VICEGRIP" }, { 25, "GUILLOTINE" }, { 34, "STOMP" },
      { 42, "CRABHAMMER" }, { 49, "HARDEN" }, { 54, "TIDEBREAKER" },
    },
    tutors = {
      { 32, "PINCER_SNAP" }, { 38, "SLASH" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "BUBBLEBEAM",
      "WATER_GUN", "ICE_BEAM", "BLIZZARD", "HYPER_BEAM", "RAGE", "EARTHQUAKE",
      "FISSURE", "DIG", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "SKULL_BASH",
      "REST", "SUBSTITUTE", "TREMOR", "HYDRO_PUMP", "HEADBUTT", "SLASH", "THRASH",
      "AURORA_BEAM", "TIDEBREAKER", "CUT", "SURF", "STRENGTH",
    },
  },
  VOLTORB = {
    start = { "TACKLE", "SCREECH", "THUNDERSHOCK" },
    learn = {
      { 17, "SONICBOOM" }, { 22, "SELFDESTRUCT" }, { 29, "LIGHT_SCREEN" },
      { 36, "SWIFT" }, { 43, "EXPLOSION" }, { 48, "THUNDERBOLT" },
    },
    tutors = {
      { 28, "STATIC_BURST" }, { 54, "THUNDER" },
    },
    machines = {
      "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "RAGE", "THUNDERBOLT",
      "THUNDER", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "SELFDESTRUCT", "SWIFT",
      "SKULL_BASH", "REST", "THUNDER_WAVE", "EXPLOSION", "SUBSTITUTE", "THUNDERSHOCK",
      "STATIC_BURST", "HEADBUTT", "THRASH", "FLASH",
    },
  },
  ELECTRODE = {
    start = { "TACKLE", "SCREECH", "SONICBOOM", "THUNDERSHOCK" },
    learn = {
      { 17, "SONICBOOM" }, { 22, "SELFDESTRUCT" }, { 29, "LIGHT_SCREEN" },
      { 35, "STATIC_BURST" }, { 40, "SWIFT" }, { 50, "EXPLOSION" },
      { 55, "THUNDERBOLT" },
    },
    tutors = {
      { 56, "THUNDER" },
    },
    machines = {
      "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "HYPER_BEAM", "RAGE",
      "THUNDERBOLT", "THUNDER", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE",
      "SELFDESTRUCT", "SWIFT", "SKULL_BASH", "REST", "THUNDER_WAVE", "EXPLOSION",
      "SUBSTITUTE", "THUNDERSHOCK", "STATIC_BURST", "HEADBUTT", "THRASH", "FLASH",
    },
  },
  EXEGGCUTE = {
    start = { "BARRAGE", "HYPNOSIS" },
    learn = {
      { 6, "ABSORB" }, { 12, "CONFUSION" }, { 25, "REFLECT" }, { 28, "LEECH_SEED" },
      { 32, "STUN_SPORE" }, { 37, "POISONPOWDER" }, { 42, "SOLARBEAM" },
      { 48, "SLEEP_POWDER" },
    },
    tutors = {
      { 24, "MEGA_DRAIN" }, { 30, "PSYBEAM" }, { 44, "PSYCHIC_M" },
    },
    machines = {
      "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "RAGE", "MEGA_DRAIN",
      "SOLARBEAM", "PSYCHIC_M", "TELEPORT", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE",
      "EGG_BOMB", "SWIFT", "SKULL_BASH", "DREAM_EATER", "REST", "THUNDER_WAVE",
      "PSYWAVE", "SUBSTITUTE", "ABSORB", "CONFUSION", "PSYBEAM", "FLASH",
    },
  },
  EXEGGUTOR = {
    start = { "BARRAGE", "HYPNOSIS" },
    learn = {
      { 28, "STOMP" },
    },
    machines = {
      "SWORDS_DANCE", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "HYPER_BEAM", "RAGE", "MEGA_DRAIN", "SOLARBEAM", "EARTHQUAKE", "FISSURE",
      "PSYCHIC_M", "TELEPORT", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "EGG_BOMB",
      "SWIFT", "SKULL_BASH", "DREAM_EATER", "REST", "THUNDER_WAVE", "PSYWAVE",
      "TRI_ATTACK", "SUBSTITUTE", "TREMOR", "ABSORB", "CONFUSION", "PSYBEAM",
      "HEADBUTT", "STRENGTH", "FLASH",
    },
  },
  CUBONE = {
    start = { "BONE_CLUB", "GROWL" },
    learn = {
      { 25, "LEER" }, { 31, "FOCUS_ENERGY" }, { 38, "THRASH" }, { 43, "BONEMERANG" },
      { 46, "RAGE" }, { 51, "EARTHQUAKE" },
    },
    tutors = {
      { 16, "TREMOR" }, { 30, "HEADBUTT" }, { 36, "DIG" },
    },
    machines = {
      "MEGA_PUNCH", "SWORDS_DANCE", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE", "EARTHQUAKE",
      "FISSURE", "DIG", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "METRONOME",
      "SKULL_BASH", "REST", "SUBSTITUTE", "TREMOR", "HEADBUTT", "SLASH", "THRASH",
      "CUT", "STRENGTH",
    },
  },
  MAROWAK = {
    start = { "BONE_CLUB", "GROWL", "LEER", "FOCUS_ENERGY" },
    learn = {
      { 25, "LEER" }, { 33, "FOCUS_ENERGY" }, { 41, "THRASH" }, { 48, "BONEMERANG" },
      { 55, "RAGE" }, { 60, "EARTHQUAKE" },
    },
    tutors = {
      { 16, "TREMOR" }, { 32, "HEADBUTT" }, { 38, "DIG" },
    },
    machines = {
      "MEGA_PUNCH", "SWORDS_DANCE", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "HYPER_BEAM", "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE",
      "EARTHQUAKE", "FISSURE", "DIG", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE",
      "METRONOME", "SKULL_BASH", "REST", "SUBSTITUTE", "TREMOR", "HEADBUTT", "SLASH",
      "THRASH", "CUT", "STRENGTH",
    },
  },
  HITMONLEE = {
    start = { "DOUBLE_KICK", "MEDITATE" },
    learn = {
      { 22, "KARATE_CHOP" }, { 28, "STOMP" }, { 33, "ROLLING_KICK" },
      { 38, "JUMP_KICK" }, { 43, "FOCUS_ENERGY" }, { 48, "HI_JUMP_KICK" },
      { 53, "MEGA_KICK" },
    },
    tutors = {
      { 5, "LOW_KICK" }, { 42, "MANTIS_BLOW" }, { 46, "SUBMISSION" },
      { 53, "HAMMER_KICK" },
    },
    machines = {
      "MEGA_PUNCH", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "HYPER_BEAM", "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE", "MIMIC",
      "DOUBLE_TEAM", "BIDE", "METRONOME", "SWIFT", "SKULL_BASH", "REST", "SUBSTITUTE",
      "THRASH", "STRENGTH",
    },
  },
  HITMONCHAN = {
    start = { "COMET_PUNCH", "AGILITY", "LOW_KICK" },
    learn = {
      { 22, "KARATE_CHOP" }, { 33, "FIRE_PUNCH" }, { 38, "ICE_PUNCH" },
      { 43, "THUNDERPUNCH" }, { 48, "MEGA_PUNCH" }, { 53, "COUNTER" },
      { 58, "SUBMISSION" },
    },
    tutors = {
      { 42, "MANTIS_BLOW" }, { 46, "SUBMISSION" },
    },
    machines = {
      "MEGA_PUNCH", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "HYPER_BEAM", "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE", "MIMIC",
      "DOUBLE_TEAM", "BIDE", "METRONOME", "SWIFT", "SKULL_BASH", "REST", "SUBSTITUTE",
      "THRASH", "FIRE_PUNCH", "ICE_PUNCH", "THUNDERPUNCH", "STRENGTH",
    },
  },
  LICKITUNG = {
    start = { "WRAP", "SUPERSONIC" },
    learn = {
      { 7, "STOMP" }, { 15, "DISABLE" }, { 23, "DEFENSE_CURL" }, { 31, "SLAM" },
      { 35, "TONGUE_LASH" }, { 39, "SCREECH" }, { 48, "DOUBLE_EDGE" },
    },
    tutors = {
      { 5, "TACKLE" }, { 24, "SWIFT" }, { 26, "DOUBLE_KICK" }, { 30, "HEADBUTT" },
      { 40, "BODY_SLAM" },
    },
    machines = {
      "MEGA_PUNCH", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "HYPER_BEAM", "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE", "EARTHQUAKE",
      "FISSURE", "MIMIC", "DOUBLE_TEAM", "BIDE", "METRONOME", "SKULL_BASH", "REST",
      "SUBSTITUTE", "TREMOR", "LICK", "HEADBUTT", "CUT", "SURF", "STRENGTH",
    },
  },
  KOFFING = {
    start = { "TACKLE", "SMOG" },
    learn = {
      { 16, "ACID" }, { 32, "SLUDGE" }, { 37, "SMOKESCREEN" }, { 40, "SELFDESTRUCT" },
      { 45, "HAZE" }, { 48, "EXPLOSION" },
    },
    machines = {
      "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "RAGE", "MIMIC", "DOUBLE_TEAM",
      "BIDE", "SELFDESTRUCT", "SKULL_BASH", "REST", "EXPLOSION", "SUBSTITUTE",
      "SLUDGE",
    },
  },
  WEEZING = {
    start = { "TACKLE", "SMOG", "SLUDGE" },
    learn = {
      { 16, "ACID" }, { 32, "SLUDGE" }, { 36, "TWIN_FUMES" }, { 39, "SMOKESCREEN" },
      { 43, "SELFDESTRUCT" }, { 49, "HAZE" }, { 53, "EXPLOSION" },
    },
    machines = {
      "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "HYPER_BEAM", "RAGE", "MIMIC",
      "DOUBLE_TEAM", "BIDE", "SELFDESTRUCT", "SKULL_BASH", "REST", "EXPLOSION",
      "SUBSTITUTE", "SLUDGE",
    },
  },
  RHYHORN = {
    start = { "HORN_ATTACK", "ROCK_THROW" },
    learn = {
      { 16, "TREMOR" }, { 24, "BOULDER_BASH" }, { 30, "STOMP" },
      { 35, "TAIL_WHIP" }, { 40, "FURY_ATTACK" }, { 45, "HORN_DRILL" },
      { 50, "TAKE_DOWN" }, { 55, "EARTHQUAKE" },
    },
    tutors = {
      { 34, "DIG" }, { 42, "ROCK_SLIDE" }, { 52, "EARTHQUAKE" },
    },
    machines = {
      "SWORDS_DANCE", "MEGA_KICK", "TOXIC", "HORN_DRILL", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "RAGE", "EARTHQUAKE", "FISSURE", "DIG", "MIMIC", "DOUBLE_TEAM",
      "REFLECT", "BIDE", "SKULL_BASH", "REST", "ROCK_SLIDE", "SUBSTITUTE", "TREMOR",
      "ROCK_THROW", "BOULDER_BASH", "HEADBUTT", "THRASH", "STRENGTH",
    },
  },
  RHYDON = {
    start = { "HORN_ATTACK", "STOMP", "TAIL_WHIP", "FURY_ATTACK" },
    learn = {
      { 16, "TREMOR" }, { 24, "BOULDER_BASH" }, { 30, "STOMP" },
      { 35, "TAIL_WHIP" }, { 40, "FURY_ATTACK" }, { 44, "TAKE_DOWN" },
      { 48, "HORN_DRILL" }, { 55, "EARTHQUAKE" },
    },
    tutors = {
      { 34, "DIG" }, { 42, "ROCK_SLIDE" },
    },
    machines = {
      "MEGA_PUNCH", "SWORDS_DANCE", "MEGA_KICK", "TOXIC", "HORN_DRILL", "BODY_SLAM",
      "TAKE_DOWN", "DOUBLE_EDGE", "HYPER_BEAM", "SUBMISSION", "COUNTER",
      "SEISMIC_TOSS", "RAGE", "EARTHQUAKE", "FISSURE", "DIG", "MIMIC", "DOUBLE_TEAM",
      "REFLECT", "BIDE", "METRONOME", "SKULL_BASH", "REST", "ROCK_SLIDE", "SUBSTITUTE",
      "TREMOR", "ROCK_THROW", "BOULDER_BASH", "HEADBUTT", "SLASH", "THRASH", "CUT",
      "SURF", "STRENGTH",
    },
  },
  CHANSEY = {
    start = { "POUND", "DOUBLESLAP" },
    learn = {
      { 17, "SWIFT" }, { 24, "SING" }, { 30, "GROWL" }, { 34, "SOOTHING_SONG" },
      { 38, "MINIMIZE" }, { 44, "DEFENSE_CURL" }, { 48, "LIGHT_SCREEN" }, { 54, "EGG_BOMB" },
    },
    tutors = {
      { 54, "DOUBLE_EDGE" },
    },
    machines = {
      "MEGA_PUNCH", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "HYPER_BEAM", "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE", "MIMIC",
      "DOUBLE_TEAM", "BIDE", "METRONOME", "EGG_BOMB", "SWIFT", "SKULL_BASH",
      "SOFTBOILED", "REST", "SUBSTITUTE", "STRENGTH", "FLASH",
    },
  },
  TANGELA = {
    start = { "CONSTRICT", "BIND", "ABSORB" },
    learn = {
      { 20, "MEGA_DRAIN" }, { 25, "VINE_SNARE" }, { 29, "ABSORB" },
      { 32, "POISONPOWDER" }, { 36, "STUN_SPORE" }, { 39, "SLEEP_POWDER" },
      { 45, "SLAM" }, { 49, "GROWTH" }, { 54, "SOLARBEAM" },
    },
    machines = {
      "TOXIC", "TAKE_DOWN", "DOUBLE_EDGE", "HYPER_BEAM", "RAGE", "MEGA_DRAIN",
      "SOLARBEAM", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "REST", "SUBSTITUTE",
      "ABSORB", "CUT",
    },
  },
  KANGASKHAN = {
    start = { "COMET_PUNCH", "RAGE" },
    learn = {
      { 26, "BITE" }, { 31, "TAIL_WHIP" }, { 36, "MEGA_PUNCH" }, { 41, "COUNTER" },
      { 46, "DIZZY_PUNCH" }, { 56, "DOUBLE_EDGE" },
    },
    tutors = {
      { 5, "TACKLE" }, { 24, "DOUBLE_KICK" }, { 30, "HEADBUTT" }, { 40, "BODY_SLAM" },
    },
    machines = {
      "MEGA_PUNCH", "SWORDS_DANCE", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "HYPER_BEAM", "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE",
      "EARTHQUAKE", "FISSURE", "MIMIC", "DOUBLE_TEAM", "BIDE", "METRONOME", "SWIFT",
      "SKULL_BASH", "REST", "ROCK_SLIDE", "SUBSTITUTE", "TREMOR", "ROCK_THROW",
      "BOULDER_BASH", "HEADBUTT", "SLASH", "THRASH", "CUT", "SURF", "STRENGTH",
    },
  },
  HORSEA = {
    start = { "BUBBLE" },
    learn = {
      { 19, "SMOKESCREEN" }, { 24, "LEER" }, { 30, "WATER_GUN" }, { 37, "AGILITY" },
      { 45, "HYDRO_PUMP" },
    },
    tutors = {
      { 26, "DRAGON_RAGE" }, { 28, "BUBBLEBEAM" }, { 40, "ICE_BEAM" },
      { 46, "CYCLONE" }, { 48, "WYRM_BREATH" },
    },
    machines = {
      "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "BUBBLEBEAM", "WATER_GUN",
      "ICE_BEAM", "BLIZZARD", "RAGE", "DRAGON_RAGE", "MIMIC", "DOUBLE_TEAM", "BIDE",
      "SWIFT", "REST", "SUBSTITUTE", "HYDRO_PUMP", "WYRM_BREATH", "AURORA_BEAM",
      "SURF",
    },
  },
  SEADRA = {
    start = { "BUBBLE", "SMOKESCREEN" },
    learn = {
      { 19, "SMOKESCREEN" }, { 24, "LEER" }, { 30, "WATER_GUN" }, { 41, "AGILITY" },
      { 52, "HYDRO_PUMP" },
    },
    tutors = {
      { 26, "DRAGON_RAGE" }, { 28, "BUBBLEBEAM" }, { 42, "ICE_BEAM" },
      { 48, "CYCLONE" }, { 50, "WYRM_BREATH" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "BUBBLEBEAM",
      "WATER_GUN", "ICE_BEAM", "BLIZZARD", "HYPER_BEAM", "RAGE", "DRAGON_RAGE",
      "MIMIC", "DOUBLE_TEAM", "BIDE", "SWIFT", "SKULL_BASH", "REST", "SUBSTITUTE",
      "HYDRO_PUMP", "POISON_STING", "VENOM_LANCE", "SLUDGE", "WYRM_WRATH",
      "WYRM_BREATH", "THRASH", "AURORA_BEAM", "WATERFALL", "SURF",
    },
  },
  GOLDEEN = {
    start = { "PECK", "TAIL_WHIP" },
    learn = {
      { 10, "WATER_GUN" }, { 19, "SUPERSONIC" }, { 24, "HORN_ATTACK" },
      { 30, "FURY_ATTACK" }, { 37, "WATERFALL" }, { 45, "HORN_DRILL" },
      { 54, "AGILITY" },
    },
    tutors = {
      { 24, "BUBBLEBEAM" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "HORN_DRILL", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "BUBBLEBEAM", "WATER_GUN", "ICE_BEAM", "BLIZZARD", "RAGE", "MIMIC",
      "DOUBLE_TEAM", "BIDE", "SWIFT", "SKULL_BASH", "REST", "SUBSTITUTE", "HYDRO_PUMP",
      "HEADBUTT", "THRASH", "AURORA_BEAM", "WATERFALL", "SURF",
    },
  },
  SEAKING = {
    start = { "PECK", "TAIL_WHIP", "SUPERSONIC" },
    learn = {
      { 10, "WATER_GUN" }, { 19, "SUPERSONIC" }, { 24, "HORN_ATTACK" },
      { 30, "FURY_ATTACK" }, { 39, "WATERFALL" }, { 48, "HORN_DRILL" },
      { 54, "AGILITY" },
    },
    tutors = {
      { 24, "BUBBLEBEAM" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "HORN_DRILL", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "BUBBLEBEAM", "WATER_GUN", "ICE_BEAM", "BLIZZARD", "HYPER_BEAM", "RAGE", "MIMIC",
      "DOUBLE_TEAM", "BIDE", "SWIFT", "SKULL_BASH", "REST", "SUBSTITUTE", "HYDRO_PUMP",
      "HEADBUTT", "THRASH", "AURORA_BEAM", "WATERFALL", "SURF",
    },
  },
  STARYU = {
    start = { "TACKLE", "BUBBLE" },
    learn = {
      { 17, "WATER_GUN" }, { 22, "HARDEN" }, { 27, "RECOVER" }, { 32, "SWIFT" },
      { 37, "MINIMIZE" }, { 42, "LIGHT_SCREEN" }, { 47, "HYDRO_PUMP" },
    },
    tutors = {
      { 26, "BUBBLEBEAM" }, { 36, "DREAM_EATER" },
    },
    machines = {
      "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "BUBBLEBEAM", "WATER_GUN",
      "ICE_BEAM", "BLIZZARD", "RAGE", "PSYCHIC_M", "TELEPORT", "MIMIC", "DOUBLE_TEAM",
      "REFLECT", "BIDE", "SWIFT", "SKULL_BASH", "SOFTBOILED", "DREAM_EATER", "REST",
      "THUNDER_WAVE", "PSYWAVE", "SUBSTITUTE", "HYDRO_PUMP", "CONFUSION", "PSYBEAM",
      "HEADBUTT", "AURORA_BEAM", "SURF", "FLASH",
    },
  },
  STARMIE = {
    start = { "TACKLE", "WATER_GUN", "HARDEN" },
    learn = {
      { 28, "CONFUSION" }, { 37, "PSYBEAM" }, { 46, "PSYCHIC_M" },
    },
    machines = {
      "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "BUBBLEBEAM", "WATER_GUN",
      "ICE_BEAM", "BLIZZARD", "HYPER_BEAM", "RAGE", "THUNDERBOLT", "THUNDER",
      "PSYCHIC_M", "TELEPORT", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "SWIFT",
      "SKULL_BASH", "SOFTBOILED", "DREAM_EATER", "REST", "THUNDER_WAVE", "PSYWAVE",
      "SUBSTITUTE", "HYDRO_PUMP", "THUNDERSHOCK", "STATIC_BURST", "CONFUSION",
      "PSYBEAM", "HEADBUTT", "AURORA_BEAM", "SURF", "FLASH",
    },
  },
  MR_MIME = {
    start = { "CONFUSION", "BARRIER" },
    learn = {
      { 15, "CONFUSION" }, { 23, "LIGHT_SCREEN" }, { 31, "DOUBLESLAP" },
      { 35, "MIME_WALL" }, { 39, "MEDITATE" }, { 47, "SUBSTITUTE" },
      { 52, "PSYCHIC_M" },
    },
    tutors = {
      { 28, "PSYBEAM" },
    },
    machines = {
      "MEGA_PUNCH", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "HYPER_BEAM", "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE", "PSYCHIC_M",
      "TELEPORT", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "METRONOME", "SWIFT",
      "DREAM_EATER", "REST", "THUNDER_WAVE", "PSYWAVE", "SUBSTITUTE", "CONFUSION",
      "PSYBEAM", "FLASH",
    },
  },
  SCYTHER = {
    start = { "QUICK_ATTACK" },
    learn = {
      { 17, "LEER" }, { 20, "FOCUS_ENERGY" }, { 24, "DOUBLE_TEAM" }, { 29, "SLASH" },
      { 35, "SWORDS_DANCE" }, { 42, "AGILITY" }, { 47, "MANTIS_BLOW" },
      { 56, "SKY_ATTACK" },
    },
    tutors = {
      { 22, "WING_ATTACK" }, { 26, "SCYTHE_RUSH" },
    },
    machines = {
      "RAZOR_WIND", "SWORDS_DANCE", "WHIRLWIND", "TOXIC", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "HYPER_BEAM", "RAGE", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE",
      "SWIFT", "SKULL_BASH", "SKY_ATTACK", "REST", "SUBSTITUTE", "SLASH", "THRASH",
      "WING_ATTACK", "JETSTREAM", "SCYTHE_RUSH", "CUT", "FLY",
    },
  },
  JYNX = {
    start = { "POUND", "LOVELY_KISS" },
    learn = {
      { 12, "CONFUSION" }, { 18, "LICK" }, { 23, "DOUBLESLAP" }, { 31, "ICE_PUNCH" },
      { 39, "BODY_SLAM" }, { 47, "THRASH" }, { 52, "PSYCHIC_M" }, { 58, "BLIZZARD" },
    },
    tutors = {
      { 28, "AURORA_BEAM" }, { 30, "PSYBEAM" }, { 42, "ICE_BEAM" },
    },
    machines = {
      "MEGA_PUNCH", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "ICE_BEAM", "BLIZZARD", "HYPER_BEAM", "SUBMISSION", "COUNTER", "SEISMIC_TOSS",
      "RAGE", "PSYCHIC_M", "TELEPORT", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE",
      "METRONOME", "SWIFT", "DREAM_EATER", "REST", "THUNDER_WAVE", "PSYWAVE",
      "SUBSTITUTE", "LICK", "CONFUSION", "PSYBEAM", "AURORA_BEAM", "ICE_PUNCH", "FLASH",
    },
  },
  ELECTABUZZ = {
    start = { "QUICK_ATTACK", "LEER", "THUNDERSHOCK" },
    learn = {
      { 20, "BITE" }, { 28, "STATIC_BURST" }, { 34, "THUNDERSHOCK" },
      { 37, "SCREECH" }, { 42, "THUNDERPUNCH" }, { 46, "VOLT_RUSH" },
      { 49, "LIGHT_SCREEN" }, { 54, "THUNDER" },
    },
    tutors = {
      { 36, "MEGA_PUNCH" }, { 44, "THUNDERBOLT" },
    },
    machines = {
      "MEGA_PUNCH", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "HYPER_BEAM", "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE", "THUNDERBOLT",
      "THUNDER", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "METRONOME", "SWIFT",
      "SKULL_BASH", "REST", "THUNDER_WAVE", "SUBSTITUTE", "THUNDERSHOCK",
      "STATIC_BURST", "THRASH", "THUNDERPUNCH", "STRENGTH", "FLASH",
    },
  },
  MAGMAR = {
    start = { "EMBER" },
    learn = {
      { 18, "FIRE_SPIN" }, { 28, "BOILOVER" }, { 32, "MAGMA_SURGE" },
      { 36, "LEER" }, { 39, "CONFUSE_RAY" }, { 43, "FIRE_PUNCH" },
      { 48, "SMOKESCREEN" }, { 52, "SMOG" }, { 55, "FLAMETHROWER" },
    },
    tutors = {
      { 38, "SLASH" },
    },
    machines = {
      "MEGA_PUNCH", "SWORDS_DANCE", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "HYPER_BEAM", "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE",
      "MIMIC", "DOUBLE_TEAM", "BIDE", "METRONOME", "FIRE_BLAST", "SKULL_BASH", "REST",
      "SUBSTITUTE", "EMBER", "FLAMETHROWER", "SLASH", "THRASH", "FIRE_PUNCH", "CUT",
      "STRENGTH",
    },
  },
  PINSIR = {
    start = { "VICEGRIP" },
    learn = {
      { 15, "PINCER_SNAP" }, { 25, "SEISMIC_TOSS" }, { 30, "GUILLOTINE" },
      { 36, "FOCUS_ENERGY" }, { 43, "HARDEN" }, { 49, "SLASH" }, { 54, "SWORDS_DANCE" },
    },
    tutors = {
      { 42, "MANTIS_BLOW" },
    },
    machines = {
      "MEGA_PUNCH", "SWORDS_DANCE", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "HYPER_BEAM", "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE",
      "EARTHQUAKE", "FISSURE", "DIG", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE",
      "METRONOME", "SKULL_BASH", "REST", "SUBSTITUTE", "TREMOR", "HEADBUTT", "SLASH",
      "THRASH", "CUT", "STRENGTH",
    },
  },
  TAUROS = {
    start = { "TACKLE" },
    learn = {
      { 11, "RAGE" }, { 21, "STOMP" }, { 28, "TAIL_WHIP" }, { 35, "HEADBUTT" },
      { 44, "BODY_SLAM" }, { 51, "TAKE_DOWN" },
    },
    tutors = {
      { 22, "DOUBLE_KICK" }, { 32, "HEADBUTT" }, { 40, "BODY_SLAM" },
    },
    machines = {
      "SWORDS_DANCE", "MEGA_KICK", "TOXIC", "HORN_DRILL", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "HYPER_BEAM", "RAGE", "EARTHQUAKE", "FISSURE", "MIMIC",
      "DOUBLE_TEAM", "BIDE", "SWIFT", "SKULL_BASH", "REST", "SUBSTITUTE", "TREMOR",
      "HEADBUTT", "THRASH", "STRENGTH",
    },
  },
  MAGIKARP = {
    start = { "SPLASH" },
    learn = {
      { 15, "TACKLE" },
    },
  },
  GYARADOS = {
    start = { "BITE", "DRAGON_RAGE", "LEER", "HYDRO_PUMP" },
    learn = {
      { 20, "BITE" }, { 25, "DRAGON_RAGE" }, { 32, "LEER" }, { 41, "HYDRO_PUMP" },
      { 46, "CYCLONE" }, { 52, "HYPER_BEAM" },
    },
    tutors = {
      { 15, "TACKLE" }, { 39, "TIDEBREAKER" }, { 40, "BODY_SLAM" },
      { 54, "WYRM_WRATH" },
    },
    machines = {
      "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "BUBBLEBEAM", "WATER_GUN",
      "ICE_BEAM", "BLIZZARD", "HYPER_BEAM", "RAGE", "DRAGON_RAGE", "MIMIC",
      "DOUBLE_TEAM", "BIDE", "SKULL_BASH", "REST", "SUBSTITUTE", "HYDRO_PUMP",
      "WYRM_WRATH", "WYRM_BREATH", "HEADBUTT", "THRASH", "AURORA_BEAM", "TIDEBREAKER",
      "SURF", "STRENGTH",
    },
  },
  LAPRAS = {
    start = { "WATER_GUN", "GROWL" },
    learn = {
      { 16, "SING" }, { 20, "MIST" }, { 25, "BODY_SLAM" }, { 31, "CONFUSE_RAY" },
      { 38, "ICE_BEAM" }, { 46, "HYDRO_PUMP" }, { 54, "BLIZZARD" },
    },
    tutors = {
      { 5, "BUBBLE" }, { 24, "BUBBLEBEAM" }, { 28, "AURORA_BEAM" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "HORN_DRILL", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "BUBBLEBEAM", "WATER_GUN", "ICE_BEAM", "BLIZZARD", "HYPER_BEAM", "RAGE",
      "PSYCHIC_M", "TELEPORT", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "SWIFT",
      "SKULL_BASH", "DREAM_EATER", "REST", "THUNDER_WAVE", "PSYWAVE", "SUBSTITUTE",
      "HYDRO_PUMP", "CONFUSION", "PSYBEAM", "HEADBUTT", "AURORA_BEAM", "TIDEBREAKER",
      "SURF", "STRENGTH", "FLASH",
    },
  },
  DITTO = {
    start = { "TRANSFORM" },
    learn = {},
    machines = {
      "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "HYPER_BEAM", "RAGE", "MIMIC",
      "DOUBLE_TEAM", "BIDE", "REST", "SUBSTITUTE",
    },
  },
  EEVEE = {
    start = { "TACKLE", "SAND_ATTACK" },
    learn = {
      { 18, "SWIFT" }, { 27, "QUICK_ATTACK" }, { 31, "TAIL_WHIP" }, { 37, "BITE" },
      { 45, "TAKE_DOWN" },
    },
    tutors = {
      { 40, "BODY_SLAM" },
    },
    machines = {
      "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "RAGE", "MIMIC", "DOUBLE_TEAM",
      "BIDE", "SWIFT", "REST", "SUBSTITUTE",
    },
  },
  VAPOREON = {
    start = { "TACKLE", "SAND_ATTACK", "QUICK_ATTACK", "WATER_GUN" },
    learn = {
      { 27, "QUICK_ATTACK" }, { 31, "WATER_GUN" }, { 37, "TAIL_WHIP" }, { 40, "BITE" },
      { 42, "ACID_ARMOR" }, { 44, "HAZE" }, { 48, "MIST" }, { 54, "HYDRO_PUMP" },
    },
    tutors = {
      { 33, "BUBBLEBEAM" }, { 46, "TAKE_DOWN" },
    },
    machines = {
      "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "BUBBLEBEAM", "WATER_GUN",
      "ICE_BEAM", "BLIZZARD", "HYPER_BEAM", "RAGE", "MIMIC", "DOUBLE_TEAM", "BIDE",
      "SWIFT", "REST", "SUBSTITUTE", "HYDRO_PUMP", "AURORA_BEAM", "SURF",
    },
  },
  JOLTEON = {
    start = { "TACKLE", "SAND_ATTACK", "QUICK_ATTACK", "THUNDERSHOCK" },
    learn = {
      { 27, "QUICK_ATTACK" }, { 31, "THUNDERSHOCK" }, { 37, "TAIL_WHIP" },
      { 40, "THUNDER_WAVE" }, { 42, "DOUBLE_KICK" }, { 44, "AGILITY" },
      { 48, "PIN_MISSILE" }, { 54, "THUNDER" },
    },
    tutors = {
      { 24, "BITE" }, { 35, "STATIC_BURST" }, { 44, "TAKE_DOWN" },
      { 48, "THUNDERBOLT" },
    },
    machines = {
      "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "HYPER_BEAM",
      "RAGE", "THUNDERBOLT", "THUNDER", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE",
      "SWIFT", "REST", "THUNDER_WAVE", "SUBSTITUTE", "THUNDERSHOCK", "STATIC_BURST",
      "FLASH",
    },
  },
  FLAREON = {
    start = { "TACKLE", "SAND_ATTACK", "QUICK_ATTACK", "EMBER" },
    learn = {
      { 27, "QUICK_ATTACK" }, { 31, "EMBER" }, { 37, "TAIL_WHIP" }, { 40, "BITE" },
      { 42, "CINDER_RUSH" }, { 44, "FIRE_SPIN" }, { 48, "RAGE" }, { 54, "FLAMETHROWER" },
    },
    tutors = {
      { 38, "CINDER_RUSH" }, { 40, "BOILOVER" }, { 46, "TAKE_DOWN" },
    },
    machines = {
      "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "HYPER_BEAM", "RAGE", "MIMIC",
      "DOUBLE_TEAM", "BIDE", "FIRE_BLAST", "SWIFT", "SKULL_BASH", "REST", "SUBSTITUTE",
      "EMBER", "FLAMETHROWER", "THRASH", "CINDER_RUSH",
    },
  },
  PORYGON = {
    start = { "TACKLE", "SHARPEN", "CONVERSION" },
    learn = {
      { 17, "SWIFT" }, { 23, "PSYBEAM" }, { 28, "RECOVER" }, { 32, "DATA_SURGE" },
      { 35, "AGILITY" }, { 42, "TRI_ATTACK" },
    },
    tutors = {
      { 12, "CONFUSION" },
    },
    machines = {
      "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "HYPER_BEAM", "RAGE",
      "THUNDERBOLT", "THUNDER", "PSYCHIC_M", "TELEPORT", "MIMIC", "DOUBLE_TEAM",
      "REFLECT", "BIDE", "SWIFT", "SKULL_BASH", "SOFTBOILED", "REST", "THUNDER_WAVE",
      "PSYWAVE", "TRI_ATTACK", "SUBSTITUTE", "CONFUSION", "PSYBEAM", "HEADBUTT",
      "FLASH", "THUNDERSHOCK", "STATIC_BURST",
    },
  },
  OMANYTE = {
    start = { "WATER_GUN", "WITHDRAW" },
    learn = {
      { 20, "BUBBLEBEAM" }, { 27, "BOULDER_BASH" }, { 34, "HORN_ATTACK" },
      { 39, "LEER" }, { 46, "SPIKE_CANNON" }, { 53, "HYDRO_PUMP" },
    },
    tutors = {
      { 5, "BUBBLE" },
    },
    machines = {
      "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "BUBBLEBEAM", "WATER_GUN",
      "ICE_BEAM", "BLIZZARD", "RAGE", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE",
      "SKULL_BASH", "REST", "ROCK_SLIDE", "SUBSTITUTE", "ROCK_THROW", "BOULDER_BASH",
      "HYDRO_PUMP", "HEADBUTT", "AURORA_BEAM", "SURF",
    },
  },
  OMASTAR = {
    start = { "WATER_GUN", "WITHDRAW", "HORN_ATTACK" },
    learn = {
      { 20, "BUBBLEBEAM" }, { 27, "BOULDER_BASH" }, { 34, "HORN_ATTACK" },
      { 39, "LEER" }, { 44, "SPIKE_CANNON" }, { 49, "HYDRO_PUMP" },
    },
    tutors = {
      { 5, "BUBBLE" },
    },
    machines = {
      "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "BUBBLEBEAM", "WATER_GUN",
      "ICE_BEAM", "BLIZZARD", "HYPER_BEAM", "RAGE", "MEGA_DRAIN", "MIMIC",
      "DOUBLE_TEAM", "REFLECT", "BIDE", "SKULL_BASH", "REST", "ROCK_SLIDE",
      "SUBSTITUTE", "ROCK_THROW", "BOULDER_BASH", "HYDRO_PUMP", "ABSORB", "HEADBUTT",
      "THRASH", "AURORA_BEAM", "SURF",
    },
  },
  KABUTO = {
    start = { "SCRATCH", "HARDEN" },
    learn = {
      { 12, "ROCK_THROW" }, { 24, "BOULDER_BASH" }, { 34, "ABSORB" }, { 39, "SLASH" },
      { 44, "LEER" }, { 49, "HYDRO_PUMP" },
    },
    tutors = {
      { 16, "LEECH_LIFE" }, { 42, "ROCK_SLIDE" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "BUBBLEBEAM",
      "WATER_GUN", "ICE_BEAM", "BLIZZARD", "RAGE", "MEGA_DRAIN", "MIMIC", "DOUBLE_TEAM",
      "REFLECT", "BIDE", "SKULL_BASH", "REST", "ROCK_SLIDE", "SUBSTITUTE", "ROCK_THROW",
      "BOULDER_BASH", "HYDRO_PUMP", "ABSORB", "HEADBUTT", "SLASH", "AURORA_BEAM", "CUT",
      "SURF",
    },
  },
  KABUTOPS = {
    start = { "SCRATCH", "HARDEN", "ABSORB" },
    learn = {
      { 12, "ROCK_THROW" }, { 24, "BOULDER_BASH" }, { 34, "ABSORB" }, { 39, "SLASH" },
      { 46, "LEER" }, { 53, "HYDRO_PUMP" },
    },
    tutors = {
      { 16, "LEECH_LIFE" }, { 41, "WATERFALL" }, { 42, "SCYTHE_RUSH" },
      { 44, "ROCK_SLIDE" },
    },
    machines = {
      "RAZOR_WIND", "SWORDS_DANCE", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "BUBBLEBEAM", "WATER_GUN", "ICE_BEAM", "BLIZZARD", "HYPER_BEAM", "RAGE",
      "MEGA_DRAIN", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "SWIFT", "SKULL_BASH",
      "REST", "ROCK_SLIDE", "SUBSTITUTE", "ROCK_THROW", "BOULDER_BASH", "HYDRO_PUMP",
      "ABSORB", "HEADBUTT", "SLASH", "THRASH", "AURORA_BEAM", "SCYTHE_RUSH",
      "WATERFALL", "CUT", "SURF",
    },
  },
  AERODACTYL = {
    start = { "WING_ATTACK", "AGILITY", "ROCK_THROW" },
    learn = {
      { 24, "BOULDER_BASH" }, { 33, "SUPERSONIC" }, { 38, "BITE" }, { 45, "TAKE_DOWN" },
      { 54, "HYPER_BEAM" }, { 60, "SKY_ATTACK" },
    },
    tutors = {
      { 42, "ROCK_SLIDE" }, { 52, "WYRM_WRATH" },
    },
    machines = {
      "RAZOR_WIND", "SWORDS_DANCE", "WHIRLWIND", "TOXIC", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "HYPER_BEAM", "RAGE", "DRAGON_RAGE", "MIMIC", "DOUBLE_TEAM",
      "REFLECT", "BIDE", "SWIFT", "SKULL_BASH", "SKY_ATTACK", "REST", "ROCK_SLIDE",
      "SUBSTITUTE", "ROCK_THROW", "BOULDER_BASH", "WYRM_WRATH", "WYRM_BREATH",
      "HEADBUTT", "SLASH", "THRASH", "WING_ATTACK", "JETSTREAM", "CUT", "FLY",
    },
  },
  SNORLAX = {
    start = { "HEADBUTT", "AMNESIA", "REST" },
    learn = {
      { 35, "BODY_SLAM" }, { 41, "HARDEN" }, { 48, "TAKE_DOWN" },
      { 56, "DOUBLE_EDGE" },
    },
    tutors = {
      { 5, "TACKLE" }, { 12, "ROCK_THROW" }, { 56, "HYPER_BEAM" },
    },
    machines = {
      "MEGA_PUNCH", "SWORDS_DANCE", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "HYPER_BEAM", "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE",
      "EARTHQUAKE", "FISSURE", "MIMIC", "DOUBLE_TEAM", "BIDE", "METRONOME",
      "SKULL_BASH", "REST", "ROCK_SLIDE", "SUBSTITUTE", "TREMOR", "ROCK_THROW",
      "BOULDER_BASH", "HEADBUTT", "SLASH", "CUT", "SURF", "STRENGTH",
    },
  },
  ARTICUNO = {
    start = { "PECK", "ICE_BEAM" },
    learn = {
      { 8, "QUICK_ATTACK" }, { 20, "JETSTREAM" }, { 36, "RAZOR_WIND" },
      { 51, "BLIZZARD" }, { 55, "AGILITY" }, { 60, "MIST" },
    },
    tutors = {
      { 5, "GUST" }, { 28, "AURORA_BEAM" },
    },
    machines = {
      "RAZOR_WIND", "WHIRLWIND", "TOXIC", "TAKE_DOWN", "DOUBLE_EDGE", "ICE_BEAM",
      "BLIZZARD", "HYPER_BEAM", "RAGE", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE",
      "SWIFT", "SKULL_BASH", "SKY_ATTACK", "REST", "SUBSTITUTE", "WING_ATTACK",
      "JETSTREAM", "DRILL_PECK", "AURORA_BEAM", "FLY",
    },
  },
  ZAPDOS = {
    start = { "THUNDERSHOCK", "DRILL_PECK" },
    learn = {
      { 28, "STATIC_BURST" }, { 43, "THUNDERBOLT" }, { 51, "THUNDER" },
      { 55, "AGILITY" }, { 60, "LIGHT_SCREEN" },
    },
    tutors = {
      { 5, "GUST" }, { 13, "SONICBOOM" }, { 20, "JETSTREAM" }, { 36, "RAZOR_WIND" },
    },
    machines = {
      "RAZOR_WIND", "WHIRLWIND", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "HYPER_BEAM", "RAGE", "THUNDERBOLT", "THUNDER", "MIMIC", "DOUBLE_TEAM",
      "REFLECT", "BIDE", "SWIFT", "SKULL_BASH", "SKY_ATTACK", "REST", "THUNDER_WAVE",
      "SUBSTITUTE", "THUNDERSHOCK", "STATIC_BURST", "THRASH", "WING_ATTACK",
      "JETSTREAM", "DRILL_PECK", "FLY", "FLASH",
    },
  },
  MOLTRES = {
    start = { "PECK", "FIRE_SPIN" },
    learn = {
      { 20, "JETSTREAM" }, { 40, "FLAMETHROWER" }, { 51, "LEER" }, { 55, "AGILITY" },
      { 60, "SKY_ATTACK" },
    },
    tutors = {
      { 5, "GUST" }, { 7, "EMBER" }, { 36, "RAZOR_WIND" }, { 41, "BOILOVER" },
      { 54, "FIRE_BLAST" },
    },
    machines = {
      "RAZOR_WIND", "WHIRLWIND", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "HYPER_BEAM", "RAGE", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "FIRE_BLAST",
      "SWIFT", "SKULL_BASH", "SKY_ATTACK", "REST", "SUBSTITUTE", "EMBER",
      "FLAMETHROWER", "THRASH", "WING_ATTACK", "JETSTREAM", "DRILL_PECK",
      "CINDER_RUSH", "FLY",
    },
  },
  DRATINI = {
    start = { "WRAP", "LEER" },
    learn = {
      { 10, "THUNDER_WAVE" }, { 20, "AGILITY" }, { 30, "SLAM" }, { 40, "DRAGON_RAGE" },
      { 50, "HYPER_BEAM" }, { 58, "WYRM_BREATH" },
    },
    tutors = {
      { 40, "BODY_SLAM" }, { 41, "BOILOVER" }, { 46, "CYCLONE" },
    },
    machines = {
      "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "BUBBLEBEAM", "WATER_GUN",
      "ICE_BEAM", "BLIZZARD", "RAGE", "DRAGON_RAGE", "THUNDERBOLT", "THUNDER", "MIMIC",
      "DOUBLE_TEAM", "REFLECT", "BIDE", "FIRE_BLAST", "SWIFT", "REST", "THUNDER_WAVE",
      "SUBSTITUTE", "HYDRO_PUMP", "THUNDERSHOCK", "STATIC_BURST", "EMBER",
      "FLAMETHROWER", "WYRM_BREATH", "AURORA_BEAM", "CINDER_RUSH", "SURF", "FLASH",
    },
  },
  DRAGONAIR = {
    start = { "WRAP", "LEER", "THUNDER_WAVE" },
    learn = {
      { 10, "THUNDER_WAVE" }, { 20, "AGILITY" }, { 35, "SLAM" }, { 45, "DRAGON_RAGE" },
      { 55, "HYPER_BEAM" }, { 60, "WYRM_BREATH" },
    },
    tutors = {
      { 42, "BODY_SLAM" }, { 43, "BOILOVER" }, { 48, "CYCLONE" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "HORN_DRILL", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "BUBBLEBEAM", "WATER_GUN", "ICE_BEAM", "BLIZZARD", "RAGE", "DRAGON_RAGE",
      "THUNDERBOLT", "THUNDER", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE",
      "FIRE_BLAST", "SWIFT", "SKULL_BASH", "REST", "THUNDER_WAVE", "SUBSTITUTE",
      "HYDRO_PUMP", "THUNDERSHOCK", "STATIC_BURST", "EMBER", "FLAMETHROWER",
      "WYRM_BREATH", "HEADBUTT", "AURORA_BEAM", "CINDER_RUSH", "SURF", "FLASH",
    },
  },
  DRAGONITE = {
    start = { "WRAP", "LEER", "THUNDER_WAVE", "AGILITY" },
    learn = {
      { 10, "THUNDER_WAVE" }, { 20, "AGILITY" }, { 35, "SLAM" }, { 45, "DRAGON_RAGE" },
      { 55, "CYCLONE" }, { 60, "HYPER_BEAM" }, { 65, "WYRM_BREATH" },
    },
    tutors = {
      { 42, "BODY_SLAM" }, { 43, "BOILOVER" }, { 56, "WYRM_WRATH" },
      { 58, "WATERFALL" }, { 60, "TIDEBREAKER" }, { 62, "SKY_ATTACK" },
    },
    machines = {
      "MEGA_PUNCH", "RAZOR_WIND", "SWORDS_DANCE", "WHIRLWIND", "MEGA_KICK", "TOXIC",
      "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "BUBBLEBEAM", "WATER_GUN", "ICE_BEAM",
      "BLIZZARD", "HYPER_BEAM", "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE",
      "DRAGON_RAGE", "THUNDERBOLT", "THUNDER", "EARTHQUAKE", "FISSURE", "MIMIC",
      "DOUBLE_TEAM", "REFLECT", "BIDE", "METRONOME", "FIRE_BLAST", "SWIFT",
      "SKULL_BASH", "SKY_ATTACK", "REST", "THUNDER_WAVE", "SUBSTITUTE", "TREMOR",
      "HYDRO_PUMP", "THUNDERSHOCK", "STATIC_BURST", "EMBER", "FLAMETHROWER",
      "WYRM_WRATH", "WYRM_BREATH", "HEADBUTT", "SLASH", "THRASH", "WING_ATTACK",
      "JETSTREAM", "AURORA_BEAM", "FIRE_PUNCH", "ICE_PUNCH", "THUNDERPUNCH",
      "WATERFALL", "CINDER_RUSH", "TIDEBREAKER", "CUT", "FLY", "SURF", "STRENGTH",
      "FLASH",
    },
  },
  MEWTWO = {
    start = { "CONFUSION", "DISABLE", "SWIFT", "PSYCHIC_M" },
    learn = {
      { 63, "BARRIER" }, { 66, "PSYCHIC_M" }, { 70, "RECOVER" }, { 75, "MIST" },
      { 81, "AMNESIA" },
    },
    tutors = {
      { 26, "DREAD_GAZE" }, { 28, "PSYBEAM" },
    },
    machines = {
      "MEGA_PUNCH", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "HYPER_BEAM", "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE", "EARTHQUAKE",
      "FISSURE", "PSYCHIC_M", "TELEPORT", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE",
      "METRONOME", "SWIFT", "SKULL_BASH", "SOFTBOILED", "DREAM_EATER", "REST",
      "THUNDER_WAVE", "PSYWAVE", "SUBSTITUTE", "TREMOR", "DREAD_GAZE", "CONFUSION",
      "PSYBEAM", "HEADBUTT", "THRASH", "STRENGTH", "FLASH",
    },
  },
  MEW = {
    start = { "POUND" },
    learn = {
      { 10, "TRANSFORM" }, { 20, "MEGA_PUNCH" }, { 30, "METRONOME" },
      { 40, "PSYCHIC_M" },
    },
    machines = {
      "MEGA_PUNCH", "RAZOR_WIND", "SWORDS_DANCE", "WHIRLWIND", "MEGA_KICK", "TOXIC",
      "HORN_DRILL", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "BUBBLEBEAM", "WATER_GUN",
      "ICE_BEAM", "BLIZZARD", "HYPER_BEAM", "PAY_DAY", "SUBMISSION", "COUNTER",
      "SEISMIC_TOSS", "RAGE", "MEGA_DRAIN", "SOLARBEAM", "DRAGON_RAGE", "THUNDERBOLT",
      "THUNDER", "EARTHQUAKE", "FISSURE", "DIG", "PSYCHIC_M", "TELEPORT", "MIMIC",
      "DOUBLE_TEAM", "REFLECT", "BIDE", "METRONOME", "SELFDESTRUCT", "EGG_BOMB",
      "FIRE_BLAST", "SWIFT", "SKULL_BASH", "SOFTBOILED", "DREAM_EATER", "SKY_ATTACK",
      "REST", "THUNDER_WAVE", "PSYWAVE", "EXPLOSION", "ROCK_SLIDE", "TRI_ATTACK",
      "SUBSTITUTE", "TREMOR", "ROCK_THROW", "BOULDER_BASH", "HYDRO_PUMP",
      "THUNDERSHOCK", "STATIC_BURST", "LICK", "DREAD_GAZE", "HAUNT", "ABSORB",
      "POISON_STING", "VENOM_LANCE", "SLUDGE", "CONFUSION", "PSYBEAM", "EMBER",
      "FLAMETHROWER", "WYRM_WRATH", "WYRM_BREATH", "HEADBUTT", "SLASH", "THRASH",
      "WING_ATTACK", "JETSTREAM", "DRILL_PECK", "AURORA_BEAM", "FIRE_PUNCH",
      "ICE_PUNCH", "THUNDERPUNCH", "SCYTHE_RUSH", "GRIME_SLAM", "WATERFALL",
      "CINDER_RUSH", "TIDEBREAKER", "CUT", "FLY", "SURF", "STRENGTH", "FLASH",
    },
  },
}
