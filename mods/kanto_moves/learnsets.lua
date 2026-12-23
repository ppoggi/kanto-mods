-- What each Pokemon learns.  "start" is known from the first level, "learn" is
-- { level, move }, and "machines" are the TMs and HMs it can use.
return {
  BULBASAUR = {
    start = { "TACKLE", "GROWL" },
    learn = {
      { 7, "LEECH_SEED" }, { 8, "ABSORB" }, { 9, "ACID" }, { 13, "VINE_WHIP" },
      { 20, "POISONPOWDER" }, { 24, "MEGA_DRAIN" }, { 27, "RAZOR_LEAF" },
      { 30, "SLUDGE" }, { 34, "GROWTH" }, { 41, "SLEEP_POWDER" }, { 48, "SOLARBEAM" },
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
      { 7, "LEECH_SEED" }, { 8, "ABSORB" }, { 9, "ACID" }, { 13, "VINE_WHIP" },
      { 22, "POISONPOWDER" }, { 26, "MEGA_DRAIN" }, { 30, "RAZOR_LEAF" },
      { 32, "SLUDGE" }, { 38, "GROWTH" }, { 46, "SLEEP_POWDER" }, { 54, "SOLARBEAM" },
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
      { 7, "LEECH_SEED" }, { 8, "ABSORB" }, { 9, "ACID" }, { 13, "VINE_WHIP" },
      { 22, "POISONPOWDER" }, { 26, "MEGA_DRAIN" }, { 30, "RAZOR_LEAF" },
      { 32, "SLUDGE" }, { 43, "GROWTH" }, { 55, "SLEEP_POWDER" }, { 65, "SOLARBEAM" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "HYPER_BEAM",
      "RAGE", "MEGA_DRAIN", "SOLARBEAM", "EARTHQUAKE", "FISSURE", "MIMIC",
      "DOUBLE_TEAM", "REFLECT", "BIDE", "SKULL_BASH", "REST", "SUBSTITUTE", "TREMOR",
      "ABSORB", "SLUDGE", "HEADBUTT", "CUT",
    },
  },
  CHARMANDER = {
    start = { "SCRATCH", "GROWL" },
    learn = {
      { 9, "EMBER" }, { 15, "LEER" }, { 18, "FIRE_SPIN" }, { 22, "RAGE" },
      { 24, "DRAGON_RAGE" }, { 30, "SLASH" }, { 34, "FIRE_PUNCH" },
      { 38, "FLAMETHROWER" }, { 41, "BOILOVER" }, { 54, "FIRE_BLAST" },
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
      { 9, "EMBER" }, { 15, "LEER" }, { 20, "FIRE_SPIN" }, { 24, "RAGE" },
      { 26, "DRAGON_RAGE" }, { 33, "SLASH" }, { 36, "FIRE_PUNCH" },
      { 42, "FLAMETHROWER" }, { 43, "BOILOVER" }, { 50, "WYRM_BREATH" },
      { 54, "WYRM_WRATH" }, { 56, "FIRE_BLAST" },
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
      { 9, "EMBER" }, { 15, "LEER" }, { 20, "FIRE_SPIN" }, { 24, "RAGE" },
      { 26, "DRAGON_RAGE" }, { 36, "SLASH" }, { 36, "FIRE_PUNCH" }, { 38, "RAZOR_WIND" },
      { 45, "BOILOVER" }, { 46, "FLAMETHROWER" }, { 52, "WYRM_BREATH" },
      { 56, "WYRM_WRATH" }, { 58, "SKY_ATTACK" }, { 60, "FIRE_BLAST" },
    },
    machines = {
      "MEGA_PUNCH", "RAZOR_WIND", "SWORDS_DANCE", "WHIRLWIND", "MEGA_KICK", "TOXIC",
      "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "HYPER_BEAM", "SUBMISSION", "COUNTER",
      "SEISMIC_TOSS", "RAGE", "DRAGON_RAGE", "EARTHQUAKE", "FISSURE", "MIMIC",
      "DOUBLE_TEAM", "REFLECT", "BIDE", "METRONOME", "FIRE_BLAST", "SKULL_BASH",
      "SKY_ATTACK", "REST", "SUBSTITUTE", "TREMOR", "EMBER", "FLAMETHROWER",
      "WYRM_WRATH", "WYRM_BREATH", "HEADBUTT", "SLASH", "THRASH", "WING_ATTACK",
      "FIRE_PUNCH", "CUT", "STRENGTH",
    },
  },
  SQUIRTLE = {
    start = { "TACKLE", "TAIL_WHIP" },
    learn = {
      { 8, "BUBBLE" }, { 15, "WATER_GUN" }, { 22, "BITE" }, { 24, "BUBBLEBEAM" },
      { 28, "WITHDRAW" }, { 35, "SKULL_BASH" }, { 42, "HYDRO_PUMP" },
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
      { 8, "BUBBLE" }, { 15, "WATER_GUN" }, { 24, "BITE" }, { 26, "BUBBLEBEAM" },
      { 31, "WITHDRAW" }, { 38, "SLASH" }, { 39, "SKULL_BASH" }, { 47, "HYDRO_PUMP" },
    },
    machines = {
      "MEGA_PUNCH", "SWORDS_DANCE", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "BUBBLEBEAM", "WATER_GUN", "ICE_BEAM", "BLIZZARD", "SUBMISSION",
      "COUNTER", "SEISMIC_TOSS", "RAGE", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE",
      "METRONOME", "SKULL_BASH", "REST", "SUBSTITUTE", "HYDRO_PUMP", "HEADBUTT",
      "SLASH", "THRASH", "AURORA_BEAM", "ICE_PUNCH", "SURF", "STRENGTH",
    },
  },
  BLASTOISE = {
    start = { "TACKLE", "TAIL_WHIP", "BUBBLE", "WATER_GUN" },
    learn = {
      { 8, "BUBBLE" }, { 15, "WATER_GUN" }, { 24, "BITE" }, { 26, "BUBBLEBEAM" },
      { 31, "WITHDRAW" }, { 40, "SLASH" }, { 42, "SKULL_BASH" }, { 50, "TIDEBREAKER" },
      { 52, "HYDRO_PUMP" },
    },
    machines = {
      "MEGA_PUNCH", "SWORDS_DANCE", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "BUBBLEBEAM", "WATER_GUN", "ICE_BEAM", "BLIZZARD", "HYPER_BEAM",
      "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE", "EARTHQUAKE", "FISSURE",
      "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "METRONOME", "SKULL_BASH", "REST",
      "SUBSTITUTE", "TREMOR", "HYDRO_PUMP", "HEADBUTT", "SLASH", "THRASH",
      "AURORA_BEAM", "ICE_PUNCH", "TIDEBREAKER", "SURF", "STRENGTH",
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
      { 17, "SLEEP_POWDER" }, { 21, "SUPERSONIC" }, { 23, "SCALE_DUST" },
      { 26, "WHIRLWIND" }, { 28, "RAZOR_WIND" }, { 32, "PSYBEAM" },
    },
    machines = {
      "RAZOR_WIND", "WHIRLWIND", "TOXIC", "TAKE_DOWN", "DOUBLE_EDGE", "HYPER_BEAM",
      "RAGE", "MEGA_DRAIN", "PSYCHIC_M", "TELEPORT", "MIMIC", "DOUBLE_TEAM", "REFLECT",
      "BIDE", "SWIFT", "DREAM_EATER", "SKY_ATTACK", "REST", "THUNDER_WAVE", "PSYWAVE",
      "SUBSTITUTE", "ABSORB", "SLUDGE", "CONFUSION", "PSYBEAM", "WING_ATTACK",
    },
  },
  WEEDLE = {
    start = { "POISON_STING", "STRING_SHOT" },
    learn = {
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
      { 11, "POISON_STING" }, { 12, "FURY_ATTACK" }, { 16, "FOCUS_ENERGY" },
      { 20, "TWINEEDLE" }, { 22, "VENOM_LANCE" }, { 24, "WING_ATTACK" }, { 25, "RAGE" },
      { 30, "PIN_MISSILE" }, { 33, "BODY_SLAM" }, { 35, "AGILITY" },
      { 35, "MANTIS_BLOW" },
    },
    machines = {
      "RAZOR_WIND", "SWORDS_DANCE", "WHIRLWIND", "TOXIC", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "HYPER_BEAM", "RAGE", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE",
      "SWIFT", "SKULL_BASH", "SKY_ATTACK", "REST", "SUBSTITUTE", "POISON_STING",
      "VENOM_LANCE", "SLUDGE", "THRASH", "WING_ATTACK", "JETSTREAM", "CUT",
    },
  },
  PIDGEY = {
    start = { "GUST", "TACKLE", "PECK" },
    learn = {
      { 5, "SAND_ATTACK" }, { 12, "QUICK_ATTACK" }, { 19, "WHIRLWIND" },
      { 28, "WING_ATTACK" }, { 34, "DRILL_PECK" }, { 36, "AGILITY" },
      { 44, "MIRROR_MOVE" }, { 56, "SKY_ATTACK" },
    },
    machines = {
      "RAZOR_WIND", "WHIRLWIND", "TOXIC", "TAKE_DOWN", "DOUBLE_EDGE", "RAGE", "MIMIC",
      "DOUBLE_TEAM", "REFLECT", "BIDE", "SWIFT", "SKULL_BASH", "SKY_ATTACK", "REST",
      "SUBSTITUTE", "WING_ATTACK", "JETSTREAM", "DRILL_PECK", "FLY",
    },
  },
  PIDGEOTTO = {
    start = { "GUST", "SAND_ATTACK", "TACKLE", "PECK" },
    learn = {
      { 5, "SAND_ATTACK" }, { 12, "QUICK_ATTACK" }, { 21, "WHIRLWIND" },
      { 31, "WING_ATTACK" }, { 36, "DRILL_PECK" }, { 40, "AGILITY" },
      { 42, "BODY_SLAM" }, { 49, "MIRROR_MOVE" }, { 58, "SKY_ATTACK" },
    },
    machines = {
      "RAZOR_WIND", "SWORDS_DANCE", "WHIRLWIND", "TOXIC", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "RAGE", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "SWIFT",
      "SKULL_BASH", "SKY_ATTACK", "REST", "SUBSTITUTE", "SLASH", "THRASH",
      "WING_ATTACK", "JETSTREAM", "DRILL_PECK", "FLY",
    },
  },
  PIDGEOT = {
    start = { "GUST", "SAND_ATTACK", "QUICK_ATTACK", "TACKLE" },
    learn = {
      { 5, "SAND_ATTACK" }, { 12, "QUICK_ATTACK" }, { 21, "WHIRLWIND" },
      { 31, "WING_ATTACK" }, { 36, "DRILL_PECK" }, { 44, "AGILITY" },
      { 44, "BODY_SLAM" }, { 54, "MIRROR_MOVE" }, { 60, "SKY_ATTACK" },
    },
    machines = {
      "RAZOR_WIND", "SWORDS_DANCE", "WHIRLWIND", "TOXIC", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "HYPER_BEAM", "RAGE", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE",
      "SWIFT", "SKULL_BASH", "SKY_ATTACK", "REST", "SUBSTITUTE", "SLASH", "THRASH",
      "WING_ATTACK", "JETSTREAM", "DRILL_PECK", "FLY",
    },
  },
  RATTATA = {
    start = { "TACKLE", "TAIL_WHIP" },
    learn = {
      { 7, "QUICK_ATTACK" }, { 14, "HYPER_FANG" }, { 22, "SLAM" },
      { 23, "FOCUS_ENERGY" }, { 34, "SUPER_FANG" }, { 40, "BODY_SLAM" },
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
      { 7, "QUICK_ATTACK" }, { 14, "HYPER_FANG" }, { 24, "SLAM" },
      { 27, "FOCUS_ENERGY" }, { 41, "SUPER_FANG" }, { 42, "BODY_SLAM" },
    },
    machines = {
      "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "HYPER_BEAM", "RAGE", "DIG",
      "MIMIC", "DOUBLE_TEAM", "BIDE", "SWIFT", "SKULL_BASH", "REST", "SUBSTITUTE",
      "TREMOR", "THRASH",
    },
  },
  SPEAROW = {
    start = { "PECK", "GROWL", "TACKLE" },
    learn = {
      { 9, "LEER" }, { 15, "FURY_ATTACK" }, { 22, "MIRROR_MOVE" }, { 24, "WING_ATTACK" },
      { 29, "DRILL_PECK" }, { 36, "AGILITY" }, { 40, "BODY_SLAM" }, { 56, "SKY_ATTACK" },
    },
    machines = {
      "RAZOR_WIND", "WHIRLWIND", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "RAGE", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "SWIFT", "SKULL_BASH",
      "SKY_ATTACK", "REST", "SUBSTITUTE", "THRASH", "WING_ATTACK", "JETSTREAM",
      "DRILL_PECK", "FLY",
    },
  },
  FEAROW = {
    start = { "PECK", "GROWL", "LEER", "TACKLE" },
    learn = {
      { 9, "LEER" }, { 15, "FURY_ATTACK" }, { 25, "MIRROR_MOVE" }, { 26, "WING_ATTACK" },
      { 34, "DRILL_PECK" }, { 42, "BODY_SLAM" }, { 43, "AGILITY" }, { 58, "SKY_ATTACK" },
    },
    machines = {
      "RAZOR_WIND", "SWORDS_DANCE", "WHIRLWIND", "TOXIC", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "HYPER_BEAM", "RAGE", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE",
      "SWIFT", "SKULL_BASH", "SKY_ATTACK", "REST", "SUBSTITUTE", "SLASH", "THRASH",
      "WING_ATTACK", "JETSTREAM", "DRILL_PECK", "FLY",
    },
  },
  EKANS = {
    start = { "WRAP", "LEER" },
    learn = {
      { 10, "POISON_STING" }, { 10, "ACID" }, { 17, "BITE" }, { 20, "VENOM_LANCE" },
      { 24, "GLARE" }, { 30, "SLUDGE" }, { 31, "SCREECH" },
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
      { 10, "POISON_STING" }, { 10, "ACID" }, { 17, "BITE" }, { 20, "VENOM_LANCE" },
      { 27, "GLARE" }, { 32, "SLUDGE" }, { 36, "SCREECH" },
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
      { 9, "THUNDER_WAVE" }, { 16, "QUICK_ATTACK" }, { 26, "SWIFT" },
      { 28, "STATIC_BURST" }, { 33, "AGILITY" }, { 35, "THUNDERPUNCH" },
      { 37, "MEGA_PUNCH" }, { 41, "THUNDERBOLT" }, { 43, "THUNDER" },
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
      { 10, "SAND_ATTACK" }, { 12, "ROCK_THROW" }, { 16, "TREMOR" }, { 17, "SLASH" },
      { 34, "DIG" }, { 38, "FURY_SWIPES" }, { 50, "EARTHQUAKE" },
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
      { 10, "SAND_ATTACK" }, { 12, "ROCK_THROW" }, { 16, "TREMOR" }, { 17, "SLASH" },
      { 28, "SPIKE_CANNON" }, { 36, "DIG" }, { 47, "FURY_SWIPES" }, { 52, "EARTHQUAKE" },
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
      { 8, "SCRATCH" }, { 8, "ACID" }, { 14, "POISON_STING" }, { 20, "VENOM_LANCE" },
      { 21, "TAIL_WHIP" }, { 29, "BITE" }, { 30, "SLUDGE" }, { 36, "FURY_SWIPES" },
      { 43, "DOUBLE_KICK" },
    },
    machines = {
      "SWORDS_DANCE", "MEGA_KICK", "TOXIC", "HORN_DRILL", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "RAGE", "MIMIC", "DOUBLE_TEAM", "BIDE", "SKULL_BASH", "REST",
      "SUBSTITUTE", "POISON_STING", "VENOM_LANCE", "SLUDGE", "HEADBUTT", "SLASH",
    },
  },
  NIDORINA = {
    start = { "GROWL", "TACKLE", "SCRATCH" },
    learn = {
      { 8, "SCRATCH" }, { 8, "ACID" }, { 14, "POISON_STING" }, { 22, "VENOM_LANCE" },
      { 23, "TAIL_WHIP" }, { 32, "BITE" }, { 32, "SLUDGE" }, { 36, "HORN_ATTACK" },
      { 41, "FURY_SWIPES" }, { 50, "DOUBLE_KICK" },
    },
    machines = {
      "SWORDS_DANCE", "MEGA_KICK", "TOXIC", "HORN_DRILL", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "RAGE", "DIG", "MIMIC", "DOUBLE_TEAM", "BIDE", "SKULL_BASH",
      "REST", "SUBSTITUTE", "TREMOR", "POISON_STING", "VENOM_LANCE", "SLUDGE",
      "HEADBUTT", "SLASH",
    },
  },
  NIDOQUEEN = {
    start = { "TACKLE", "SCRATCH", "TAIL_WHIP", "BODY_SLAM" },
    learn = {
      { 8, "SCRATCH" }, { 14, "POISON_STING" }, { 23, "BODY_SLAM" }, { 32, "TREMOR" },
      { 36, "DIG" }, { 52, "EARTHQUAKE" },
    },
    machines = {
      "MEGA_PUNCH", "SWORDS_DANCE", "MEGA_KICK", "TOXIC", "HORN_DRILL", "BODY_SLAM",
      "TAKE_DOWN", "DOUBLE_EDGE", "BUBBLEBEAM", "WATER_GUN", "ICE_BEAM", "BLIZZARD",
      "HYPER_BEAM", "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE", "THUNDERBOLT",
      "THUNDER", "EARTHQUAKE", "FISSURE", "DIG", "PSYCHIC_M", "MIMIC", "DOUBLE_TEAM",
      "REFLECT", "BIDE", "METRONOME", "FIRE_BLAST", "SWIFT", "SKULL_BASH", "REST",
      "THUNDER_WAVE", "PSYWAVE", "ROCK_SLIDE", "SUBSTITUTE", "TREMOR", "ROCK_THROW",
      "BOULDER_BASH", "POISON_STING", "VENOM_LANCE", "SLUDGE", "HEADBUTT", "SLASH",
      "THRASH", "SURF", "STRENGTH",
    },
  },
  NIDORAN_M = {
    start = { "LEER", "TACKLE" },
    learn = {
      { 8, "HORN_ATTACK" }, { 14, "POISON_STING" }, { 20, "VENOM_LANCE" },
      { 21, "FOCUS_ENERGY" }, { 29, "FURY_ATTACK" }, { 43, "DOUBLE_KICK" },
      { 56, "HORN_DRILL" },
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
      { 8, "HORN_ATTACK" }, { 14, "POISON_STING" }, { 22, "VENOM_LANCE" },
      { 23, "FOCUS_ENERGY" }, { 32, "FURY_ATTACK" }, { 50, "DOUBLE_KICK" },
      { 58, "HORN_DRILL" },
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
      { 36, "DIG" }, { 52, "EARTHQUAKE" },
    },
    machines = {
      "MEGA_PUNCH", "SWORDS_DANCE", "MEGA_KICK", "TOXIC", "HORN_DRILL", "BODY_SLAM",
      "TAKE_DOWN", "DOUBLE_EDGE", "BUBBLEBEAM", "WATER_GUN", "ICE_BEAM", "BLIZZARD",
      "HYPER_BEAM", "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE", "THUNDERBOLT",
      "THUNDER", "EARTHQUAKE", "FISSURE", "DIG", "PSYCHIC_M", "MIMIC", "DOUBLE_TEAM",
      "REFLECT", "BIDE", "METRONOME", "FIRE_BLAST", "SWIFT", "SKULL_BASH", "REST",
      "THUNDER_WAVE", "PSYWAVE", "ROCK_SLIDE", "SUBSTITUTE", "TREMOR", "ROCK_THROW",
      "BOULDER_BASH", "POISON_STING", "VENOM_LANCE", "SLUDGE", "HEADBUTT", "SLASH",
      "THRASH", "SURF", "STRENGTH",
    },
  },
  CLEFAIRY = {
    start = { "POUND", "GROWL" },
    learn = {
      { 13, "SING" }, { 18, "DOUBLESLAP" }, { 22, "SWIFT" }, { 24, "MINIMIZE" },
      { 31, "METRONOME" }, { 34, "MEGA_PUNCH" }, { 39, "DEFENSE_CURL" },
      { 48, "LIGHT_SCREEN" },
    },
    machines = {
      "MEGA_PUNCH", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "BUBBLEBEAM", "WATER_GUN", "ICE_BEAM", "BLIZZARD", "SUBMISSION", "COUNTER",
      "SEISMIC_TOSS", "RAGE", "THUNDERBOLT", "THUNDER", "PSYCHIC_M", "TELEPORT",
      "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "METRONOME", "FIRE_BLAST", "SWIFT",
      "SKULL_BASH", "REST", "THUNDER_WAVE", "PSYWAVE", "SUBSTITUTE", "CONFUSION",
      "PSYBEAM", "STRENGTH", "FLASH",
    },
  },
  CLEFABLE = {
    start = { "SING", "DOUBLESLAP", "MINIMIZE", "METRONOME" },
    learn = {},
    machines = {
      "MEGA_PUNCH", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "BUBBLEBEAM", "WATER_GUN", "ICE_BEAM", "BLIZZARD", "HYPER_BEAM", "SUBMISSION",
      "COUNTER", "SEISMIC_TOSS", "RAGE", "THUNDERBOLT", "THUNDER", "PSYCHIC_M",
      "TELEPORT", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "METRONOME", "FIRE_BLAST",
      "SWIFT", "SKULL_BASH", "REST", "THUNDER_WAVE", "PSYWAVE", "SUBSTITUTE",
      "CONFUSION", "PSYBEAM", "STRENGTH", "FLASH",
    },
  },
  VULPIX = {
    start = { "EMBER", "TAIL_WHIP" },
    learn = {
      { 16, "QUICK_ATTACK" }, { 18, "FIRE_SPIN" }, { 21, "ROAR" }, { 26, "DREAD_GAZE" },
      { 28, "CONFUSE_RAY" }, { 35, "FLAMETHROWER" }, { 41, "BOILOVER" },
      { 54, "FIRE_BLAST" },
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
      "FLAMETHROWER", "THRASH", "CINDER_RUSH",
    },
  },
  JIGGLYPUFF = {
    start = { "SING", "TACKLE" },
    learn = {
      { 9, "POUND" }, { 14, "DISABLE" }, { 19, "DEFENSE_CURL" }, { 22, "SWIFT" },
      { 24, "DOUBLESLAP" }, { 29, "REST" }, { 34, "BODY_SLAM" }, { 34, "MEGA_PUNCH" },
      { 39, "DOUBLE_EDGE" },
    },
    machines = {
      "MEGA_PUNCH", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "BUBBLEBEAM", "WATER_GUN", "ICE_BEAM", "BLIZZARD", "SUBMISSION", "COUNTER",
      "SEISMIC_TOSS", "RAGE", "THUNDERBOLT", "THUNDER", "PSYCHIC_M", "TELEPORT",
      "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "METRONOME", "FIRE_BLAST", "SWIFT",
      "SKULL_BASH", "DREAM_EATER", "REST", "THUNDER_WAVE", "PSYWAVE", "SUBSTITUTE",
      "CONFUSION", "PSYBEAM", "STRENGTH", "FLASH",
    },
  },
  WIGGLYTUFF = {
    start = { "SING", "DISABLE", "DEFENSE_CURL", "DOUBLESLAP" },
    learn = {},
    machines = {
      "MEGA_PUNCH", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "BUBBLEBEAM", "WATER_GUN", "ICE_BEAM", "BLIZZARD", "HYPER_BEAM", "SUBMISSION",
      "COUNTER", "SEISMIC_TOSS", "RAGE", "THUNDERBOLT", "THUNDER", "PSYCHIC_M",
      "TELEPORT", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "METRONOME", "FIRE_BLAST",
      "SWIFT", "SKULL_BASH", "DREAM_EATER", "REST", "THUNDER_WAVE", "PSYWAVE",
      "SUBSTITUTE", "CONFUSION", "PSYBEAM", "STRENGTH", "FLASH",
    },
  },
  ZUBAT = {
    start = { "LEECH_LIFE", "GUST" },
    learn = {
      { 6, "POISON_STING" }, { 8, "ACID" }, { 10, "SUPERSONIC" }, { 15, "BITE" },
      { 20, "VENOM_LANCE" }, { 21, "CONFUSE_RAY" }, { 26, "RAZOR_WIND" },
      { 28, "WING_ATTACK" }, { 30, "SLUDGE" }, { 56, "SKY_ATTACK" },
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
      { 6, "POISON_STING" }, { 8, "ACID" }, { 10, "SUPERSONIC" }, { 15, "BITE" },
      { 20, "VENOM_LANCE" }, { 21, "CONFUSE_RAY" }, { 30, "RAZOR_WIND" },
      { 32, "WING_ATTACK" }, { 32, "SLUDGE" }, { 58, "SKY_ATTACK" },
    },
    machines = {
      "RAZOR_WIND", "SWORDS_DANCE", "WHIRLWIND", "TOXIC", "TAKE_DOWN", "DOUBLE_EDGE",
      "HYPER_BEAM", "RAGE", "MEGA_DRAIN", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE",
      "SKY_ATTACK", "REST", "SUBSTITUTE", "ABSORB", "POISON_STING", "VENOM_LANCE",
      "SLUDGE", "WING_ATTACK",
    },
  },
  ODDISH = {
    start = { "ABSORB" },
    learn = {
      { 15, "POISONPOWDER" }, { 17, "STUN_SPORE" }, { 19, "SLEEP_POWDER" },
      { 24, "ACID" }, { 24, "MEGA_DRAIN" }, { 30, "SLUDGE" }, { 33, "PETAL_DANCE" },
      { 46, "SOLARBEAM" },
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
      { 26, "MEGA_DRAIN" }, { 28, "ACID" }, { 32, "SLUDGE" }, { 38, "PETAL_DANCE" },
      { 52, "SOLARBEAM" },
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
      { 13, "STUN_SPORE" }, { 20, "LEECH_LIFE" }, { 24, "MEGA_DRAIN" }, { 27, "SPORE" },
      { 34, "SLASH" }, { 41, "GROWTH" },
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
      { 13, "STUN_SPORE" }, { 20, "LEECH_LIFE" }, { 24, "MEGA_DRAIN" }, { 30, "SPORE" },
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
      { 8, "ACID" }, { 16, "LEECH_LIFE" }, { 24, "POISONPOWDER" }, { 30, "STUN_SPORE" },
      { 32, "SLUDGE" }, { 35, "PSYBEAM" }, { 38, "SLEEP_POWDER" }, { 43, "PSYCHIC_M" },
    },
    machines = {
      "TOXIC", "TAKE_DOWN", "DOUBLE_EDGE", "RAGE", "MEGA_DRAIN", "PSYCHIC_M",
      "TELEPORT", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "SWIFT", "DREAM_EATER",
      "REST", "THUNDER_WAVE", "PSYWAVE", "SUBSTITUTE", "ABSORB", "SLUDGE", "CONFUSION",
      "PSYBEAM",
    },
  },
  VENOMOTH = {
    start = { "TACKLE", "DISABLE", "POISONPOWDER" },
    learn = {
      { 8, "ACID" }, { 16, "LEECH_LIFE" }, { 24, "POISONPOWDER" }, { 30, "STUN_SPORE" },
      { 33, "SCALE_DUST" }, { 34, "SLUDGE" }, { 38, "PSYBEAM" }, { 43, "SLEEP_POWDER" },
      { 50, "PSYCHIC_M" },
    },
    machines = {
      "RAZOR_WIND", "WHIRLWIND", "TOXIC", "TAKE_DOWN", "DOUBLE_EDGE", "HYPER_BEAM",
      "RAGE", "MEGA_DRAIN", "PSYCHIC_M", "TELEPORT", "MIMIC", "DOUBLE_TEAM", "REFLECT",
      "BIDE", "SWIFT", "DREAM_EATER", "SKY_ATTACK", "REST", "THUNDER_WAVE", "PSYWAVE",
      "SUBSTITUTE", "ABSORB", "SLUDGE", "CONFUSION", "PSYBEAM", "WING_ATTACK",
    },
  },
  DIGLETT = {
    start = { "SCRATCH" },
    learn = {
      { 12, "ROCK_THROW" }, { 15, "GROWL" }, { 17, "TREMOR" }, { 19, "DIG" },
      { 24, "SAND_ATTACK" }, { 31, "SLASH" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "TAKE_DOWN", "DOUBLE_EDGE", "RAGE", "DIG", "MIMIC",
      "DOUBLE_TEAM", "BIDE", "REST", "ROCK_SLIDE", "SUBSTITUTE", "TREMOR",
      "ROCK_THROW", "BOULDER_BASH", "SLASH",
    },
  },
  DUGTRIO = {
    start = { "SCRATCH", "GROWL", "DIG" },
    learn = {
      { 12, "ROCK_THROW" }, { 15, "GROWL" }, { 17, "TREMOR" }, { 19, "DIG" },
      { 24, "SAND_ATTACK" }, { 30, "BOULDER_BASH" }, { 35, "SLASH" },
      { 47, "EARTHQUAKE" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "TAKE_DOWN", "DOUBLE_EDGE", "HYPER_BEAM", "RAGE",
      "EARTHQUAKE", "FISSURE", "DIG", "MIMIC", "DOUBLE_TEAM", "BIDE", "SWIFT", "REST",
      "ROCK_SLIDE", "TRI_ATTACK", "SUBSTITUTE", "TREMOR", "ROCK_THROW", "BOULDER_BASH",
      "SLASH",
    },
  },
  MEOWTH = {
    start = { "SCRATCH", "GROWL", "TACKLE" },
    learn = {
      { 12, "BITE" }, { 17, "PAY_DAY" }, { 24, "SCREECH" }, { 26, "SWIFT" },
      { 33, "FURY_SWIPES" }, { 40, "BODY_SLAM" }, { 44, "SLASH" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "PAY_DAY",
      "RAGE", "MIMIC", "DOUBLE_TEAM", "BIDE", "SWIFT", "SKULL_BASH", "REST",
      "SUBSTITUTE", "SLASH", "THRASH",
    },
  },
  PERSIAN = {
    start = { "SCRATCH", "GROWL", "BITE", "SCREECH" },
    learn = {
      { 12, "BITE" }, { 17, "PAY_DAY" }, { 24, "SCREECH" }, { 26, "SWIFT" },
      { 37, "FURY_SWIPES" }, { 42, "BODY_SLAM" }, { 51, "SLASH" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "HYPER_BEAM",
      "PAY_DAY", "RAGE", "MIMIC", "DOUBLE_TEAM", "BIDE", "SWIFT", "SKULL_BASH", "REST",
      "SUBSTITUTE", "SLASH", "THRASH",
    },
  },
  PSYDUCK = {
    start = { "SCRATCH", "BUBBLE" },
    learn = {
      { 10, "WATER_GUN" }, { 24, "BUBBLEBEAM" }, { 28, "TAIL_WHIP" }, { 31, "DISABLE" },
      { 36, "SLASH" }, { 36, "CONFUSION" }, { 43, "FURY_SWIPES" }, { 52, "HYDRO_PUMP" },
    },
    machines = {
      "MEGA_PUNCH", "SWORDS_DANCE", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "BUBBLEBEAM", "WATER_GUN", "ICE_BEAM", "BLIZZARD", "SUBMISSION",
      "COUNTER", "SEISMIC_TOSS", "RAGE", "PSYCHIC_M", "TELEPORT", "MIMIC",
      "DOUBLE_TEAM", "REFLECT", "BIDE", "METRONOME", "SWIFT", "SKULL_BASH",
      "DREAM_EATER", "REST", "THUNDER_WAVE", "PSYWAVE", "SUBSTITUTE", "HYDRO_PUMP",
      "CONFUSION", "PSYBEAM", "SLASH", "AURORA_BEAM", "ICE_PUNCH", "SURF", "STRENGTH",
    },
  },
  GOLDUCK = {
    start = { "SCRATCH", "TAIL_WHIP", "DISABLE", "BUBBLE" },
    learn = {
      { 10, "WATER_GUN" }, { 24, "BUBBLEBEAM" }, { 28, "TAIL_WHIP" }, { 31, "DISABLE" },
      { 38, "SLASH" }, { 39, "CONFUSION" }, { 48, "FURY_SWIPES" }, { 59, "HYDRO_PUMP" },
    },
    machines = {
      "MEGA_PUNCH", "SWORDS_DANCE", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "BUBBLEBEAM", "WATER_GUN", "ICE_BEAM", "BLIZZARD", "HYPER_BEAM",
      "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE", "PSYCHIC_M", "TELEPORT",
      "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "METRONOME", "SWIFT", "SKULL_BASH",
      "DREAM_EATER", "REST", "THUNDER_WAVE", "PSYWAVE", "SUBSTITUTE", "HYDRO_PUMP",
      "CONFUSION", "PSYBEAM", "SLASH", "AURORA_BEAM", "ICE_PUNCH", "SURF", "STRENGTH",
    },
  },
  MANKEY = {
    start = { "LEER", "LOW_KICK" },
    learn = {
      { 12, "ROCK_THROW" }, { 15, "KARATE_CHOP" }, { 22, "DOUBLE_KICK" },
      { 27, "FOCUS_ENERGY" }, { 30, "STOMP" }, { 33, "SEISMIC_TOSS" }, { 39, "THRASH" },
      { 42, "MANTIS_BLOW" }, { 46, "SUBMISSION" },
    },
    machines = {
      "MEGA_PUNCH", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE", "MIMIC", "DOUBLE_TEAM", "BIDE",
      "METRONOME", "SWIFT", "SKULL_BASH", "REST", "ROCK_SLIDE", "SUBSTITUTE",
      "ROCK_THROW", "BOULDER_BASH", "THRASH", "STRENGTH",
    },
  },
  PRIMEAPE = {
    start = { "LEER", "KARATE_CHOP", "LOW_KICK" },
    learn = {
      { 12, "ROCK_THROW" }, { 15, "KARATE_CHOP" }, { 22, "DOUBLE_KICK" },
      { 27, "FOCUS_ENERGY" }, { 32, "STOMP" }, { 37, "SEISMIC_TOSS" },
      { 44, "MANTIS_BLOW" }, { 46, "THRASH" }, { 48, "SUBMISSION" },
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
      { 23, "LEER" }, { 30, "TAKE_DOWN" }, { 36, "CINDER_RUSH" }, { 39, "AGILITY" },
      { 40, "BOILOVER" }, { 50, "FLAMETHROWER" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "RAGE", "DIG",
      "MIMIC", "DOUBLE_TEAM", "BIDE", "FIRE_BLAST", "SWIFT", "SKULL_BASH", "REST",
      "SUBSTITUTE", "TREMOR", "EMBER", "FLAMETHROWER", "SLASH", "THRASH",
      "CINDER_RUSH",
    },
  },
  ARCANINE = {
    start = { "ROAR", "EMBER", "LEER", "TAKE_DOWN" },
    learn = {},
    machines = {
      "SWORDS_DANCE", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "HYPER_BEAM",
      "RAGE", "EARTHQUAKE", "FISSURE", "DIG", "MIMIC", "DOUBLE_TEAM", "BIDE",
      "FIRE_BLAST", "SWIFT", "SKULL_BASH", "REST", "SUBSTITUTE", "TREMOR", "EMBER",
      "FLAMETHROWER", "HEADBUTT", "SLASH", "THRASH", "CINDER_RUSH",
    },
  },
  POLIWAG = {
    start = { "BUBBLE" },
    learn = {
      { 16, "HYPNOSIS" }, { 19, "WATER_GUN" }, { 24, "BUBBLEBEAM" }, { 31, "BODY_SLAM" },
      { 45, "HYDRO_PUMP" },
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
      { 16, "HYPNOSIS" }, { 19, "WATER_GUN" }, { 24, "BUBBLEBEAM" },
      { 26, "DOUBLESLAP" }, { 33, "BODY_SLAM" }, { 49, "HYDRO_PUMP" },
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
      { 16, "HYPNOSIS" }, { 19, "WATER_GUN" }, { 31, "LOW_KICK" }, { 35, "DOUBLE_KICK" },
      { 37, "KARATE_CHOP" }, { 48, "SUBMISSION" }, { 50, "TIDEBREAKER" },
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
    start = { "TELEPORT", "KINESIS" },
    learn = {},
    machines = {
      "MEGA_PUNCH", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE", "PSYCHIC_M", "TELEPORT",
      "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "METRONOME", "SWIFT", "SOFTBOILED",
      "REST", "THUNDER_WAVE", "PSYWAVE", "SUBSTITUTE", "CONFUSION", "PSYBEAM", "FLASH",
    },
  },
  KADABRA = {
    start = { "TELEPORT", "CONFUSION", "DISABLE", "KINESIS" },
    learn = {
      { 16, "CONFUSION" }, { 20, "DISABLE" }, { 27, "PSYBEAM" }, { 31, "RECOVER" },
      { 38, "PSYCHIC_M" }, { 42, "REFLECT" },
    },
    machines = {
      "MEGA_PUNCH", "SWORDS_DANCE", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE", "PSYCHIC_M",
      "TELEPORT", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "METRONOME", "SWIFT",
      "SOFTBOILED", "DREAM_EATER", "REST", "THUNDER_WAVE", "PSYWAVE", "SUBSTITUTE",
      "CONFUSION", "PSYBEAM", "SLASH", "FLASH",
    },
  },
  ALAKAZAM = {
    start = { "TELEPORT", "CONFUSION", "DISABLE", "KINESIS" },
    learn = {
      { 16, "CONFUSION" }, { 20, "DISABLE" }, { 27, "PSYBEAM" }, { 31, "RECOVER" },
      { 38, "PSYCHIC_M" }, { 42, "REFLECT" },
    },
    machines = {
      "MEGA_PUNCH", "SWORDS_DANCE", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "HYPER_BEAM", "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE",
      "PSYCHIC_M", "TELEPORT", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "METRONOME",
      "SWIFT", "SOFTBOILED", "DREAM_EATER", "REST", "THUNDER_WAVE", "PSYWAVE",
      "SUBSTITUTE", "CONFUSION", "PSYBEAM", "SLASH", "FLASH",
    },
  },
  MACHOP = {
    start = { "KARATE_CHOP" },
    learn = {
      { 12, "ROCK_THROW" }, { 20, "LOW_KICK" }, { 22, "DOUBLE_KICK" }, { 25, "LEER" },
      { 30, "STOMP" }, { 32, "FOCUS_ENERGY" }, { 39, "SEISMIC_TOSS" },
      { 42, "MANTIS_BLOW" }, { 46, "SUBMISSION" },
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
      { 12, "ROCK_THROW" }, { 20, "LOW_KICK" }, { 22, "DOUBLE_KICK" }, { 25, "LEER" },
      { 32, "STOMP" }, { 36, "FOCUS_ENERGY" }, { 44, "SEISMIC_TOSS" },
      { 44, "MANTIS_BLOW" }, { 52, "SUBMISSION" },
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
      { 14, "ROCK_THROW" }, { 20, "LOW_KICK" }, { 24, "DOUBLE_KICK" }, { 25, "LEER" },
      { 34, "STOMP" }, { 36, "FOCUS_ENERGY" }, { 44, "SEISMIC_TOSS" },
      { 44, "MANTIS_BLOW" }, { 52, "SUBMISSION" },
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
    start = { "VINE_WHIP", "GROWTH", "ABSORB" },
    learn = {
      { 13, "WRAP" }, { 15, "POISONPOWDER" }, { 18, "SLEEP_POWDER" },
      { 21, "STUN_SPORE" }, { 25, "MEGA_DRAIN" }, { 26, "ACID" }, { 30, "SLUDGE" },
      { 33, "RAZOR_LEAF" }, { 42, "SLAM" }, { 46, "SOLARBEAM" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "TAKE_DOWN", "DOUBLE_EDGE", "RAGE", "MEGA_DRAIN",
      "SOLARBEAM", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "REST", "SUBSTITUTE",
      "ABSORB", "SLUDGE", "CUT",
    },
  },
  WEEPINBELL = {
    start = { "VINE_WHIP", "GROWTH", "WRAP", "ABSORB" },
    learn = {
      { 13, "WRAP" }, { 15, "POISONPOWDER" }, { 18, "SLEEP_POWDER" },
      { 23, "STUN_SPORE" }, { 27, "MEGA_DRAIN" }, { 29, "ACID" }, { 32, "SLUDGE" },
      { 38, "RAZOR_LEAF" }, { 48, "SOLARBEAM" }, { 49, "SLAM" },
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
      { 24, "BUBBLEBEAM" }, { 27, "CONSTRICT" }, { 30, "SLUDGE" }, { 40, "SCREECH" },
      { 48, "HYDRO_PUMP" },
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
      { 24, "BUBBLEBEAM" }, { 27, "CONSTRICT" }, { 30, "SLUDGE" }, { 43, "SCREECH" },
      { 50, "HYDRO_PUMP" },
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
      { 11, "DEFENSE_CURL" }, { 13, "ROCK_THROW" }, { 16, "TREMOR" }, { 26, "HARDEN" },
      { 29, "DIG" }, { 30, "BOULDER_BASH" }, { 31, "EARTHQUAKE" },
      { 40, "SELFDESTRUCT" }, { 42, "ROCK_SLIDE" }, { 52, "EXPLOSION" },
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
      { 11, "DEFENSE_CURL" }, { 13, "ROCK_THROW" }, { 16, "TREMOR" }, { 29, "HARDEN" },
      { 30, "STOMP" }, { 32, "BOULDER_BASH" }, { 34, "DIG" }, { 36, "EARTHQUAKE" },
      { 42, "SELFDESTRUCT" }, { 44, "ROCK_SLIDE" }, { 54, "EXPLOSION" },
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
      { 11, "DEFENSE_CURL" }, { 15, "ROCK_THROW" }, { 18, "TREMOR" }, { 29, "HARDEN" },
      { 32, "STOMP" }, { 34, "BOULDER_BASH" }, { 34, "DIG" }, { 36, "EARTHQUAKE" },
      { 40, "SLASH" }, { 44, "SELFDESTRUCT" }, { 46, "ROCK_SLIDE" }, { 56, "EXPLOSION" },
    },
    machines = {
      "MEGA_PUNCH", "SWORDS_DANCE", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "HYPER_BEAM", "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE",
      "EARTHQUAKE", "FISSURE", "DIG", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE",
      "METRONOME", "SELFDESTRUCT", "SKULL_BASH", "REST", "EXPLOSION", "ROCK_SLIDE",
      "SUBSTITUTE", "TREMOR", "ROCK_THROW", "BOULDER_BASH", "HEADBUTT", "SLASH",
      "STRENGTH",
    },
  },
  PONYTA = {
    start = { "EMBER" },
    learn = {
      { 18, "FIRE_SPIN" }, { 22, "DOUBLE_KICK" }, { 30, "TAIL_WHIP" }, { 32, "STOMP" },
      { 35, "GROWL" }, { 37, "CINDER_RUSH" }, { 41, "BOILOVER" }, { 43, "TAKE_DOWN" },
      { 48, "AGILITY" },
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
      { 18, "FIRE_SPIN" }, { 22, "DOUBLE_KICK" }, { 30, "TAIL_WHIP" }, { 32, "STOMP" },
      { 35, "GROWL" }, { 37, "CINDER_RUSH" }, { 42, "BOILOVER" }, { 47, "TAKE_DOWN" },
      { 55, "AGILITY" },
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
      { 10, "WATER_GUN" }, { 18, "DISABLE" }, { 24, "BUBBLEBEAM" }, { 27, "GROWL" },
      { 29, "PSYBEAM" }, { 40, "AMNESIA" }, { 48, "PSYCHIC_M" }, { 54, "HYDRO_PUMP" },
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
      { 10, "WATER_GUN" }, { 18, "DISABLE" }, { 22, "HEADBUTT" }, { 24, "BUBBLEBEAM" },
      { 27, "GROWL" }, { 29, "PSYBEAM" }, { 37, "WITHDRAW" }, { 44, "AMNESIA" },
      { 50, "TIDEBREAKER" }, { 55, "PSYCHIC_M" }, { 56, "HYDRO_PUMP" },
    },
    machines = {
      "MEGA_PUNCH", "SWORDS_DANCE", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "BUBBLEBEAM", "WATER_GUN", "ICE_BEAM", "BLIZZARD", "HYPER_BEAM",
      "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE", "EARTHQUAKE", "FISSURE",
      "PSYCHIC_M", "TELEPORT", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "METRONOME",
      "SWIFT", "SKULL_BASH", "REST", "THUNDER_WAVE", "PSYWAVE", "SUBSTITUTE", "TREMOR",
      "HYDRO_PUMP", "CONFUSION", "PSYBEAM", "HEADBUTT", "SLASH", "AURORA_BEAM",
      "ICE_PUNCH", "TIDEBREAKER", "SURF", "STRENGTH", "FLASH",
    },
  },
  MAGNEMITE = {
    start = { "TACKLE", "THUNDERSHOCK" },
    learn = {
      { 21, "SONICBOOM" }, { 28, "STATIC_BURST" }, { 29, "SUPERSONIC" },
      { 35, "THUNDER_WAVE" }, { 41, "SWIFT" }, { 44, "THUNDERBOLT" }, { 47, "SCREECH" },
      { 54, "THUNDER" },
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
      { 21, "SONICBOOM" }, { 28, "STATIC_BURST" }, { 29, "SUPERSONIC" },
      { 38, "THUNDER_WAVE" }, { 46, "SWIFT" }, { 46, "THUNDERBOLT" }, { 54, "SCREECH" },
      { 56, "THUNDER" },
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
      { 7, "LEER" }, { 15, "FURY_ATTACK" }, { 20, "JETSTREAM" }, { 22, "WING_ATTACK" },
      { 23, "SWORDS_DANCE" }, { 26, "SCYTHE_RUSH" }, { 30, "RAZOR_WIND" },
      { 31, "AGILITY" }, { 34, "DRILL_PECK" }, { 39, "SLASH" }, { 56, "SKY_ATTACK" },
    },
    machines = {
      "RAZOR_WIND", "SWORDS_DANCE", "WHIRLWIND", "TOXIC", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "HYPER_BEAM", "RAGE", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE",
      "SWIFT", "SKULL_BASH", "SKY_ATTACK", "REST", "SUBSTITUTE", "SLASH", "THRASH",
      "WING_ATTACK", "JETSTREAM", "DRILL_PECK", "SCYTHE_RUSH", "CUT", "FLY",
    },
  },
  DODUO = {
    start = { "PECK", "TACKLE" },
    learn = {
      { 20, "GROWL" }, { 22, "DOUBLE_KICK" }, { 24, "FURY_ATTACK" },
      { 30, "DRILL_PECK" }, { 36, "RAGE" }, { 40, "TRI_ATTACK" }, { 40, "BODY_SLAM" },
      { 44, "AGILITY" }, { 56, "SKY_ATTACK" },
    },
    machines = {
      "WHIRLWIND", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "RAGE", "MIMIC", "DOUBLE_TEAM", "BIDE", "SWIFT", "SKULL_BASH", "SKY_ATTACK",
      "REST", "TRI_ATTACK", "SUBSTITUTE", "THRASH", "DRILL_PECK", "FLY",
    },
  },
  DODRIO = {
    start = { "PECK", "GROWL", "FURY_ATTACK", "TACKLE" },
    learn = {
      { 20, "GROWL" }, { 22, "DOUBLE_KICK" }, { 24, "FURY_ATTACK" },
      { 30, "DRILL_PECK" }, { 39, "RAGE" }, { 42, "BODY_SLAM" }, { 45, "TRI_ATTACK" },
      { 51, "AGILITY" }, { 58, "SKY_ATTACK" },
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
      { 40, "REST" }, { 45, "TAKE_DOWN" }, { 50, "ICE_BEAM" }, { 54, "HYDRO_PUMP" },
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
      { 44, "REST" }, { 50, "TAKE_DOWN" }, { 56, "ICE_BEAM" }, { 58, "BLIZZARD" },
      { 58, "HYDRO_PUMP" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "HORN_DRILL", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "BUBBLEBEAM", "WATER_GUN", "ICE_BEAM", "BLIZZARD", "HYPER_BEAM", "RAGE",
      "EARTHQUAKE", "FISSURE", "MIMIC", "DOUBLE_TEAM", "BIDE", "SWIFT", "SKULL_BASH",
      "REST", "SUBSTITUTE", "TREMOR", "HYDRO_PUMP", "HEADBUTT", "AURORA_BEAM",
      "TIDEBREAKER", "SURF", "STRENGTH",
    },
  },
  GRIMER = {
    start = { "POUND" },
    learn = {
      { 6, "SMOG" }, { 13, "DOUBLESLAP" }, { 30, "POISON_GAS" }, { 33, "MINIMIZE" },
      { 37, "SLUDGE" }, { 38, "MEGA_PUNCH" }, { 39, "GRIME_SLAM" }, { 42, "HARDEN" },
      { 48, "SCREECH" }, { 55, "ACID_ARMOR" },
    },
    machines = {
      "MEGA_PUNCH", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE", "MIMIC", "DOUBLE_TEAM", "BIDE",
      "METRONOME", "SELFDESTRUCT", "REST", "EXPLOSION", "SUBSTITUTE", "SLUDGE",
      "GRIME_SLAM",
    },
  },
  MUK = {
    start = { "POUND", "POISON_GAS" },
    learn = {
      { 6, "SMOG" }, { 13, "DOUBLESLAP" }, { 30, "POISON_GAS" }, { 33, "MINIMIZE" },
      { 37, "SLUDGE" }, { 38, "MEGA_PUNCH" }, { 41, "GRIME_SLAM" }, { 45, "HARDEN" },
      { 53, "SCREECH" }, { 60, "ACID_ARMOR" },
    },
    machines = {
      "MEGA_PUNCH", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "BUBBLEBEAM", "WATER_GUN", "ICE_BEAM", "BLIZZARD", "HYPER_BEAM", "SUBMISSION",
      "COUNTER", "SEISMIC_TOSS", "RAGE", "THUNDERBOLT", "THUNDER", "EARTHQUAKE",
      "FISSURE", "PSYCHIC_M", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "METRONOME",
      "SELFDESTRUCT", "FIRE_BLAST", "SWIFT", "SKULL_BASH", "REST", "THUNDER_WAVE",
      "PSYWAVE", "EXPLOSION", "SUBSTITUTE", "TREMOR", "SLUDGE", "HEADBUTT",
      "GRIME_SLAM",
    },
  },
  SHELLDER = {
    start = { "TACKLE", "WITHDRAW" },
    learn = {
      { 23, "CLAMP" }, { 30, "AURORA_BEAM" }, { 30, "HEADBUTT" }, { 39, "LEER" },
      { 50, "ICE_BEAM" },
    },
    machines = {
      "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "BUBBLEBEAM", "WATER_GUN",
      "ICE_BEAM", "BLIZZARD", "RAGE", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE",
      "SELFDESTRUCT", "SKULL_BASH", "REST", "EXPLOSION", "SUBSTITUTE", "HYDRO_PUMP",
      "LICK", "HEADBUTT", "THRASH", "AURORA_BEAM", "SURF",
    },
  },
  CLOYSTER = {
    start = { "WITHDRAW", "CLAMP", "AURORA_BEAM" },
    learn = { { 50, "SPIKE_CANNON" } },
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
      { 6, "SMOG" }, { 8, "ACID" }, { 27, "HYPNOSIS" }, { 30, "SLUDGE" },
      { 32, "HAUNT" }, { 35, "DREAM_EATER" },
    },
    machines = {
      "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "RAGE", "MEGA_DRAIN",
      "PSYCHIC_M", "TELEPORT", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE",
      "SELFDESTRUCT", "SWIFT", "DREAM_EATER", "REST", "THUNDER_WAVE", "PSYWAVE",
      "EXPLOSION", "SUBSTITUTE", "LICK", "HAUNT", "ABSORB", "SLUDGE", "CONFUSION",
      "PSYBEAM", "GRIME_SLAM",
    },
  },
  HAUNTER = {
    start = { "LICK", "CONFUSE_RAY", "NIGHT_SHADE" },
    learn = {
      { 6, "SMOG" }, { 8, "ACID" }, { 28, "DREAD_GAZE" }, { 29, "HYPNOSIS" },
      { 32, "SLUDGE" }, { 34, "HAUNT" }, { 38, "DREAM_EATER" },
    },
    machines = {
      "MEGA_PUNCH", "SWORDS_DANCE", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE", "MEGA_DRAIN",
      "PSYCHIC_M", "TELEPORT", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "METRONOME",
      "SELFDESTRUCT", "SWIFT", "SKULL_BASH", "DREAM_EATER", "REST", "THUNDER_WAVE",
      "PSYWAVE", "EXPLOSION", "SUBSTITUTE", "LICK", "DREAD_GAZE", "HAUNT", "ABSORB",
      "SLUDGE", "CONFUSION", "PSYBEAM", "SLASH", "THRASH", "GRIME_SLAM",
    },
  },
  GENGAR = {
    start = { "LICK", "CONFUSE_RAY", "NIGHT_SHADE" },
    learn = {
      { 8, "SMOG" }, { 10, "ACID" }, { 29, "HYPNOSIS" }, { 30, "DREAD_GAZE" },
      { 34, "SLUDGE" }, { 36, "HAUNT" }, { 38, "DREAM_EATER" },
    },
    machines = {
      "MEGA_PUNCH", "SWORDS_DANCE", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "BUBBLEBEAM", "WATER_GUN", "ICE_BEAM", "BLIZZARD", "HYPER_BEAM",
      "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE", "MEGA_DRAIN", "THUNDERBOLT",
      "THUNDER", "PSYCHIC_M", "TELEPORT", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE",
      "METRONOME", "SELFDESTRUCT", "FIRE_BLAST", "SWIFT", "SKULL_BASH", "DREAM_EATER",
      "REST", "THUNDER_WAVE", "PSYWAVE", "EXPLOSION", "SUBSTITUTE", "LICK",
      "DREAD_GAZE", "HAUNT", "ABSORB", "SLUDGE", "CONFUSION", "PSYBEAM", "SLASH",
      "THRASH", "GRIME_SLAM", "STRENGTH",
    },
  },
  ONIX = {
    start = { "TACKLE", "SCREECH" },
    learn = {
      { 14, "ROCK_THROW" }, { 15, "BIND" }, { 16, "TREMOR" }, { 25, "RAGE" },
      { 30, "BOULDER_BASH" }, { 33, "SLAM" }, { 34, "DIG" }, { 42, "ROCK_SLIDE" },
      { 43, "HARDEN" }, { 50, "EARTHQUAKE" },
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
      { 12, "DISABLE" }, { 14, "CONFUSION" }, { 28, "PSYBEAM" }, { 32, "PSYCHIC_M" },
      { 37, "MEDITATE" },
    },
    machines = {
      "MEGA_PUNCH", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE", "PSYCHIC_M", "TELEPORT",
      "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "METRONOME", "SWIFT", "DREAM_EATER",
      "REST", "THUNDER_WAVE", "PSYWAVE", "SUBSTITUTE", "CONFUSION", "PSYBEAM", "FLASH",
    },
  },
  HYPNO = {
    start = { "POUND", "HYPNOSIS", "DISABLE" },
    learn = {
      { 12, "DISABLE" }, { 14, "CONFUSION" }, { 30, "PSYBEAM" }, { 37, "PSYCHIC_M" },
      { 43, "MEDITATE" },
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
      { 10, "WATER_GUN" }, { 20, "VICEGRIP" }, { 30, "PINCER_SNAP" },
      { 35, "CRABHAMMER" }, { 36, "SLASH" }, { 40, "HARDEN" }, { 56, "GUILLOTINE" },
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
      { 10, "WATER_GUN" }, { 20, "VICEGRIP" }, { 32, "PINCER_SNAP" }, { 34, "STOMP" },
      { 38, "SLASH" }, { 42, "CRABHAMMER" }, { 49, "HARDEN" }, { 50, "TIDEBREAKER" },
      { 58, "GUILLOTINE" },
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
      { 17, "SONICBOOM" }, { 28, "STATIC_BURST" }, { 29, "LIGHT_SCREEN" },
      { 36, "SWIFT" }, { 40, "SELFDESTRUCT" }, { 43, "EXPLOSION" },
      { 44, "THUNDERBOLT" }, { 54, "THUNDER" },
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
      { 17, "SONICBOOM" }, { 28, "STATIC_BURST" }, { 29, "LIGHT_SCREEN" },
      { 40, "SWIFT" }, { 42, "SELFDESTRUCT" }, { 46, "THUNDERBOLT" },
      { 50, "EXPLOSION" }, { 56, "THUNDER" },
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
      { 4, "ABSORB" }, { 12, "CONFUSION" }, { 24, "MEGA_DRAIN" }, { 25, "REFLECT" },
      { 28, "LEECH_SEED" }, { 30, "PSYBEAM" }, { 32, "STUN_SPORE" },
      { 37, "POISONPOWDER" }, { 42, "SOLARBEAM" }, { 44, "PSYCHIC_M" },
      { 48, "SLEEP_POWDER" },
    },
    machines = {
      "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "RAGE", "MEGA_DRAIN",
      "SOLARBEAM", "PSYCHIC_M", "TELEPORT", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE",
      "EGG_BOMB", "SWIFT", "SKULL_BASH", "DREAM_EATER", "REST", "THUNDER_WAVE",
      "PSYWAVE", "SUBSTITUTE", "ABSORB", "CONFUSION", "PSYBEAM",
    },
  },
  EXEGGUTOR = {
    start = { "BARRAGE", "HYPNOSIS" },
    learn = { { 28, "STOMP" } },
    machines = {
      "SWORDS_DANCE", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "HYPER_BEAM", "RAGE", "MEGA_DRAIN", "SOLARBEAM", "EARTHQUAKE", "FISSURE",
      "PSYCHIC_M", "TELEPORT", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "EGG_BOMB",
      "SWIFT", "SKULL_BASH", "DREAM_EATER", "REST", "THUNDER_WAVE", "PSYWAVE",
      "TRI_ATTACK", "SUBSTITUTE", "TREMOR", "ABSORB", "CONFUSION", "PSYBEAM",
      "HEADBUTT", "STRENGTH",
    },
  },
  CUBONE = {
    start = { "BONE_CLUB", "GROWL" },
    learn = {
      { 16, "TREMOR" }, { 25, "LEER" }, { 30, "HEADBUTT" }, { 31, "FOCUS_ENERGY" },
      { 36, "DIG" }, { 38, "THRASH" }, { 43, "BONEMERANG" }, { 46, "RAGE" },
      { 50, "EARTHQUAKE" },
    },
    machines = {
      "MEGA_PUNCH", "SWORDS_DANCE", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE", "EARTHQUAKE",
      "FISSURE", "DIG", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "METRONOME",
      "SKULL_BASH", "REST", "SUBSTITUTE", "TREMOR", "HEADBUTT", "SLASH", "THRASH",
      "STRENGTH",
    },
  },
  MAROWAK = {
    start = { "BONE_CLUB", "GROWL", "LEER", "FOCUS_ENERGY" },
    learn = {
      { 16, "TREMOR" }, { 25, "LEER" }, { 32, "HEADBUTT" }, { 33, "FOCUS_ENERGY" },
      { 38, "DIG" }, { 41, "THRASH" }, { 48, "BONEMERANG" }, { 52, "EARTHQUAKE" },
      { 55, "RAGE" },
    },
    machines = {
      "MEGA_PUNCH", "SWORDS_DANCE", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "HYPER_BEAM", "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE",
      "EARTHQUAKE", "FISSURE", "DIG", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE",
      "METRONOME", "SKULL_BASH", "REST", "SUBSTITUTE", "TREMOR", "HEADBUTT", "SLASH",
      "THRASH", "STRENGTH",
    },
  },
  HITMONLEE = {
    start = { "DOUBLE_KICK", "MEDITATE", "LOW_KICK" },
    learn = {
      { 26, "KARATE_CHOP" }, { 28, "STOMP" }, { 33, "ROLLING_KICK" },
      { 38, "JUMP_KICK" }, { 42, "MANTIS_BLOW" }, { 43, "FOCUS_ENERGY" },
      { 46, "SUBMISSION" }, { 48, "HI_JUMP_KICK" }, { 53, "MEGA_KICK" },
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
      { 42, "MANTIS_BLOW" }, { 43, "THUNDERPUNCH" }, { 46, "SUBMISSION" },
      { 48, "MEGA_PUNCH" }, { 53, "COUNTER" },
    },
    machines = {
      "MEGA_PUNCH", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "HYPER_BEAM", "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE", "MIMIC",
      "DOUBLE_TEAM", "BIDE", "METRONOME", "SWIFT", "SKULL_BASH", "REST", "SUBSTITUTE",
      "THRASH", "FIRE_PUNCH", "ICE_PUNCH", "THUNDERPUNCH", "STRENGTH",
    },
  },
  LICKITUNG = {
    start = { "WRAP", "TACKLE" },
    learn = {
      { 7, "STOMP" }, { 24, "SWIFT" }, { 26, "DOUBLE_KICK" }, { 30, "HEADBUTT" },
      { 31, "SLAM" }, { 40, "BODY_SLAM" },
    },
    machines = {
      "MEGA_PUNCH", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "BUBBLEBEAM", "WATER_GUN", "ICE_BEAM", "BLIZZARD", "HYPER_BEAM", "SUBMISSION",
      "COUNTER", "SEISMIC_TOSS", "RAGE", "THUNDERBOLT", "THUNDER", "EARTHQUAKE",
      "FISSURE", "PSYCHIC_M", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "METRONOME",
      "FIRE_BLAST", "SWIFT", "SKULL_BASH", "REST", "THUNDER_WAVE", "PSYWAVE",
      "SUBSTITUTE", "TREMOR", "LICK", "HEADBUTT", "CUT", "SURF", "STRENGTH",
    },
  },
  KOFFING = {
    start = { "TACKLE", "SMOG" },
    learn = {
      { 8, "ACID" }, { 32, "SLUDGE" }, { 37, "SMOKESCREEN" }, { 40, "SELFDESTRUCT" },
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
      { 8, "ACID" }, { 32, "SLUDGE" }, { 39, "SMOKESCREEN" }, { 43, "SELFDESTRUCT" },
      { 49, "HAZE" }, { 53, "EXPLOSION" },
    },
    machines = {
      "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "BUBBLEBEAM", "WATER_GUN",
      "ICE_BEAM", "BLIZZARD", "HYPER_BEAM", "RAGE", "THUNDERBOLT", "THUNDER",
      "PSYCHIC_M", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "SELFDESTRUCT",
      "FIRE_BLAST", "SWIFT", "SKULL_BASH", "REST", "THUNDER_WAVE", "PSYWAVE",
      "EXPLOSION", "SUBSTITUTE", "SLUDGE",
    },
  },
  RHYHORN = {
    start = { "HORN_ATTACK", "ROCK_THROW" },
    learn = {
      { 16, "TREMOR" }, { 30, "STOMP" }, { 30, "BOULDER_BASH" }, { 34, "DIG" },
      { 35, "TAIL_WHIP" }, { 40, "FURY_ATTACK" }, { 42, "ROCK_SLIDE" }, { 50, "LEER" },
      { 52, "EARTHQUAKE" }, { 55, "TAKE_DOWN" }, { 56, "HORN_DRILL" },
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
      { 16, "TREMOR" }, { 30, "STOMP" }, { 30, "BOULDER_BASH" }, { 34, "DIG" },
      { 35, "TAIL_WHIP" }, { 40, "FURY_ATTACK" }, { 42, "ROCK_SLIDE" },
      { 54, "EARTHQUAKE" }, { 55, "LEER" }, { 58, "HORN_DRILL" }, { 64, "TAKE_DOWN" },
    },
    machines = {
      "MEGA_PUNCH", "SWORDS_DANCE", "MEGA_KICK", "TOXIC", "HORN_DRILL", "BODY_SLAM",
      "TAKE_DOWN", "DOUBLE_EDGE", "BUBBLEBEAM", "WATER_GUN", "ICE_BEAM", "BLIZZARD",
      "HYPER_BEAM", "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE", "THUNDERBOLT",
      "THUNDER", "EARTHQUAKE", "FISSURE", "DIG", "PSYCHIC_M", "MIMIC", "DOUBLE_TEAM",
      "REFLECT", "BIDE", "METRONOME", "FIRE_BLAST", "SWIFT", "SKULL_BASH", "REST",
      "THUNDER_WAVE", "PSYWAVE", "ROCK_SLIDE", "SUBSTITUTE", "TREMOR", "ROCK_THROW",
      "BOULDER_BASH", "HEADBUTT", "SLASH", "THRASH", "SURF", "STRENGTH",
    },
  },
  CHANSEY = {
    start = { "POUND", "DOUBLESLAP" },
    learn = {
      { 22, "SWIFT" }, { 24, "SING" }, { 30, "GROWL" }, { 36, "EGG_BOMB" },
      { 38, "MINIMIZE" }, { 44, "DEFENSE_CURL" }, { 54, "DOUBLE_EDGE" },
    },
    machines = {
      "MEGA_PUNCH", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "BUBBLEBEAM", "WATER_GUN", "ICE_BEAM", "BLIZZARD", "HYPER_BEAM", "SUBMISSION",
      "COUNTER", "SEISMIC_TOSS", "RAGE", "THUNDERBOLT", "THUNDER", "PSYCHIC_M",
      "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "METRONOME", "EGG_BOMB", "FIRE_BLAST",
      "SWIFT", "SKULL_BASH", "SOFTBOILED", "REST", "THUNDER_WAVE", "PSYWAVE",
      "SUBSTITUTE", "STRENGTH", "FLASH",
    },
  },
  TANGELA = {
    start = { "CONSTRICT", "BIND", "ABSORB" },
    learn = {
      { 24, "MEGA_DRAIN" }, { 32, "POISONPOWDER" }, { 36, "STUN_SPORE" },
      { 39, "SLEEP_POWDER" }, { 45, "SLAM" }, { 46, "SOLARBEAM" }, { 49, "GROWTH" },
    },
    machines = {
      "TOXIC", "TAKE_DOWN", "DOUBLE_EDGE", "HYPER_BEAM", "RAGE", "MEGA_DRAIN",
      "SOLARBEAM", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "REST", "SUBSTITUTE",
      "ABSORB", "CUT",
    },
  },
  KANGASKHAN = {
    start = { "COMET_PUNCH", "RAGE", "TACKLE" },
    learn = {
      { 24, "DOUBLE_KICK" }, { 26, "BITE" }, { 30, "HEADBUTT" }, { 31, "TAIL_WHIP" },
      { 36, "MEGA_PUNCH" }, { 40, "BODY_SLAM" }, { 41, "LEER" }, { 46, "DIZZY_PUNCH" },
    },
    machines = {
      "MEGA_PUNCH", "SWORDS_DANCE", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "BUBBLEBEAM", "WATER_GUN", "ICE_BEAM", "BLIZZARD", "HYPER_BEAM",
      "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE", "THUNDERBOLT", "THUNDER",
      "EARTHQUAKE", "FISSURE", "PSYCHIC_M", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE",
      "METRONOME", "FIRE_BLAST", "SWIFT", "SKULL_BASH", "REST", "THUNDER_WAVE",
      "PSYWAVE", "ROCK_SLIDE", "SUBSTITUTE", "TREMOR", "ROCK_THROW", "BOULDER_BASH",
      "HEADBUTT", "SLASH", "THRASH", "SURF", "STRENGTH",
    },
  },
  HORSEA = {
    start = { "BUBBLE" },
    learn = {
      { 10, "WATER_GUN" }, { 19, "SMOKESCREEN" }, { 24, "LEER" }, { 26, "DRAGON_RAGE" },
      { 28, "BUBBLEBEAM" }, { 37, "AGILITY" }, { 40, "ICE_BEAM" }, { 45, "HYDRO_PUMP" },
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
      { 10, "WATER_GUN" }, { 19, "SMOKESCREEN" }, { 24, "LEER" }, { 26, "DRAGON_RAGE" },
      { 28, "BUBBLEBEAM" }, { 41, "AGILITY" }, { 42, "ICE_BEAM" }, { 48, "CYCLONE" },
      { 50, "WYRM_BREATH" }, { 52, "HYDRO_PUMP" },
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
      { 24, "BUBBLEBEAM" }, { 24, "HORN_ATTACK" }, { 30, "FURY_ATTACK" },
      { 37, "WATERFALL" }, { 54, "AGILITY" }, { 56, "HORN_DRILL" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "HORN_DRILL", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "BUBBLEBEAM", "WATER_GUN", "ICE_BEAM", "BLIZZARD", "RAGE", "MIMIC",
      "DOUBLE_TEAM", "BIDE", "SWIFT", "SKULL_BASH", "REST", "SUBSTITUTE", "HYDRO_PUMP",
      "HEADBUTT", "THRASH", "AURORA_BEAM", "WATERFALL", "SURF",
    },
  },
  SEAKING = {
    start = { "PECK", "TAIL_WHIP" },
    learn = {
      { 24, "BUBBLEBEAM" }, { 24, "HORN_ATTACK" }, { 30, "FURY_ATTACK" },
      { 39, "WATERFALL" }, { 54, "AGILITY" }, { 58, "HORN_DRILL" },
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
      { 17, "WATER_GUN" }, { 22, "HARDEN" }, { 26, "BUBBLEBEAM" }, { 27, "RECOVER" },
      { 32, "SWIFT" }, { 36, "DREAM_EATER" }, { 37, "MINIMIZE" }, { 42, "LIGHT_SCREEN" },
      { 47, "HYDRO_PUMP" },
    },
    machines = {
      "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "BUBBLEBEAM", "WATER_GUN",
      "ICE_BEAM", "BLIZZARD", "RAGE", "THUNDERBOLT", "THUNDER", "PSYCHIC_M",
      "TELEPORT", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "FIRE_BLAST", "SWIFT",
      "SKULL_BASH", "SOFTBOILED", "DREAM_EATER", "REST", "THUNDER_WAVE", "PSYWAVE",
      "SUBSTITUTE", "HYDRO_PUMP", "CONFUSION", "PSYBEAM", "HEADBUTT", "AURORA_BEAM",
      "SURF", "FLASH",
    },
  },
  STARMIE = {
    start = { "TACKLE", "WATER_GUN", "HARDEN" },
    learn = {
      { 32, "CONFUSION" }, { 34, "PSYBEAM" }, { 46, "PSYCHIC_M" },
    },
    machines = {
      "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "BUBBLEBEAM", "WATER_GUN",
      "ICE_BEAM", "BLIZZARD", "HYPER_BEAM", "RAGE", "THUNDERBOLT", "THUNDER",
      "PSYCHIC_M", "TELEPORT", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "FIRE_BLAST",
      "SWIFT", "SKULL_BASH", "SOFTBOILED", "DREAM_EATER", "REST", "THUNDER_WAVE",
      "PSYWAVE", "SUBSTITUTE", "HYDRO_PUMP", "THUNDERSHOCK", "STATIC_BURST",
      "CONFUSION", "PSYBEAM", "HEADBUTT", "AURORA_BEAM", "SURF", "FLASH",
    },
  },
  MR_MIME = {
    start = { "CONFUSION", "BARRIER" },
    learn = {
      { 15, "CONFUSION" }, { 23, "LIGHT_SCREEN" }, { 28, "PSYBEAM" },
      { 31, "DOUBLESLAP" }, { 39, "MEDITATE" }, { 44, "PSYCHIC_M" },
      { 47, "SUBSTITUTE" },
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
      { 17, "LEER" }, { 20, "FOCUS_ENERGY" }, { 22, "WING_ATTACK" },
      { 24, "DOUBLE_TEAM" }, { 26, "SCYTHE_RUSH" }, { 29, "SLASH" },
      { 35, "SWORDS_DANCE" }, { 42, "AGILITY" }, { 43, "MANTIS_BLOW" },
      { 56, "SKY_ATTACK" },
    },
    machines = {
      "RAZOR_WIND", "SWORDS_DANCE", "WHIRLWIND", "TOXIC", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "HYPER_BEAM", "RAGE", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE",
      "SWIFT", "SKULL_BASH", "SKY_ATTACK", "REST", "SUBSTITUTE", "SLASH", "THRASH",
      "WING_ATTACK", "JETSTREAM", "SCYTHE_RUSH", "CUT",
    },
  },
  JYNX = {
    start = { "POUND", "LOVELY_KISS" },
    learn = {
      { 12, "CONFUSION" }, { 18, "LICK" }, { 23, "DOUBLESLAP" }, { 28, "AURORA_BEAM" },
      { 30, "PSYBEAM" }, { 31, "ICE_PUNCH" }, { 39, "BODY_SLAM" }, { 42, "ICE_BEAM" },
      { 44, "PSYCHIC_M" }, { 58, "BLIZZARD" },
    },
    machines = {
      "MEGA_PUNCH", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "ICE_BEAM", "BLIZZARD", "HYPER_BEAM", "SUBMISSION", "COUNTER", "SEISMIC_TOSS",
      "RAGE", "PSYCHIC_M", "TELEPORT", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE",
      "METRONOME", "SWIFT", "DREAM_EATER", "REST", "THUNDER_WAVE", "PSYWAVE",
      "SUBSTITUTE", "LICK", "CONFUSION", "PSYBEAM", "AURORA_BEAM", "ICE_PUNCH",
    },
  },
  ELECTABUZZ = {
    start = { "QUICK_ATTACK", "LEER", "THUNDERSHOCK" },
    learn = {
      { 22, "BITE" }, { 28, "STATIC_BURST" }, { 36, "MEGA_PUNCH" }, { 37, "SCREECH" },
      { 42, "THUNDERPUNCH" }, { 44, "THUNDERBOLT" }, { 49, "LIGHT_SCREEN" },
      { 54, "THUNDER" },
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
      { 18, "FIRE_SPIN" }, { 36, "LEER" }, { 38, "SLASH" }, { 41, "BOILOVER" },
      { 43, "FIRE_PUNCH" }, { 48, "SMOKESCREEN" }, { 52, "SMOG" },
      { 55, "FLAMETHROWER" },
    },
    machines = {
      "MEGA_PUNCH", "SWORDS_DANCE", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "HYPER_BEAM", "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE",
      "MIMIC", "DOUBLE_TEAM", "BIDE", "METRONOME", "FIRE_BLAST", "SKULL_BASH", "REST",
      "SUBSTITUTE", "EMBER", "FLAMETHROWER", "SLASH", "THRASH", "FIRE_PUNCH",
      "STRENGTH",
    },
  },
  PINSIR = {
    start = { "VICEGRIP" },
    learn = {
      { 25, "SEISMIC_TOSS" }, { 30, "PINCER_SNAP" }, { 36, "FOCUS_ENERGY" },
      { 42, "MANTIS_BLOW" }, { 43, "HARDEN" }, { 49, "SLASH" }, { 54, "SWORDS_DANCE" },
      { 56, "GUILLOTINE" },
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
      { 21, "STOMP" }, { 22, "DOUBLE_KICK" }, { 28, "TAIL_WHIP" }, { 32, "HEADBUTT" },
      { 35, "LEER" }, { 40, "BODY_SLAM" }, { 44, "RAGE" }, { 51, "TAKE_DOWN" },
    },
    machines = {
      "SWORDS_DANCE", "MEGA_KICK", "TOXIC", "HORN_DRILL", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "BUBBLEBEAM", "WATER_GUN", "ICE_BEAM", "BLIZZARD", "HYPER_BEAM",
      "RAGE", "THUNDERBOLT", "THUNDER", "EARTHQUAKE", "FISSURE", "PSYCHIC_M", "MIMIC",
      "DOUBLE_TEAM", "REFLECT", "BIDE", "FIRE_BLAST", "SWIFT", "SKULL_BASH", "REST",
      "THUNDER_WAVE", "PSYWAVE", "SUBSTITUTE", "TREMOR", "HEADBUTT", "THRASH",
      "STRENGTH",
    },
  },
  MAGIKARP = {
    start = { "SPLASH" },
    learn = { { 15, "TACKLE" } },
    machines = {
      "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "BUBBLEBEAM", "WATER_GUN",
      "RAGE", "MIMIC", "DOUBLE_TEAM", "BIDE", "REST", "SUBSTITUTE", "HYDRO_PUMP",
    },
  },
  GYARADOS = {
    start = { "BITE", "DRAGON_RAGE", "LEER", "HYDRO_PUMP" },
    learn = {
      { 15, "TACKLE" }, { 20, "BITE" }, { 25, "DRAGON_RAGE" }, { 32, "LEER" },
      { 39, "TIDEBREAKER" }, { 40, "BODY_SLAM" }, { 41, "HYDRO_PUMP" },
      { 46, "CYCLONE" }, { 52, "HYPER_BEAM" }, { 54, "WYRM_WRATH" },
    },
    machines = {
      "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "BUBBLEBEAM", "WATER_GUN",
      "ICE_BEAM", "BLIZZARD", "HYPER_BEAM", "RAGE", "DRAGON_RAGE", "THUNDERBOLT",
      "THUNDER", "EARTHQUAKE", "FISSURE", "PSYCHIC_M", "MIMIC", "DOUBLE_TEAM",
      "REFLECT", "BIDE", "FIRE_BLAST", "SWIFT", "SKULL_BASH", "REST", "THUNDER_WAVE",
      "PSYWAVE", "SUBSTITUTE", "TREMOR", "HYDRO_PUMP", "WYRM_WRATH", "WYRM_BREATH",
      "HEADBUTT", "THRASH", "AURORA_BEAM", "TIDEBREAKER", "SURF", "STRENGTH",
    },
  },
  LAPRAS = {
    start = { "WATER_GUN", "GROWL", "BUBBLE" },
    learn = {
      { 16, "SING" }, { 20, "MIST" }, { 24, "BUBBLEBEAM" }, { 25, "BODY_SLAM" },
      { 28, "AURORA_BEAM" }, { 31, "CONFUSE_RAY" }, { 38, "ICE_BEAM" },
      { 46, "HYDRO_PUMP" }, { 54, "BLIZZARD" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "HORN_DRILL", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "BUBBLEBEAM", "WATER_GUN", "ICE_BEAM", "BLIZZARD", "HYPER_BEAM", "RAGE",
      "THUNDERBOLT", "THUNDER", "EARTHQUAKE", "FISSURE", "PSYCHIC_M", "TELEPORT",
      "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "FIRE_BLAST", "SWIFT", "SKULL_BASH",
      "DREAM_EATER", "REST", "THUNDER_WAVE", "PSYWAVE", "SUBSTITUTE", "TREMOR",
      "HYDRO_PUMP", "CONFUSION", "PSYBEAM", "HEADBUTT", "AURORA_BEAM", "TIDEBREAKER",
      "SURF", "STRENGTH",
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
      { 24, "SWIFT" }, { 27, "QUICK_ATTACK" }, { 31, "TAIL_WHIP" }, { 37, "BITE" },
      { 40, "BODY_SLAM" }, { 45, "TAKE_DOWN" },
    },
    machines = {
      "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "RAGE", "MIMIC", "DOUBLE_TEAM",
      "BIDE", "SWIFT", "REST", "SUBSTITUTE",
    },
  },
  VAPOREON = {
    start = { "TACKLE", "SAND_ATTACK", "QUICK_ATTACK", "WATER_GUN" },
    learn = {
      { 27, "QUICK_ATTACK" }, { 31, "WATER_GUN" }, { 33, "BUBBLEBEAM" },
      { 37, "TAIL_WHIP" }, { 40, "BITE" }, { 42, "ACID_ARMOR" }, { 44, "HAZE" },
      { 46, "TAKE_DOWN" }, { 48, "MIST" }, { 54, "HYDRO_PUMP" },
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
      { 24, "BITE" }, { 27, "QUICK_ATTACK" }, { 35, "STATIC_BURST" },
      { 37, "TAIL_WHIP" }, { 40, "THUNDER_WAVE" }, { 42, "DOUBLE_KICK" },
      { 44, "AGILITY" }, { 44, "TAKE_DOWN" }, { 48, "PIN_MISSILE" },
      { 48, "THUNDERBOLT" }, { 54, "THUNDER" },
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
      { 27, "QUICK_ATTACK" }, { 31, "FIRE_SPIN" }, { 37, "TAIL_WHIP" },
      { 38, "CINDER_RUSH" }, { 40, "BOILOVER" }, { 40, "BITE" }, { 42, "LEER" },
      { 46, "TAKE_DOWN" }, { 48, "RAGE" }, { 54, "FLAMETHROWER" },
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
      { 12, "CONFUSION" }, { 22, "SWIFT" }, { 23, "PSYBEAM" }, { 28, "RECOVER" },
      { 35, "AGILITY" }, { 42, "TRI_ATTACK" },
    },
    machines = {
      "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "BUBBLEBEAM", "WATER_GUN",
      "ICE_BEAM", "BLIZZARD", "HYPER_BEAM", "RAGE", "THUNDERBOLT", "THUNDER",
      "PSYCHIC_M", "TELEPORT", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "FIRE_BLAST",
      "SWIFT", "SKULL_BASH", "SOFTBOILED", "REST", "THUNDER_WAVE", "PSYWAVE",
      "TRI_ATTACK", "SUBSTITUTE", "CONFUSION", "PSYBEAM", "HEADBUTT", "FLASH",
    },
  },
  OMANYTE = {
    start = { "WATER_GUN", "WITHDRAW", "BUBBLE" },
    learn = {
      { 24, "BUBBLEBEAM" }, { 30, "BOULDER_BASH" }, { 39, "LEER" }, { 53, "HYDRO_PUMP" },
    },
    machines = {
      "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "BUBBLEBEAM", "WATER_GUN",
      "ICE_BEAM", "BLIZZARD", "RAGE", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE",
      "SKULL_BASH", "REST", "ROCK_SLIDE", "SUBSTITUTE", "ROCK_THROW", "BOULDER_BASH",
      "HYDRO_PUMP", "HEADBUTT", "AURORA_BEAM", "SURF",
    },
  },
  OMASTAR = {
    start = { "WATER_GUN", "WITHDRAW", "BUBBLE" },
    learn = {
      { 24, "BUBBLEBEAM" }, { 30, "BOULDER_BASH" }, { 39, "LEER" },
      { 44, "SPIKE_CANNON" }, { 55, "HYDRO_PUMP" },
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
      { 12, "ROCK_THROW" }, { 16, "LEECH_LIFE" }, { 30, "BOULDER_BASH" },
      { 34, "ABSORB" }, { 39, "SLASH" }, { 42, "ROCK_SLIDE" }, { 44, "LEER" },
      { 49, "HYDRO_PUMP" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "BUBBLEBEAM",
      "WATER_GUN", "ICE_BEAM", "BLIZZARD", "RAGE", "MEGA_DRAIN", "MIMIC",
      "DOUBLE_TEAM", "REFLECT", "BIDE", "SKULL_BASH", "REST", "ROCK_SLIDE",
      "SUBSTITUTE", "ROCK_THROW", "BOULDER_BASH", "HYDRO_PUMP", "ABSORB", "HEADBUTT",
      "SLASH", "AURORA_BEAM", "SURF",
    },
  },
  KABUTOPS = {
    start = { "SCRATCH", "HARDEN", "ABSORB" },
    learn = {
      { 12, "ROCK_THROW" }, { 16, "LEECH_LIFE" }, { 30, "BOULDER_BASH" },
      { 34, "ABSORB" }, { 39, "SLASH" }, { 41, "WATERFALL" }, { 42, "SCYTHE_RUSH" },
      { 44, "ROCK_SLIDE" }, { 46, "LEER" }, { 53, "HYDRO_PUMP" },
    },
    machines = {
      "RAZOR_WIND", "SWORDS_DANCE", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "BUBBLEBEAM", "WATER_GUN", "ICE_BEAM", "BLIZZARD", "HYPER_BEAM", "RAGE",
      "MEGA_DRAIN", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "SWIFT", "SKULL_BASH",
      "REST", "ROCK_SLIDE", "SUBSTITUTE", "ROCK_THROW", "BOULDER_BASH", "HYDRO_PUMP",
      "ABSORB", "HEADBUTT", "SLASH", "THRASH", "AURORA_BEAM", "SCYTHE_RUSH",
      "WATERFALL", "SURF",
    },
  },
  AERODACTYL = {
    start = { "WING_ATTACK", "AGILITY", "ROCK_THROW" },
    learn = {
      { 30, "BOULDER_BASH" }, { 33, "SUPERSONIC" }, { 38, "BITE" }, { 42, "ROCK_SLIDE" },
      { 45, "TAKE_DOWN" }, { 52, "WYRM_WRATH" }, { 54, "HYPER_BEAM" },
      { 56, "SKY_ATTACK" },
    },
    machines = {
      "RAZOR_WIND", "SWORDS_DANCE", "WHIRLWIND", "TOXIC", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "HYPER_BEAM", "RAGE", "DRAGON_RAGE", "MIMIC", "DOUBLE_TEAM",
      "REFLECT", "BIDE", "SWIFT", "SKULL_BASH", "SKY_ATTACK", "REST", "ROCK_SLIDE",
      "SUBSTITUTE", "ROCK_THROW", "BOULDER_BASH", "WYRM_WRATH", "WYRM_BREATH",
      "HEADBUTT", "SLASH", "THRASH", "WING_ATTACK", "JETSTREAM", "FLY",
    },
  },
  SNORLAX = {
    start = { "HEADBUTT", "AMNESIA", "REST", "TACKLE" },
    learn = {
      { 12, "ROCK_THROW" }, { 35, "BODY_SLAM" }, { 48, "DOUBLE_EDGE" },
      { 56, "HYPER_BEAM" },
    },
    machines = {
      "MEGA_PUNCH", "SWORDS_DANCE", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "BUBBLEBEAM", "WATER_GUN", "ICE_BEAM", "BLIZZARD", "HYPER_BEAM",
      "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE", "THUNDERBOLT", "THUNDER",
      "EARTHQUAKE", "FISSURE", "PSYCHIC_M", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE",
      "METRONOME", "FIRE_BLAST", "SWIFT", "SKULL_BASH", "REST", "THUNDER_WAVE",
      "PSYWAVE", "ROCK_SLIDE", "SUBSTITUTE", "TREMOR", "ROCK_THROW", "BOULDER_BASH",
      "HEADBUTT", "SLASH", "SURF", "STRENGTH",
    },
  },
  ARTICUNO = {
    start = { "PECK", "ICE_BEAM", "GUST" },
    learn = {
      { 8, "QUICK_ATTACK" }, { 20, "JETSTREAM" }, { 28, "AURORA_BEAM" },
      { 36, "RAZOR_WIND" }, { 51, "BLIZZARD" }, { 55, "AGILITY" }, { 60, "MIST" },
    },
    machines = {
      "RAZOR_WIND", "WHIRLWIND", "TOXIC", "TAKE_DOWN", "DOUBLE_EDGE", "ICE_BEAM",
      "BLIZZARD", "HYPER_BEAM", "RAGE", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE",
      "SWIFT", "SKULL_BASH", "SKY_ATTACK", "REST", "SUBSTITUTE", "WING_ATTACK",
      "JETSTREAM", "DRILL_PECK", "AURORA_BEAM", "FLY",
    },
  },
  ZAPDOS = {
    start = { "THUNDERSHOCK", "DRILL_PECK", "GUST" },
    learn = {
      { 13, "SONICBOOM" }, { 20, "JETSTREAM" }, { 28, "STATIC_BURST" },
      { 36, "RAZOR_WIND" }, { 44, "THUNDERBOLT" }, { 51, "THUNDER" }, { 55, "AGILITY" },
      { 60, "LIGHT_SCREEN" },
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
    start = { "PECK", "FIRE_SPIN", "GUST" },
    learn = {
      { 7, "EMBER" }, { 20, "JETSTREAM" }, { 36, "RAZOR_WIND" }, { 40, "FLAMETHROWER" },
      { 41, "BOILOVER" }, { 51, "LEER" }, { 54, "FIRE_BLAST" }, { 55, "AGILITY" },
      { 60, "SKY_ATTACK" },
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
      { 10, "THUNDER_WAVE" }, { 20, "AGILITY" }, { 24, "DRAGON_RAGE" }, { 30, "SLAM" },
      { 40, "BODY_SLAM" }, { 41, "BOILOVER" }, { 44, "WYRM_BREATH" }, { 46, "CYCLONE" },
    },
    machines = {
      "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "BUBBLEBEAM", "WATER_GUN",
      "ICE_BEAM", "BLIZZARD", "RAGE", "DRAGON_RAGE", "THUNDERBOLT", "THUNDER",
      "PSYCHIC_M", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "FIRE_BLAST", "SWIFT",
      "REST", "THUNDER_WAVE", "PSYWAVE", "SUBSTITUTE", "HYDRO_PUMP", "THUNDERSHOCK",
      "STATIC_BURST", "EMBER", "FLAMETHROWER", "WYRM_BREATH", "AURORA_BEAM",
      "CINDER_RUSH", "SURF",
    },
  },
  DRAGONAIR = {
    start = { "WRAP", "LEER", "THUNDER_WAVE" },
    learn = {
      { 10, "THUNDER_WAVE" }, { 20, "AGILITY" }, { 24, "DRAGON_RAGE" }, { 35, "SLAM" },
      { 42, "BODY_SLAM" }, { 43, "BOILOVER" }, { 46, "WYRM_BREATH" }, { 48, "CYCLONE" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "HORN_DRILL", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "BUBBLEBEAM", "WATER_GUN", "ICE_BEAM", "BLIZZARD", "RAGE", "DRAGON_RAGE",
      "THUNDERBOLT", "THUNDER", "PSYCHIC_M", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE",
      "FIRE_BLAST", "SWIFT", "SKULL_BASH", "REST", "THUNDER_WAVE", "PSYWAVE",
      "SUBSTITUTE", "HYDRO_PUMP", "THUNDERSHOCK", "STATIC_BURST", "EMBER",
      "FLAMETHROWER", "WYRM_BREATH", "HEADBUTT", "AURORA_BEAM", "CINDER_RUSH", "SURF",
    },
  },
  DRAGONITE = {
    start = { "WRAP", "LEER", "THUNDER_WAVE", "AGILITY" },
    learn = {
      { 10, "THUNDER_WAVE" }, { 20, "AGILITY" }, { 24, "DRAGON_RAGE" }, { 35, "SLAM" },
      { 42, "BODY_SLAM" }, { 43, "BOILOVER" }, { 46, "WYRM_BREATH" }, { 48, "CYCLONE" },
      { 56, "WYRM_WRATH" }, { 58, "WATERFALL" }, { 60, "TIDEBREAKER" },
      { 60, "HYPER_BEAM" }, { 62, "SKY_ATTACK" },
    },
    machines = {
      "MEGA_PUNCH", "RAZOR_WIND", "SWORDS_DANCE", "WHIRLWIND", "MEGA_KICK", "TOXIC",
      "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "BUBBLEBEAM", "WATER_GUN", "ICE_BEAM",
      "BLIZZARD", "HYPER_BEAM", "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE",
      "DRAGON_RAGE", "THUNDERBOLT", "THUNDER", "EARTHQUAKE", "FISSURE", "PSYCHIC_M",
      "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "METRONOME", "FIRE_BLAST", "SWIFT",
      "SKULL_BASH", "SKY_ATTACK", "REST", "THUNDER_WAVE", "PSYWAVE", "SUBSTITUTE",
      "TREMOR", "HYDRO_PUMP", "THUNDERSHOCK", "STATIC_BURST", "EMBER", "FLAMETHROWER",
      "WYRM_WRATH", "WYRM_BREATH", "HEADBUTT", "SLASH", "THRASH", "WING_ATTACK",
      "JETSTREAM", "AURORA_BEAM", "FIRE_PUNCH", "ICE_PUNCH", "THUNDERPUNCH",
      "WATERFALL", "CINDER_RUSH", "TIDEBREAKER", "SURF", "STRENGTH",
    },
  },
  MEWTWO = {
    start = { "CONFUSION", "DISABLE", "SWIFT", "PSYCHIC_M" },
    learn = {
      { 26, "DREAD_GAZE" }, { 28, "PSYBEAM" }, { 63, "BARRIER" }, { 66, "PSYCHIC_M" },
      { 70, "RECOVER" }, { 81, "AMNESIA" },
    },
    machines = {
      "MEGA_PUNCH", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "BUBBLEBEAM", "WATER_GUN", "ICE_BEAM", "BLIZZARD", "HYPER_BEAM", "SUBMISSION",
      "COUNTER", "SEISMIC_TOSS", "RAGE", "THUNDERBOLT", "THUNDER", "EARTHQUAKE",
      "FISSURE", "PSYCHIC_M", "TELEPORT", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE",
      "METRONOME", "FIRE_BLAST", "SWIFT", "SKULL_BASH", "SOFTBOILED", "DREAM_EATER",
      "REST", "THUNDER_WAVE", "PSYWAVE", "SUBSTITUTE", "TREMOR", "DREAD_GAZE",
      "CONFUSION", "PSYBEAM", "HEADBUTT", "THRASH", "STRENGTH", "FLASH",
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
