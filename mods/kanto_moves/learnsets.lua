-- What each Pokemon learns.  "start" is known from the first level, "learn" is
-- { level, move }, and "machines" are the TMs and HMs it can use.
return {
  BULBASAUR = {
    start = { "TACKLE", "GROWL" },
    learn = {
      { 4, "ABSORB" }, { 7, "LEECH_SEED" }, { 9, "ACID" }, { 11, "VINE_WHIP" },
      { 20, "POISONPOWDER" }, { 24, "MEGA_DRAIN" }, { 28, "RAZOR_LEAF" },
      { 30, "SLUDGE" }, { 34, "GROWTH" }, { 41, "SLEEP_POWDER" }, { 46, "SOLARBEAM" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "TAKE_DOWN", "DOUBLE_EDGE", "RAGE", "MEGA_DRAIN",
      "SOLARBEAM", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "REST", "SUBSTITUTE",
      "ABSORB", "SLUDGE", "CUT",
    },
  },
  IVYSAUR = {
    start = { "TACKLE", "GROWL" },
    learn = {
      { 4, "ABSORB" }, { 7, "LEECH_SEED" }, { 9, "ACID" }, { 11, "VINE_WHIP" },
      { 22, "POISONPOWDER" }, { 26, "MEGA_DRAIN" }, { 30, "RAZOR_LEAF" },
      { 32, "SLUDGE" }, { 36, "GROWTH" }, { 43, "SLEEP_POWDER" }, { 48, "SOLARBEAM" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "TAKE_DOWN", "DOUBLE_EDGE", "RAGE", "MEGA_DRAIN",
      "SOLARBEAM", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "REST", "SUBSTITUTE",
      "ABSORB", "SLUDGE", "CUT",
    },
  },
  VENUSAUR = {
    start = { "TACKLE", "GROWL" },
    learn = {
      { 4, "ABSORB" }, { 7, "LEECH_SEED" }, { 9, "ACID" }, { 11, "VINE_WHIP" },
      { 22, "POISONPOWDER" }, { 26, "MEGA_DRAIN" }, { 30, "RAZOR_LEAF" },
      { 32, "SLUDGE" }, { 38, "GROWTH" }, { 45, "SLEEP_POWDER" }, { 50, "SOLARBEAM" },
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
      { 7, "EMBER" }, { 15, "LEER" }, { 18, "FIRE_SPIN" }, { 24, "DRAGON_RAGE" },
      { 34, "FIRE_PUNCH" }, { 36, "SLASH" }, { 40, "FLAMETHROWER" },
      { 41, "BOILOVER" }, { 54, "FIRE_BLAST" },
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
    start = { "SCRATCH", "GROWL" },
    learn = {
      { 7, "EMBER" }, { 15, "LEER" }, { 17, "RAGE" }, { 20, "FIRE_SPIN" },
      { 26, "DRAGON_RAGE" }, { 36, "FIRE_PUNCH" }, { 38, "SLASH" },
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
    start = { "SCRATCH", "GROWL" },
    learn = {
      { 7, "EMBER" }, { 15, "LEER" }, { 17, "RAGE" }, { 20, "FIRE_SPIN" },
      { 26, "DRAGON_RAGE" }, { 36, "FIRE_PUNCH" }, { 38, "RAZOR_WIND" },
      { 40, "SLASH" }, { 42, "BOILOVER" }, { 44, "FLAMETHROWER" },
      { 52, "WYRM_BREATH" }, { 56, "WYRM_WRATH" }, { 58, "SKY_ATTACK" },
      { 60, "FIRE_BLAST" },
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
    start = { "TACKLE", "BUBBLE", "TAIL_WHIP" },
    learn = {
      { 10, "WATER_GUN" }, { 22, "BITE" }, { 24, "BUBBLEBEAM" }, { 28, "WITHDRAW" },
      { 42, "SKULL_BASH" }, { 54, "HYDRO_PUMP" },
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
    start = { "TACKLE", "BUBBLE", "TAIL_WHIP" },
    learn = {
      { 10, "WATER_GUN" }, { 24, "BITE" }, { 26, "BUBBLEBEAM" }, { 30, "WITHDRAW" },
      { 38, "SLASH" }, { 44, "SKULL_BASH" }, { 56, "HYDRO_PUMP" },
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
    start = { "TACKLE", "BUBBLE", "TAIL_WHIP" },
    learn = {
      { 10, "WATER_GUN" }, { 24, "BITE" }, { 26, "BUBBLEBEAM" }, { 30, "WITHDRAW" },
      { 40, "SLASH" }, { 46, "SKULL_BASH" }, { 50, "TIDEBREAKER" },
      { 58, "HYDRO_PUMP" },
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
      { 14, "CONFUSION" }, { 17, "POISONPOWDER" }, { 19, "STUN_SPORE" },
      { 21, "SLEEP_POWDER" }, { 23, "SCALE_DUST" }, { 25, "SUPERSONIC" },
      { 28, "WHIRLWIND" }, { 30, "PSYBEAM" }, { 38, "RAZOR_WIND" },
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
      { 20, "VENOM_LANCE" }, { 24, "PIN_MISSILE" }, { 30, "SLUDGE" },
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
    start = { "POISON_STING" },
    learn = {
      { 11, "POISON_STING" }, { 14, "RAGE" }, { 16, "FURY_ATTACK" },
      { 18, "FOCUS_ENERGY" }, { 20, "TWINEEDLE" }, { 22, "VENOM_LANCE" },
      { 24, "WING_ATTACK" }, { 26, "PIN_MISSILE" }, { 37, "AGILITY" },
      { 40, "BODY_SLAM" }, { 42, "MANTIS_BLOW" },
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
      { 5, "SAND_ATTACK" }, { 8, "QUICK_ATTACK" }, { 19, "WHIRLWIND" },
      { 22, "WING_ATTACK" }, { 34, "DRILL_PECK" }, { 36, "AGILITY" },
      { 44, "MIRROR_MOVE" }, { 56, "SKY_ATTACK" },
    },
    machines = {
      "RAZOR_WIND", "WHIRLWIND", "TOXIC", "TAKE_DOWN", "DOUBLE_EDGE", "RAGE", "MIMIC",
      "DOUBLE_TEAM", "REFLECT", "BIDE", "SWIFT", "SKULL_BASH", "SKY_ATTACK", "REST",
      "SUBSTITUTE", "WING_ATTACK", "JETSTREAM", "DRILL_PECK", "FLY",
    },
  },
  PIDGEOTTO = {
    start = { "GUST", "TACKLE", "PECK" },
    learn = {
      { 5, "SAND_ATTACK" }, { 8, "QUICK_ATTACK" }, { 21, "WHIRLWIND" },
      { 24, "WING_ATTACK" }, { 36, "DRILL_PECK" }, { 38, "AGILITY" },
      { 42, "BODY_SLAM" }, { 46, "MIRROR_MOVE" }, { 58, "SKY_ATTACK" },
    },
    machines = {
      "RAZOR_WIND", "SWORDS_DANCE", "WHIRLWIND", "TOXIC", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "RAGE", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "SWIFT",
      "SKULL_BASH", "SKY_ATTACK", "REST", "SUBSTITUTE", "SLASH", "THRASH",
      "WING_ATTACK", "JETSTREAM", "DRILL_PECK", "FLY",
    },
  },
  PIDGEOT = {
    start = { "GUST", "TACKLE", "PECK" },
    learn = {
      { 5, "SAND_ATTACK" }, { 8, "QUICK_ATTACK" }, { 21, "WHIRLWIND" },
      { 24, "WING_ATTACK" }, { 36, "DRILL_PECK" }, { 40, "AGILITY" },
      { 44, "BODY_SLAM" }, { 48, "MIRROR_MOVE" }, { 60, "SKY_ATTACK" },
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
      { 8, "QUICK_ATTACK" }, { 14, "HYPER_FANG" }, { 22, "SLAM" },
      { 24, "FOCUS_ENERGY" }, { 34, "SUPER_FANG" }, { 40, "BODY_SLAM" },
    },
    machines = {
      "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "RAGE", "DIG", "MIMIC",
      "DOUBLE_TEAM", "BIDE", "SWIFT", "SKULL_BASH", "REST", "SUBSTITUTE", "TREMOR",
      "THRASH",
    },
  },
  RATICATE = {
    start = { "TACKLE", "TAIL_WHIP" },
    learn = {
      { 8, "QUICK_ATTACK" }, { 14, "HYPER_FANG" }, { 24, "SLAM" },
      { 26, "FOCUS_ENERGY" }, { 36, "SUPER_FANG" }, { 42, "BODY_SLAM" },
    },
    machines = {
      "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "HYPER_BEAM", "RAGE", "DIG",
      "MIMIC", "DOUBLE_TEAM", "BIDE", "SWIFT", "SKULL_BASH", "REST", "SUBSTITUTE",
      "TREMOR", "THRASH",
    },
  },
  SPEAROW = {
    start = { "PECK", "TACKLE", "GROWL" },
    learn = {
      { 9, "LEER" }, { 13, "FURY_ATTACK" }, { 22, "MIRROR_MOVE" },
      { 24, "WING_ATTACK" }, { 34, "DRILL_PECK" }, { 36, "AGILITY" },
      { 40, "BODY_SLAM" }, { 56, "SKY_ATTACK" },
    },
    machines = {
      "RAZOR_WIND", "WHIRLWIND", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "RAGE", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "SWIFT", "SKULL_BASH",
      "SKY_ATTACK", "REST", "SUBSTITUTE", "THRASH", "WING_ATTACK", "JETSTREAM",
      "DRILL_PECK", "FLY",
    },
  },
  FEAROW = {
    start = { "PECK", "TACKLE", "GROWL" },
    learn = {
      { 9, "LEER" }, { 13, "FURY_ATTACK" }, { 24, "MIRROR_MOVE" },
      { 26, "WING_ATTACK" }, { 36, "DRILL_PECK" }, { 38, "AGILITY" },
      { 42, "BODY_SLAM" }, { 58, "SKY_ATTACK" },
    },
    machines = {
      "RAZOR_WIND", "SWORDS_DANCE", "WHIRLWIND", "TOXIC", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "HYPER_BEAM", "RAGE", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE",
      "SWIFT", "SKULL_BASH", "SKY_ATTACK", "REST", "SUBSTITUTE", "SLASH", "THRASH",
      "WING_ATTACK", "JETSTREAM", "DRILL_PECK", "FLY",
    },
  },
  EKANS = {
    start = { "POISON_STING", "LEER" },
    learn = {
      { 8, "WRAP" }, { 10, "ACID" }, { 20, "VENOM_LANCE" }, { 22, "BITE" },
      { 24, "GLARE" }, { 30, "SLUDGE" }, { 32, "SCREECH" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "RAGE", "DIG",
      "MIMIC", "DOUBLE_TEAM", "BIDE", "SKULL_BASH", "REST", "SUBSTITUTE", "TREMOR",
      "DREAD_GAZE", "POISON_STING", "VENOM_LANCE", "SLUDGE", "THRASH", "STRENGTH",
    },
  },
  ARBOK = {
    start = { "POISON_STING", "LEER" },
    learn = {
      { 8, "WRAP" }, { 10, "ACID" }, { 20, "VENOM_LANCE" }, { 22, "BITE" },
      { 26, "GLARE" }, { 32, "SLUDGE" }, { 34, "SCREECH" },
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
      { 8, "QUICK_ATTACK" }, { 10, "THUNDER_WAVE" }, { 22, "SWIFT" },
      { 28, "STATIC_BURST" }, { 33, "AGILITY" }, { 35, "THUNDERPUNCH" },
      { 37, "MEGA_PUNCH" }, { 44, "THUNDERBOLT" }, { 54, "THUNDER" },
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
    start = { "THUNDERSHOCK", "GROWL" },
    learn = {
      { 10, "QUICK_ATTACK" }, { 12, "THUNDER_WAVE" }, { 24, "SWIFT" },
      { 30, "STATIC_BURST" }, { 35, "AGILITY" }, { 37, "THUNDERPUNCH" },
      { 39, "MEGA_PUNCH" }, { 46, "THUNDERBOLT" }, { 56, "THUNDER" },
    },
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
      { 10, "SAND_ATTACK" }, { 12, "ROCK_THROW" }, { 14, "FURY_SWIPES" },
      { 16, "TREMOR" }, { 34, "DIG" }, { 36, "SLASH" }, { 50, "EARTHQUAKE" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "RAGE",
      "EARTHQUAKE", "FISSURE", "DIG", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE",
      "SKULL_BASH", "REST", "ROCK_SLIDE", "SUBSTITUTE", "TREMOR", "ROCK_THROW",
      "BOULDER_BASH", "HEADBUTT", "SLASH", "CUT", "STRENGTH",
    },
  },
  SANDSLASH = {
    start = { "SCRATCH" },
    learn = {
      { 10, "SAND_ATTACK" }, { 12, "ROCK_THROW" }, { 14, "FURY_SWIPES" },
      { 16, "TREMOR" }, { 28, "SPIKE_CANNON" }, { 36, "DIG" }, { 38, "SLASH" },
      { 52, "EARTHQUAKE" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "HYPER_BEAM",
      "RAGE", "EARTHQUAKE", "FISSURE", "DIG", "MIMIC", "DOUBLE_TEAM", "REFLECT",
      "BIDE", "SKULL_BASH", "REST", "ROCK_SLIDE", "SUBSTITUTE", "TREMOR", "ROCK_THROW",
      "BOULDER_BASH", "HEADBUTT", "SLASH", "THRASH", "CUT", "STRENGTH",
    },
  },
  NIDORAN_F = {
    start = { "TACKLE", "SCRATCH", "GROWL" },
    learn = {
      { 6, "POISON_STING" }, { 8, "ACID" }, { 13, "FURY_SWIPES" },
      { 20, "VENOM_LANCE" }, { 22, "TAIL_WHIP" }, { 24, "BITE" },
      { 26, "DOUBLE_KICK" }, { 30, "SLUDGE" },
    },
    machines = {
      "SWORDS_DANCE", "MEGA_KICK", "TOXIC", "HORN_DRILL", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "RAGE", "MIMIC", "DOUBLE_TEAM", "BIDE", "SKULL_BASH", "REST",
      "SUBSTITUTE", "POISON_STING", "VENOM_LANCE", "SLUDGE", "HEADBUTT", "SLASH",
    },
  },
  NIDORINA = {
    start = { "TACKLE", "SCRATCH", "GROWL" },
    learn = {
      { 6, "POISON_STING" }, { 8, "ACID" }, { 13, "FURY_SWIPES" },
      { 22, "VENOM_LANCE" }, { 24, "TAIL_WHIP" }, { 26, "BITE" },
      { 28, "DOUBLE_KICK" }, { 32, "SLUDGE" }, { 36, "HORN_ATTACK" },
    },
    machines = {
      "SWORDS_DANCE", "MEGA_KICK", "TOXIC", "HORN_DRILL", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "RAGE", "DIG", "MIMIC", "DOUBLE_TEAM", "BIDE", "SKULL_BASH",
      "REST", "SUBSTITUTE", "TREMOR", "POISON_STING", "VENOM_LANCE", "SLUDGE",
      "HEADBUTT", "SLASH",
    },
  },
  NIDOQUEEN = {
    start = { "SCRATCH", "TACKLE", "GROWL" },
    learn = {
      { 8, "POISON_STING" }, { 10, "ACID" }, { 15, "FURY_SWIPES" },
      { 24, "VENOM_LANCE" }, { 26, "TAIL_WHIP" }, { 28, "BITE" },
      { 30, "DOUBLE_KICK" }, { 32, "TREMOR" }, { 34, "SLUDGE" }, { 36, "DIG" },
      { 38, "HORN_ATTACK" }, { 42, "BODY_SLAM" }, { 52, "EARTHQUAKE" },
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
    start = { "TACKLE", "LEER" },
    learn = {
      { 6, "POISON_STING" }, { 13, "FURY_ATTACK" }, { 20, "VENOM_LANCE" },
      { 22, "FOCUS_ENERGY" }, { 24, "DOUBLE_KICK" }, { 34, "HORN_ATTACK" },
      { 56, "HORN_DRILL" },
    },
    machines = {
      "SWORDS_DANCE", "MEGA_KICK", "TOXIC", "HORN_DRILL", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "RAGE", "MIMIC", "DOUBLE_TEAM", "BIDE", "SKULL_BASH", "REST",
      "SUBSTITUTE", "POISON_STING", "VENOM_LANCE", "SLUDGE", "HEADBUTT", "THRASH",
    },
  },
  NIDORINO = {
    start = { "TACKLE", "LEER" },
    learn = {
      { 6, "POISON_STING" }, { 13, "FURY_ATTACK" }, { 22, "VENOM_LANCE" },
      { 24, "FOCUS_ENERGY" }, { 26, "DOUBLE_KICK" }, { 36, "HORN_ATTACK" },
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
    start = { "TACKLE", "LEER" },
    learn = {
      { 8, "POISON_STING" }, { 15, "FURY_ATTACK" }, { 24, "VENOM_LANCE" },
      { 26, "FOCUS_ENERGY" }, { 28, "DOUBLE_KICK" }, { 31, "TREMOR" }, { 36, "DIG" },
      { 38, "HORN_ATTACK" }, { 48, "THRASH" }, { 52, "EARTHQUAKE" },
      { 60, "HORN_DRILL" },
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
      { 13, "SING" }, { 15, "DOUBLESLAP" }, { 22, "SWIFT" }, { 24, "MINIMIZE" },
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
    start = { "POUND", "GROWL" },
    learn = {
      { 15, "SING" }, { 17, "DOUBLESLAP" }, { 24, "SWIFT" }, { 26, "MINIMIZE" },
      { 33, "METRONOME" }, { 36, "MEGA_PUNCH" }, { 41, "DEFENSE_CURL" },
      { 50, "LIGHT_SCREEN" },
    },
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
      { 8, "QUICK_ATTACK" }, { 18, "FIRE_SPIN" }, { 21, "ROAR" }, { 26, "DREAD_GAZE" },
      { 28, "CONFUSE_RAY" }, { 40, "FLAMETHROWER" }, { 41, "BOILOVER" },
      { 54, "FIRE_BLAST" },
    },
    machines = {
      "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "RAGE", "DIG", "MIMIC",
      "DOUBLE_TEAM", "BIDE", "FIRE_BLAST", "SWIFT", "SKULL_BASH", "REST", "SUBSTITUTE",
      "TREMOR", "DREAD_GAZE", "EMBER", "FLAMETHROWER", "THRASH", "CINDER_RUSH",
    },
  },
  NINETALES = {
    start = { "EMBER", "TAIL_WHIP" },
    learn = {
      { 10, "QUICK_ATTACK" }, { 20, "FIRE_SPIN" }, { 23, "ROAR" },
      { 28, "DREAD_GAZE" }, { 30, "CONFUSE_RAY" }, { 42, "FLAMETHROWER" },
      { 43, "BOILOVER" }, { 56, "FIRE_BLAST" },
    },
    machines = {
      "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "HYPER_BEAM", "RAGE", "DIG",
      "PSYCHIC_M", "TELEPORT", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "FIRE_BLAST",
      "SWIFT", "SKULL_BASH", "DREAM_EATER", "REST", "THUNDER_WAVE", "PSYWAVE",
      "SUBSTITUTE", "TREMOR", "DREAD_GAZE", "CONFUSION", "PSYBEAM", "EMBER",
      "FLAMETHROWER", "THRASH", "CINDER_RUSH",
    },
  },
  JIGGLYPUFF = {
    start = { "POUND", "TACKLE", "SING" },
    learn = {
      { 13, "DOUBLESLAP" }, { 15, "DISABLE" }, { 19, "DEFENSE_CURL" }, { 22, "SWIFT" },
      { 29, "REST" }, { 34, "MEGA_PUNCH" }, { 40, "BODY_SLAM" }, { 52, "DOUBLE_EDGE" },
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
    start = { "POUND", "TACKLE", "SING" },
    learn = {
      { 15, "DOUBLESLAP" }, { 17, "DISABLE" }, { 21, "DEFENSE_CURL" }, { 24, "SWIFT" },
      { 31, "REST" }, { 36, "MEGA_PUNCH" }, { 42, "BODY_SLAM" }, { 54, "DOUBLE_EDGE" },
    },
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
    start = { "GUST" },
    learn = {
      { 6, "POISON_STING" }, { 8, "ACID" }, { 10, "SUPERSONIC" }, { 16, "LEECH_LIFE" },
      { 20, "VENOM_LANCE" }, { 22, "CONFUSE_RAY" }, { 24, "BITE" },
      { 26, "WING_ATTACK" }, { 30, "SLUDGE" }, { 36, "RAZOR_WIND" },
      { 56, "SKY_ATTACK" },
    },
    machines = {
      "RAZOR_WIND", "SWORDS_DANCE", "WHIRLWIND", "TOXIC", "TAKE_DOWN", "DOUBLE_EDGE",
      "RAGE", "MEGA_DRAIN", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "SKY_ATTACK",
      "REST", "SUBSTITUTE", "ABSORB", "POISON_STING", "VENOM_LANCE", "SLUDGE",
      "WING_ATTACK",
    },
  },
  GOLBAT = {
    start = { "GUST" },
    learn = {
      { 6, "POISON_STING" }, { 8, "ACID" }, { 10, "SUPERSONIC" }, { 16, "LEECH_LIFE" },
      { 20, "VENOM_LANCE" }, { 22, "CONFUSE_RAY" }, { 24, "SCREECH" }, { 26, "BITE" },
      { 28, "WING_ATTACK" }, { 32, "SLUDGE" }, { 38, "RAZOR_WIND" },
      { 58, "SKY_ATTACK" },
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
      { 8, "ACID" }, { 15, "POISONPOWDER" }, { 17, "STUN_SPORE" },
      { 19, "SLEEP_POWDER" }, { 24, "MEGA_DRAIN" }, { 30, "SLUDGE" },
      { 32, "PETAL_DANCE" }, { 46, "SOLARBEAM" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "TAKE_DOWN", "DOUBLE_EDGE", "RAGE", "MEGA_DRAIN",
      "SOLARBEAM", "DIG", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "REST",
      "SUBSTITUTE", "TREMOR", "ABSORB", "SLUDGE", "CUT",
    },
  },
  GLOOM = {
    start = { "ABSORB" },
    learn = {
      { 8, "ACID" }, { 15, "POISONPOWDER" }, { 17, "STUN_SPORE" },
      { 19, "SLEEP_POWDER" }, { 26, "MEGA_DRAIN" }, { 32, "SLUDGE" },
      { 34, "PETAL_DANCE" }, { 48, "SOLARBEAM" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "TAKE_DOWN", "DOUBLE_EDGE", "RAGE", "MEGA_DRAIN",
      "SOLARBEAM", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "REST", "SUBSTITUTE",
      "ABSORB", "SLUDGE", "CUT",
    },
  },
  VILEPLUME = {
    start = { "ABSORB", "SMOG" },
    learn = {
      { 10, "ACID" }, { 17, "POISONPOWDER" }, { 19, "STUN_SPORE" },
      { 21, "SLEEP_POWDER" }, { 28, "MEGA_DRAIN" }, { 34, "SLUDGE" },
      { 36, "PETAL_DANCE" }, { 50, "SOLARBEAM" },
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
      { 13, "STUN_SPORE" }, { 16, "LEECH_LIFE" }, { 24, "MEGA_DRAIN" },
      { 27, "SPORE" }, { 36, "SLASH" }, { 41, "GROWTH" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "TAKE_DOWN", "DOUBLE_EDGE", "RAGE", "MEGA_DRAIN",
      "SOLARBEAM", "DIG", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "REST",
      "SUBSTITUTE", "TREMOR", "ABSORB", "SLASH", "CUT",
    },
  },
  PARASECT = {
    start = { "SCRATCH" },
    learn = {
      { 13, "STUN_SPORE" }, { 16, "LEECH_LIFE" }, { 24, "MEGA_DRAIN" },
      { 29, "SPORE" }, { 38, "SLASH" }, { 43, "GROWTH" },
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
      { 8, "ACID" }, { 16, "LEECH_LIFE" }, { 24, "POISONPOWDER" }, { 28, "PSYBEAM" },
      { 30, "STUN_SPORE" }, { 32, "SLUDGE" }, { 38, "SLEEP_POWDER" },
      { 44, "PSYCHIC_M" },
    },
    machines = {
      "TOXIC", "TAKE_DOWN", "DOUBLE_EDGE", "RAGE", "MEGA_DRAIN", "PSYCHIC_M",
      "TELEPORT", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "SWIFT", "DREAM_EATER",
      "REST", "THUNDER_WAVE", "PSYWAVE", "SUBSTITUTE", "ABSORB", "SLUDGE", "CONFUSION",
      "PSYBEAM",
    },
  },
  VENOMOTH = {
    start = { "TACKLE", "DISABLE" },
    learn = {
      { 8, "ACID" }, { 16, "LEECH_LIFE" }, { 24, "POISONPOWDER" }, { 28, "PSYBEAM" },
      { 30, "STUN_SPORE" }, { 33, "SCALE_DUST" }, { 34, "SLUDGE" },
      { 40, "SLEEP_POWDER" }, { 46, "PSYCHIC_M" },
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
      { 12, "ROCK_THROW" }, { 15, "GROWL" }, { 17, "TREMOR" }, { 24, "SAND_ATTACK" },
      { 34, "DIG" }, { 36, "SLASH" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "TAKE_DOWN", "DOUBLE_EDGE", "RAGE", "DIG", "MIMIC",
      "DOUBLE_TEAM", "BIDE", "REST", "ROCK_SLIDE", "SUBSTITUTE", "TREMOR",
      "ROCK_THROW", "BOULDER_BASH", "SLASH",
    },
  },
  DUGTRIO = {
    start = { "SCRATCH" },
    learn = {
      { 12, "ROCK_THROW" }, { 15, "GROWL" }, { 17, "TREMOR" }, { 24, "SAND_ATTACK" },
      { 30, "BOULDER_BASH" }, { 36, "DIG" }, { 38, "SLASH" }, { 52, "EARTHQUAKE" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "TAKE_DOWN", "DOUBLE_EDGE", "HYPER_BEAM", "RAGE",
      "EARTHQUAKE", "FISSURE", "DIG", "MIMIC", "DOUBLE_TEAM", "BIDE", "SWIFT", "REST",
      "ROCK_SLIDE", "TRI_ATTACK", "SUBSTITUTE", "TREMOR", "ROCK_THROW", "BOULDER_BASH",
      "SLASH",
    },
  },
  MEOWTH = {
    start = { "SCRATCH", "TACKLE", "GROWL" },
    learn = {
      { 13, "FURY_SWIPES" }, { 22, "BITE" }, { 24, "PAY_DAY" }, { 26, "SWIFT" },
      { 28, "SCREECH" }, { 36, "SLASH" }, { 40, "BODY_SLAM" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "PAY_DAY",
      "RAGE", "MIMIC", "DOUBLE_TEAM", "BIDE", "SWIFT", "SKULL_BASH", "REST",
      "SUBSTITUTE", "SLASH", "THRASH",
    },
  },
  PERSIAN = {
    start = { "SCRATCH", "TACKLE", "GROWL" },
    learn = {
      { 13, "FURY_SWIPES" }, { 22, "BITE" }, { 24, "PAY_DAY" }, { 26, "SWIFT" },
      { 28, "SCREECH" }, { 38, "SLASH" }, { 42, "BODY_SLAM" },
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
      { 10, "WATER_GUN" }, { 12, "CONFUSION" }, { 14, "FURY_SWIPES" },
      { 24, "BUBBLEBEAM" }, { 28, "TAIL_WHIP" }, { 31, "DISABLE" }, { 36, "SLASH" },
      { 54, "HYDRO_PUMP" },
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
    start = { "SCRATCH", "BUBBLE" },
    learn = {
      { 10, "WATER_GUN" }, { 12, "CONFUSION" }, { 14, "FURY_SWIPES" },
      { 24, "BUBBLEBEAM" }, { 28, "TAIL_WHIP" }, { 31, "DISABLE" }, { 38, "SLASH" },
      { 56, "HYDRO_PUMP" },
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
    start = { "LOW_KICK", "LEER" },
    learn = {
      { 12, "ROCK_THROW" }, { 22, "DOUBLE_KICK" }, { 24, "KARATE_CHOP" },
      { 26, "SEISMIC_TOSS" }, { 28, "FOCUS_ENERGY" }, { 30, "STOMP" },
      { 42, "MANTIS_BLOW" }, { 46, "SUBMISSION" }, { 48, "THRASH" },
    },
    machines = {
      "MEGA_PUNCH", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE", "MIMIC", "DOUBLE_TEAM", "BIDE",
      "METRONOME", "SWIFT", "SKULL_BASH", "REST", "ROCK_SLIDE", "SUBSTITUTE",
      "ROCK_THROW", "BOULDER_BASH", "THRASH", "STRENGTH",
    },
  },
  PRIMEAPE = {
    start = { "LOW_KICK", "LEER" },
    learn = {
      { 12, "ROCK_THROW" }, { 22, "DOUBLE_KICK" }, { 24, "KARATE_CHOP" },
      { 26, "SEISMIC_TOSS" }, { 28, "FOCUS_ENERGY" }, { 32, "STOMP" },
      { 44, "MANTIS_BLOW" }, { 48, "SUBMISSION" }, { 50, "THRASH" },
    },
    machines = {
      "MEGA_PUNCH", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "HYPER_BEAM", "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE", "MIMIC",
      "DOUBLE_TEAM", "BIDE", "METRONOME", "SWIFT", "SKULL_BASH", "REST", "ROCK_SLIDE",
      "SUBSTITUTE", "ROCK_THROW", "BOULDER_BASH", "THRASH", "STRENGTH",
    },
  },
  GROWLITHE = {
    start = { "EMBER", "ROAR" },
    learn = {
      { 22, "BITE" }, { 24, "LEER" }, { 36, "CINDER_RUSH" }, { 39, "AGILITY" },
      { 40, "BOILOVER" }, { 41, "FLAMETHROWER" }, { 43, "TAKE_DOWN" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "RAGE", "DIG",
      "MIMIC", "DOUBLE_TEAM", "BIDE", "FIRE_BLAST", "SWIFT", "SKULL_BASH", "REST",
      "SUBSTITUTE", "TREMOR", "EMBER", "FLAMETHROWER", "SLASH", "THRASH",
      "CINDER_RUSH",
    },
  },
  ARCANINE = {
    start = { "EMBER", "ROAR" },
    learn = {
      { 24, "BITE" }, { 26, "LEER" }, { 38, "CINDER_RUSH" }, { 41, "AGILITY" },
      { 42, "BOILOVER" }, { 43, "FLAMETHROWER" }, { 45, "TAKE_DOWN" },
    },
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
      { 10, "WATER_GUN" }, { 16, "HYPNOSIS" }, { 24, "BUBBLEBEAM" },
      { 40, "BODY_SLAM" }, { 54, "HYDRO_PUMP" },
    },
    machines = {
      "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "BUBBLEBEAM", "WATER_GUN",
      "ICE_BEAM", "BLIZZARD", "RAGE", "MIMIC", "DOUBLE_TEAM", "BIDE", "REST",
      "SUBSTITUTE", "HYDRO_PUMP", "AURORA_BEAM", "SURF",
    },
  },
  POLIWHIRL = {
    start = { "BUBBLE" },
    learn = {
      { 10, "WATER_GUN" }, { 16, "HYPNOSIS" }, { 24, "BUBBLEBEAM" },
      { 42, "BODY_SLAM" }, { 56, "HYDRO_PUMP" },
    },
    machines = {
      "MEGA_PUNCH", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "BUBBLEBEAM", "WATER_GUN", "ICE_BEAM", "BLIZZARD", "SUBMISSION", "COUNTER",
      "SEISMIC_TOSS", "RAGE", "MIMIC", "DOUBLE_TEAM", "BIDE", "METRONOME", "REST",
      "SUBSTITUTE", "HYDRO_PUMP", "AURORA_BEAM", "ICE_PUNCH", "SURF", "STRENGTH",
    },
  },
  POLIWRATH = {
    start = { "BUBBLE" },
    learn = {
      { 12, "WATER_GUN" }, { 18, "HYPNOSIS" }, { 26, "BUBBLEBEAM" },
      { 31, "LOW_KICK" }, { 33, "DOUBLESLAP" }, { 35, "DOUBLE_KICK" },
      { 37, "KARATE_CHOP" }, { 44, "BODY_SLAM" }, { 48, "SUBMISSION" },
      { 50, "TIDEBREAKER" }, { 58, "HYDRO_PUMP" },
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
    start = { "CONFUSION", "TELEPORT", "KINESIS" },
    learn = {
      { 17, "CONFUSION" }, { 22, "DISABLE" }, { 30, "PSYBEAM" }, { 33, "RECOVER" },
      { 44, "REFLECT" }, { 46, "PSYCHIC_M" },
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
    start = { "CONFUSION", "TELEPORT", "KINESIS" },
    learn = {
      { 19, "CONFUSION" }, { 24, "DISABLE" }, { 32, "PSYBEAM" }, { 35, "RECOVER" },
      { 46, "REFLECT" }, { 48, "PSYCHIC_M" },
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
    start = { "LOW_KICK" },
    learn = {
      { 12, "ROCK_THROW" }, { 22, "DOUBLE_KICK" }, { 24, "KARATE_CHOP" },
      { 26, "LEER" }, { 28, "SEISMIC_TOSS" }, { 30, "STOMP" }, { 32, "FOCUS_ENERGY" },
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
    start = { "LOW_KICK" },
    learn = {
      { 12, "ROCK_THROW" }, { 22, "DOUBLE_KICK" }, { 24, "KARATE_CHOP" },
      { 26, "LEER" }, { 28, "SEISMIC_TOSS" }, { 32, "STOMP" }, { 34, "FOCUS_ENERGY" },
      { 44, "MANTIS_BLOW" }, { 48, "SUBMISSION" },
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
    start = { "LOW_KICK" },
    learn = {
      { 14, "ROCK_THROW" }, { 24, "DOUBLE_KICK" }, { 26, "KARATE_CHOP" },
      { 28, "LEER" }, { 30, "SEISMIC_TOSS" }, { 34, "STOMP" }, { 36, "FOCUS_ENERGY" },
      { 44, "MANTIS_BLOW" }, { 50, "SUBMISSION" },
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
    start = { "ABSORB", "GROWTH" },
    learn = {
      { 8, "WRAP" }, { 10, "ACID" }, { 12, "VINE_WHIP" }, { 15, "POISONPOWDER" },
      { 18, "SLEEP_POWDER" }, { 21, "STUN_SPORE" }, { 23, "SLAM" },
      { 25, "MEGA_DRAIN" }, { 28, "RAZOR_LEAF" }, { 30, "SLUDGE" },
      { 46, "SOLARBEAM" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "TAKE_DOWN", "DOUBLE_EDGE", "RAGE", "MEGA_DRAIN",
      "SOLARBEAM", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "REST", "SUBSTITUTE",
      "ABSORB", "SLUDGE", "CUT",
    },
  },
  WEEPINBELL = {
    start = { "ABSORB", "GROWTH" },
    learn = {
      { 8, "WRAP" }, { 10, "ACID" }, { 12, "VINE_WHIP" }, { 15, "POISONPOWDER" },
      { 18, "SLEEP_POWDER" }, { 21, "STUN_SPORE" }, { 25, "SLAM" },
      { 27, "MEGA_DRAIN" }, { 30, "RAZOR_LEAF" }, { 32, "SLUDGE" },
      { 48, "SOLARBEAM" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "TAKE_DOWN", "DOUBLE_EDGE", "RAGE", "MEGA_DRAIN",
      "SOLARBEAM", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "REST", "SUBSTITUTE",
      "ABSORB", "SLUDGE", "CUT",
    },
  },
  VICTREEBEL = {
    start = { "ABSORB", "GROWTH" },
    learn = {
      { 10, "WRAP" }, { 12, "ACID" }, { 14, "VINE_WHIP" }, { 17, "POISONPOWDER" },
      { 20, "SLEEP_POWDER" }, { 23, "STUN_SPORE" }, { 27, "SLAM" },
      { 29, "MEGA_DRAIN" }, { 32, "RAZOR_LEAF" }, { 34, "SLUDGE" },
      { 50, "SOLARBEAM" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "TAKE_DOWN", "DOUBLE_EDGE", "HYPER_BEAM", "RAGE",
      "MEGA_DRAIN", "SOLARBEAM", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "REST",
      "SUBSTITUTE", "ABSORB", "SLUDGE", "CUT",
    },
  },
  TENTACOOL = {
    start = { "BUBBLE" },
    learn = {
      { 6, "POISON_STING" }, { 8, "CONSTRICT" }, { 10, "SUPERSONIC" }, { 12, "WRAP" },
      { 14, "ACID" }, { 16, "WATER_GUN" }, { 24, "BUBBLEBEAM" }, { 30, "SLUDGE" },
      { 40, "SCREECH" }, { 54, "HYDRO_PUMP" },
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
    start = { "BUBBLE" },
    learn = {
      { 6, "POISON_STING" }, { 8, "CONSTRICT" }, { 10, "SUPERSONIC" }, { 12, "WRAP" },
      { 14, "ACID" }, { 16, "WATER_GUN" }, { 24, "BUBBLEBEAM" }, { 30, "SLUDGE" },
      { 42, "SCREECH" }, { 56, "HYDRO_PUMP" },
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
      { 30, "BOULDER_BASH" }, { 34, "DIG" }, { 40, "SELFDESTRUCT" },
      { 42, "ROCK_SLIDE" }, { 50, "EARTHQUAKE" }, { 52, "EXPLOSION" },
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
    start = { "TACKLE" },
    learn = {
      { 11, "DEFENSE_CURL" }, { 13, "ROCK_THROW" }, { 16, "TREMOR" }, { 28, "HARDEN" },
      { 30, "STOMP" }, { 32, "BOULDER_BASH" }, { 36, "DIG" }, { 42, "SELFDESTRUCT" },
      { 44, "ROCK_SLIDE" }, { 52, "EARTHQUAKE" }, { 54, "EXPLOSION" },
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
    start = { "TACKLE" },
    learn = {
      { 13, "DEFENSE_CURL" }, { 15, "ROCK_THROW" }, { 18, "TREMOR" }, { 30, "HARDEN" },
      { 32, "STOMP" }, { 34, "BOULDER_BASH" }, { 38, "DIG" }, { 40, "SLASH" },
      { 44, "SELFDESTRUCT" }, { 46, "ROCK_SLIDE" }, { 54, "EARTHQUAKE" },
      { 56, "EXPLOSION" },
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
      { 18, "FIRE_SPIN" }, { 22, "DOUBLE_KICK" }, { 28, "STOMP" }, { 30, "TAIL_WHIP" },
      { 35, "GROWL" }, { 37, "CINDER_RUSH" }, { 40, "TAKE_DOWN" }, { 41, "BOILOVER" },
      { 48, "AGILITY" },
    },
    machines = {
      "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "RAGE", "MIMIC",
      "DOUBLE_TEAM", "BIDE", "FIRE_BLAST", "SWIFT", "SKULL_BASH", "REST", "SUBSTITUTE",
      "EMBER", "FLAMETHROWER", "THRASH", "CINDER_RUSH",
    },
  },
  RAPIDASH = {
    start = { "EMBER" },
    learn = {
      { 18, "FIRE_SPIN" }, { 22, "DOUBLE_KICK" }, { 28, "STOMP" }, { 30, "TAIL_WHIP" },
      { 35, "GROWL" }, { 37, "CINDER_RUSH" }, { 40, "TAKE_DOWN" }, { 42, "BOILOVER" },
      { 50, "AGILITY" },
    },
    machines = {
      "SWORDS_DANCE", "MEGA_KICK", "TOXIC", "HORN_DRILL", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "HYPER_BEAM", "RAGE", "MIMIC", "DOUBLE_TEAM", "BIDE",
      "FIRE_BLAST", "SWIFT", "SKULL_BASH", "REST", "SUBSTITUTE", "EMBER",
      "FLAMETHROWER", "HEADBUTT", "THRASH", "CINDER_RUSH",
    },
  },
  SLOWPOKE = {
    start = { "BUBBLE" },
    learn = {
      { 10, "WATER_GUN" }, { 12, "CONFUSION" }, { 18, "DISABLE" },
      { 24, "BUBBLEBEAM" }, { 27, "GROWL" }, { 29, "PSYBEAM" }, { 40, "AMNESIA" },
      { 44, "PSYCHIC_M" }, { 54, "HYDRO_PUMP" },
    },
    machines = {
      "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "BUBBLEBEAM", "WATER_GUN",
      "ICE_BEAM", "BLIZZARD", "RAGE", "PSYCHIC_M", "TELEPORT", "MIMIC", "DOUBLE_TEAM",
      "REFLECT", "BIDE", "SWIFT", "REST", "THUNDER_WAVE", "PSYWAVE", "SUBSTITUTE",
      "HYDRO_PUMP", "CONFUSION", "PSYBEAM", "AURORA_BEAM", "SURF", "STRENGTH", "FLASH",
    },
  },
  SLOWBRO = {
    start = { "BUBBLE" },
    learn = {
      { 10, "WATER_GUN" }, { 12, "CONFUSION" }, { 18, "DISABLE" },
      { 24, "BUBBLEBEAM" }, { 27, "GROWL" }, { 29, "PSYBEAM" }, { 38, "HEADBUTT" },
      { 40, "WITHDRAW" }, { 42, "AMNESIA" }, { 46, "PSYCHIC_M" },
      { 50, "TIDEBREAKER" }, { 56, "HYDRO_PUMP" },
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
      { 13, "SONICBOOM" }, { 22, "SWIFT" }, { 28, "STATIC_BURST" },
      { 30, "SUPERSONIC" }, { 35, "THUNDER_WAVE" }, { 44, "THUNDERBOLT" },
      { 47, "SCREECH" }, { 54, "THUNDER" },
    },
    machines = {
      "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "RAGE", "THUNDERBOLT",
      "THUNDER", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "SWIFT", "SKULL_BASH",
      "REST", "THUNDER_WAVE", "SUBSTITUTE", "THUNDERSHOCK", "STATIC_BURST", "HEADBUTT",
      "FLASH",
    },
  },
  MAGNETON = {
    start = { "TACKLE", "THUNDERSHOCK" },
    learn = {
      { 13, "SONICBOOM" }, { 22, "SWIFT" }, { 28, "STATIC_BURST" },
      { 30, "SUPERSONIC" }, { 37, "THUNDER_WAVE" }, { 46, "THUNDERBOLT" },
      { 49, "SCREECH" }, { 56, "THUNDER" },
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
      { 7, "LEER" }, { 13, "FURY_ATTACK" }, { 20, "JETSTREAM" }, { 22, "WING_ATTACK" },
      { 24, "SWORDS_DANCE" }, { 26, "SCYTHE_RUSH" }, { 31, "AGILITY" },
      { 34, "DRILL_PECK" }, { 36, "SLASH" }, { 38, "RAZOR_WIND" },
      { 56, "SKY_ATTACK" },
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
      { 12, "RAGE" }, { 14, "FURY_ATTACK" }, { 20, "GROWL" }, { 22, "DOUBLE_KICK" },
      { 30, "TRI_ATTACK" }, { 34, "DRILL_PECK" }, { 40, "BODY_SLAM" },
      { 44, "AGILITY" }, { 56, "SKY_ATTACK" },
    },
    machines = {
      "WHIRLWIND", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "RAGE", "MIMIC", "DOUBLE_TEAM", "BIDE", "SWIFT", "SKULL_BASH", "SKY_ATTACK",
      "REST", "TRI_ATTACK", "SUBSTITUTE", "THRASH", "DRILL_PECK", "FLY",
    },
  },
  DODRIO = {
    start = { "PECK", "TACKLE" },
    learn = {
      { 12, "RAGE" }, { 14, "FURY_ATTACK" }, { 20, "GROWL" }, { 22, "DOUBLE_KICK" },
      { 30, "TRI_ATTACK" }, { 36, "DRILL_PECK" }, { 42, "BODY_SLAM" },
      { 46, "AGILITY" }, { 58, "SKY_ATTACK" },
    },
    machines = {
      "WHIRLWIND", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "HYPER_BEAM", "RAGE", "MIMIC", "DOUBLE_TEAM", "BIDE", "SWIFT", "SKULL_BASH",
      "SKY_ATTACK", "REST", "TRI_ATTACK", "SUBSTITUTE", "THRASH", "DRILL_PECK", "FLY",
    },
  },
  SEEL = {
    start = { "BUBBLE" },
    learn = {
      { 10, "WATER_GUN" }, { 24, "BUBBLEBEAM" }, { 28, "AURORA_BEAM" },
      { 30, "GROWL" }, { 32, "HEADBUTT" }, { 40, "REST" }, { 42, "ICE_BEAM" },
      { 44, "TAKE_DOWN" }, { 54, "HYDRO_PUMP" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "HORN_DRILL", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "BUBBLEBEAM", "WATER_GUN", "ICE_BEAM", "BLIZZARD", "RAGE", "MIMIC",
      "DOUBLE_TEAM", "BIDE", "SKULL_BASH", "REST", "SUBSTITUTE", "HYDRO_PUMP",
      "HEADBUTT", "AURORA_BEAM", "SURF", "STRENGTH",
    },
  },
  DEWGONG = {
    start = { "BUBBLE" },
    learn = {
      { 10, "WATER_GUN" }, { 24, "BUBBLEBEAM" }, { 28, "AURORA_BEAM" },
      { 30, "GROWL" }, { 32, "HEADBUTT" }, { 42, "REST" }, { 44, "ICE_BEAM" },
      { 46, "TAKE_DOWN" }, { 56, "BLIZZARD" }, { 58, "HYDRO_PUMP" },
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
      { 6, "SMOG" }, { 13, "DOUBLESLAP" }, { 30, "POISON_GAS" }, { 32, "SLUDGE" },
      { 34, "GRIME_SLAM" }, { 36, "MINIMIZE" }, { 38, "MEGA_PUNCH" }, { 42, "HARDEN" },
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
    start = { "POUND" },
    learn = {
      { 6, "SMOG" }, { 13, "DOUBLESLAP" }, { 30, "POISON_GAS" }, { 32, "SLUDGE" },
      { 34, "GRIME_SLAM" }, { 36, "MINIMIZE" }, { 38, "MEGA_PUNCH" }, { 44, "HARDEN" },
      { 50, "SCREECH" }, { 57, "ACID_ARMOR" },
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
      { 18, "CLAMP" }, { 28, "AURORA_BEAM" }, { 30, "HEADBUTT" }, { 39, "LEER" },
      { 41, "ICE_BEAM" },
    },
    machines = {
      "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "BUBBLEBEAM", "WATER_GUN",
      "ICE_BEAM", "BLIZZARD", "RAGE", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE",
      "SELFDESTRUCT", "SKULL_BASH", "REST", "EXPLOSION", "SUBSTITUTE", "HYDRO_PUMP",
      "LICK", "HEADBUTT", "THRASH", "AURORA_BEAM", "SURF",
    },
  },
  CLOYSTER = {
    start = { "TACKLE", "WITHDRAW" },
    learn = {
      { 20, "CLAMP" }, { 30, "AURORA_BEAM" }, { 32, "SPIKE_CANNON" },
      { 34, "HEADBUTT" }, { 41, "LEER" }, { 43, "ICE_BEAM" },
    },
    machines = {
      "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "BUBBLEBEAM", "WATER_GUN",
      "ICE_BEAM", "BLIZZARD", "HYPER_BEAM", "RAGE", "MIMIC", "DOUBLE_TEAM", "REFLECT",
      "BIDE", "SELFDESTRUCT", "SKULL_BASH", "REST", "EXPLOSION", "SUBSTITUTE",
      "HYDRO_PUMP", "HEADBUTT", "THRASH", "AURORA_BEAM", "SURF",
    },
  },
  GASTLY = {
    start = { "LICK", "CONFUSE_RAY" },
    learn = {
      { 6, "SMOG" }, { 8, "ACID" }, { 14, "NIGHT_SHADE" }, { 27, "HYPNOSIS" },
      { 30, "SLUDGE" }, { 32, "HAUNT" }, { 36, "DREAM_EATER" },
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
    start = { "LICK", "CONFUSE_RAY" },
    learn = {
      { 6, "SMOG" }, { 8, "ACID" }, { 14, "NIGHT_SHADE" }, { 28, "DREAD_GAZE" },
      { 30, "HYPNOSIS" }, { 32, "SLUDGE" }, { 34, "HAUNT" }, { 38, "DREAM_EATER" },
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
    start = { "LICK", "CONFUSE_RAY" },
    learn = {
      { 8, "SMOG" }, { 10, "ACID" }, { 16, "NIGHT_SHADE" }, { 30, "DREAD_GAZE" },
      { 32, "HYPNOSIS" }, { 34, "SLUDGE" }, { 36, "HAUNT" }, { 40, "DREAM_EATER" },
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
      { 8, "BIND" }, { 12, "RAGE" }, { 14, "ROCK_THROW" }, { 16, "TREMOR" },
      { 22, "SLAM" }, { 30, "BOULDER_BASH" }, { 34, "DIG" }, { 42, "ROCK_SLIDE" },
      { 44, "HARDEN" }, { 50, "EARTHQUAKE" },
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
      { 12, "DISABLE" }, { 14, "CONFUSION" }, { 28, "PSYBEAM" }, { 37, "MEDITATE" },
      { 44, "PSYCHIC_M" },
    },
    machines = {
      "MEGA_PUNCH", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE", "PSYCHIC_M", "TELEPORT",
      "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "METRONOME", "SWIFT", "DREAM_EATER",
      "REST", "THUNDER_WAVE", "PSYWAVE", "SUBSTITUTE", "CONFUSION", "PSYBEAM", "FLASH",
    },
  },
  HYPNO = {
    start = { "POUND", "HYPNOSIS" },
    learn = {
      { 12, "DISABLE" }, { 14, "CONFUSION" }, { 30, "PSYBEAM" }, { 39, "MEDITATE" },
      { 46, "PSYCHIC_M" },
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
      { 10, "WATER_GUN" }, { 22, "VICEGRIP" }, { 30, "PINCER_SNAP" },
      { 34, "CRABHAMMER" }, { 36, "SLASH" }, { 40, "HARDEN" }, { 56, "GUILLOTINE" },
    },
    machines = {
      "SWORDS_DANCE", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "BUBBLEBEAM",
      "WATER_GUN", "ICE_BEAM", "BLIZZARD", "RAGE", "DIG", "MIMIC", "DOUBLE_TEAM",
      "REFLECT", "BIDE", "SKULL_BASH", "REST", "SUBSTITUTE", "TREMOR", "HYDRO_PUMP",
      "HEADBUTT", "SLASH", "THRASH", "AURORA_BEAM", "CUT", "SURF", "STRENGTH",
    },
  },
  KINGLER = {
    start = { "BUBBLE", "LEER" },
    learn = {
      { 10, "WATER_GUN" }, { 22, "VICEGRIP" }, { 30, "STOMP" }, { 32, "PINCER_SNAP" },
      { 36, "CRABHAMMER" }, { 38, "SLASH" }, { 42, "HARDEN" }, { 50, "TIDEBREAKER" },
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
    start = { "TACKLE", "THUNDERSHOCK", "SCREECH" },
    learn = {
      { 13, "SONICBOOM" }, { 22, "SWIFT" }, { 28, "STATIC_BURST" },
      { 30, "LIGHT_SCREEN" }, { 40, "SELFDESTRUCT" }, { 44, "THUNDERBOLT" },
      { 50, "EXPLOSION" }, { 54, "THUNDER" },
    },
    machines = {
      "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "RAGE", "THUNDERBOLT",
      "THUNDER", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "SELFDESTRUCT", "SWIFT",
      "SKULL_BASH", "REST", "THUNDER_WAVE", "EXPLOSION", "SUBSTITUTE", "THUNDERSHOCK",
      "STATIC_BURST", "HEADBUTT", "THRASH", "FLASH",
    },
  },
  ELECTRODE = {
    start = { "TACKLE", "THUNDERSHOCK", "SCREECH" },
    learn = {
      { 13, "SONICBOOM" }, { 22, "SWIFT" }, { 28, "STATIC_BURST" },
      { 30, "LIGHT_SCREEN" }, { 42, "SELFDESTRUCT" }, { 46, "THUNDERBOLT" },
      { 52, "EXPLOSION" }, { 56, "THUNDER" },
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
      { 4, "ABSORB" }, { 12, "CONFUSION" }, { 24, "MEGA_DRAIN" }, { 26, "REFLECT" },
      { 28, "LEECH_SEED" }, { 30, "PSYBEAM" }, { 32, "STUN_SPORE" },
      { 37, "POISONPOWDER" }, { 44, "PSYCHIC_M" }, { 46, "SOLARBEAM" },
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
    learn = {
      { 6, "ABSORB" }, { 14, "CONFUSION" }, { 26, "MEGA_DRAIN" }, { 28, "REFLECT" },
      { 30, "LEECH_SEED" }, { 32, "STOMP" }, { 34, "PSYBEAM" }, { 36, "STUN_SPORE" },
      { 39, "POISONPOWDER" }, { 46, "PSYCHIC_M" }, { 48, "SOLARBEAM" },
      { 50, "SLEEP_POWDER" },
    },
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
      { 12, "RAGE" }, { 16, "TREMOR" }, { 25, "LEER" }, { 30, "HEADBUTT" },
      { 32, "BONEMERANG" }, { 34, "FOCUS_ENERGY" }, { 36, "DIG" }, { 46, "THRASH" },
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
    start = { "BONE_CLUB", "GROWL" },
    learn = {
      { 12, "RAGE" }, { 16, "TREMOR" }, { 25, "LEER" }, { 32, "HEADBUTT" },
      { 34, "BONEMERANG" }, { 36, "FOCUS_ENERGY" }, { 38, "DIG" }, { 48, "THRASH" },
      { 52, "EARTHQUAKE" },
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
    start = { "LOW_KICK", "MEDITATE" },
    learn = {
      { 10, "ROLLING_KICK" }, { 22, "DOUBLE_KICK" }, { 24, "JUMP_KICK" },
      { 26, "KARATE_CHOP" }, { 28, "STOMP" }, { 38, "HI_JUMP_KICK" },
      { 42, "MANTIS_BLOW" }, { 43, "FOCUS_ENERGY" }, { 46, "SUBMISSION" },
      { 50, "MEGA_KICK" }, { 53, "HAMMER_KICK" },
    },
    machines = {
      "MEGA_PUNCH", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "HYPER_BEAM", "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE", "MIMIC",
      "DOUBLE_TEAM", "BIDE", "METRONOME", "SWIFT", "SKULL_BASH", "REST", "SUBSTITUTE",
      "THRASH", "STRENGTH",
    },
  },
  HITMONCHAN = {
    start = { "LOW_KICK", "AGILITY" },
    learn = {
      { 13, "COMET_PUNCH" }, { 22, "KARATE_CHOP" }, { 28, "COUNTER" },
      { 34, "FIRE_PUNCH" }, { 36, "ICE_PUNCH" }, { 38, "THUNDERPUNCH" },
      { 40, "MEGA_PUNCH" }, { 42, "MANTIS_BLOW" }, { 46, "SUBMISSION" },
    },
    machines = {
      "MEGA_PUNCH", "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE",
      "HYPER_BEAM", "SUBMISSION", "COUNTER", "SEISMIC_TOSS", "RAGE", "MIMIC",
      "DOUBLE_TEAM", "BIDE", "METRONOME", "SWIFT", "SKULL_BASH", "REST", "SUBSTITUTE",
      "THRASH", "FIRE_PUNCH", "ICE_PUNCH", "THUNDERPUNCH", "STRENGTH",
    },
  },
  LICKITUNG = {
    start = { "TACKLE" },
    learn = {
      { 8, "WRAP" }, { 22, "SLAM" }, { 24, "SWIFT" }, { 26, "DOUBLE_KICK" },
      { 28, "STOMP" }, { 30, "HEADBUTT" }, { 40, "BODY_SLAM" },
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
    start = { "TACKLE" },
    learn = {
      { 6, "SMOG" }, { 8, "ACID" }, { 30, "SLUDGE" }, { 37, "SMOKESCREEN" },
      { 40, "SELFDESTRUCT" }, { 45, "HAZE" }, { 50, "EXPLOSION" },
    },
    machines = {
      "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "RAGE", "MIMIC", "DOUBLE_TEAM",
      "BIDE", "SELFDESTRUCT", "SKULL_BASH", "REST", "EXPLOSION", "SUBSTITUTE",
      "SLUDGE",
    },
  },
  WEEZING = {
    start = { "TACKLE" },
    learn = {
      { 6, "SMOG" }, { 8, "ACID" }, { 30, "SLUDGE" }, { 39, "SMOKESCREEN" },
      { 42, "SELFDESTRUCT" }, { 47, "HAZE" }, { 52, "EXPLOSION" },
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
    start = { "ROCK_THROW" },
    learn = {
      { 13, "FURY_ATTACK" }, { 16, "TREMOR" }, { 28, "STOMP" }, { 30, "BOULDER_BASH" },
      { 34, "DIG" }, { 36, "HORN_ATTACK" }, { 38, "TAIL_WHIP" }, { 40, "TAKE_DOWN" },
      { 42, "ROCK_SLIDE" }, { 50, "LEER" }, { 52, "EARTHQUAKE" }, { 56, "HORN_DRILL" },
    },
    machines = {
      "SWORDS_DANCE", "MEGA_KICK", "TOXIC", "HORN_DRILL", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "RAGE", "EARTHQUAKE", "FISSURE", "DIG", "MIMIC", "DOUBLE_TEAM",
      "REFLECT", "BIDE", "SKULL_BASH", "REST", "ROCK_SLIDE", "SUBSTITUTE", "TREMOR",
      "ROCK_THROW", "BOULDER_BASH", "HEADBUTT", "THRASH", "STRENGTH",
    },
  },
  RHYDON = {
    start = { "ROCK_THROW" },
    learn = {
      { 13, "FURY_ATTACK" }, { 16, "TREMOR" }, { 28, "STOMP" }, { 30, "BOULDER_BASH" },
      { 34, "DIG" }, { 36, "HORN_ATTACK" }, { 38, "TAIL_WHIP" }, { 40, "TAKE_DOWN" },
      { 42, "ROCK_SLIDE" }, { 52, "LEER" }, { 54, "EARTHQUAKE" }, { 58, "HORN_DRILL" },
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
    start = { "POUND" },
    learn = {
      { 13, "DOUBLESLAP" }, { 22, "SWIFT" }, { 24, "SING" }, { 30, "GROWL" },
      { 36, "EGG_BOMB" }, { 38, "MINIMIZE" }, { 44, "DEFENSE_CURL" },
      { 52, "DOUBLE_EDGE" },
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
    start = { "ABSORB" },
    learn = {
      { 6, "CONSTRICT" }, { 8, "BIND" }, { 22, "SLAM" }, { 24, "MEGA_DRAIN" },
      { 32, "POISONPOWDER" }, { 36, "STUN_SPORE" }, { 39, "SLEEP_POWDER" },
      { 46, "SOLARBEAM" }, { 49, "GROWTH" },
    },
    machines = {
      "TOXIC", "TAKE_DOWN", "DOUBLE_EDGE", "HYPER_BEAM", "RAGE", "MEGA_DRAIN",
      "SOLARBEAM", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "REST", "SUBSTITUTE",
      "ABSORB", "CUT",
    },
  },
  KANGASKHAN = {
    start = { "TACKLE" },
    learn = {
      { 12, "RAGE" }, { 14, "COMET_PUNCH" }, { 22, "BITE" }, { 24, "DOUBLE_KICK" },
      { 26, "DIZZY_PUNCH" }, { 30, "HEADBUTT" }, { 32, "TAIL_WHIP" },
      { 34, "MEGA_PUNCH" }, { 40, "BODY_SLAM" }, { 42, "LEER" },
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
      { 10, "WATER_GUN" }, { 19, "SMOKESCREEN" }, { 24, "LEER" },
      { 26, "DRAGON_RAGE" }, { 28, "BUBBLEBEAM" }, { 37, "AGILITY" },
      { 40, "ICE_BEAM" }, { 46, "CYCLONE" }, { 48, "WYRM_BREATH" },
      { 54, "HYDRO_PUMP" },
    },
    machines = {
      "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "BUBBLEBEAM", "WATER_GUN",
      "ICE_BEAM", "BLIZZARD", "RAGE", "DRAGON_RAGE", "MIMIC", "DOUBLE_TEAM", "BIDE",
      "SWIFT", "REST", "SUBSTITUTE", "HYDRO_PUMP", "WYRM_BREATH", "AURORA_BEAM",
      "SURF",
    },
  },
  SEADRA = {
    start = { "BUBBLE" },
    learn = {
      { 10, "WATER_GUN" }, { 19, "SMOKESCREEN" }, { 24, "LEER" },
      { 26, "DRAGON_RAGE" }, { 28, "BUBBLEBEAM" }, { 39, "AGILITY" },
      { 42, "ICE_BEAM" }, { 48, "CYCLONE" }, { 50, "WYRM_BREATH" },
      { 56, "HYDRO_PUMP" },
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
      { 13, "FURY_ATTACK" }, { 24, "BUBBLEBEAM" }, { 34, "HORN_ATTACK" },
      { 36, "WATERFALL" }, { 54, "AGILITY" }, { 56, "HORN_DRILL" },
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
      { 13, "FURY_ATTACK" }, { 24, "BUBBLEBEAM" }, { 36, "HORN_ATTACK" },
      { 38, "WATERFALL" }, { 56, "AGILITY" }, { 58, "HORN_DRILL" },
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
      { 10, "WATER_GUN" }, { 22, "HARDEN" }, { 24, "SWIFT" }, { 26, "BUBBLEBEAM" },
      { 28, "RECOVER" }, { 36, "DREAM_EATER" }, { 38, "MINIMIZE" },
      { 42, "LIGHT_SCREEN" }, { 54, "HYDRO_PUMP" },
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
    start = { "BUBBLE", "TACKLE" },
    learn = {
      { 12, "WATER_GUN" }, { 24, "HARDEN" }, { 26, "SWIFT" }, { 28, "BUBBLEBEAM" },
      { 30, "RECOVER" }, { 32, "CONFUSION" }, { 34, "PSYBEAM" }, { 38, "DREAM_EATER" },
      { 40, "MINIMIZE" }, { 44, "LIGHT_SCREEN" }, { 46, "PSYCHIC_M" },
      { 56, "HYDRO_PUMP" },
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
      { 13, "DOUBLESLAP" }, { 23, "LIGHT_SCREEN" }, { 28, "PSYBEAM" },
      { 39, "MEDITATE" }, { 44, "PSYCHIC_M" }, { 47, "SUBSTITUTE" },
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
      { 24, "DOUBLE_TEAM" }, { 26, "SCYTHE_RUSH" }, { 35, "SWORDS_DANCE" },
      { 37, "SLASH" }, { 42, "AGILITY" }, { 43, "MANTIS_BLOW" }, { 56, "SKY_ATTACK" },
    },
    machines = {
      "RAZOR_WIND", "SWORDS_DANCE", "WHIRLWIND", "TOXIC", "BODY_SLAM", "TAKE_DOWN",
      "DOUBLE_EDGE", "HYPER_BEAM", "RAGE", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE",
      "SWIFT", "SKULL_BASH", "SKY_ATTACK", "REST", "SUBSTITUTE", "SLASH", "THRASH",
      "WING_ATTACK", "JETSTREAM", "SCYTHE_RUSH", "CUT",
    },
  },
  JYNX = {
    start = { "POUND", "LICK", "LOVELY_KISS" },
    learn = {
      { 12, "CONFUSION" }, { 14, "DOUBLESLAP" }, { 28, "AURORA_BEAM" },
      { 30, "PSYBEAM" }, { 34, "ICE_PUNCH" }, { 40, "BODY_SLAM" }, { 42, "ICE_BEAM" },
      { 44, "PSYCHIC_M" }, { 54, "BLIZZARD" },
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
    start = { "THUNDERSHOCK", "LEER" },
    learn = {
      { 8, "QUICK_ATTACK" }, { 22, "BITE" }, { 28, "STATIC_BURST" },
      { 34, "THUNDERPUNCH" }, { 36, "MEGA_PUNCH" }, { 38, "SCREECH" },
      { 44, "THUNDERBOLT" }, { 49, "LIGHT_SCREEN" }, { 54, "THUNDER" },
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
    start = { "SMOG" },
    learn = {
      { 7, "EMBER" }, { 18, "FIRE_SPIN" }, { 34, "FIRE_PUNCH" }, { 36, "LEER" },
      { 38, "SLASH" }, { 40, "FLAMETHROWER" }, { 41, "BOILOVER" },
      { 48, "SMOKESCREEN" },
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
      { 26, "SEISMIC_TOSS" }, { 30, "PINCER_SNAP" }, { 36, "FOCUS_ENERGY" },
      { 38, "SLASH" }, { 42, "MANTIS_BLOW" }, { 43, "HARDEN" }, { 54, "SWORDS_DANCE" },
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
      { 12, "RAGE" }, { 22, "DOUBLE_KICK" }, { 28, "TAIL_WHIP" }, { 30, "STOMP" },
      { 32, "HEADBUTT" }, { 35, "LEER" }, { 40, "BODY_SLAM" }, { 42, "TAKE_DOWN" },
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
    learn = {
      { 15, "TACKLE" },
    },
    machines = {
      "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "BUBBLEBEAM", "WATER_GUN",
      "RAGE", "MIMIC", "DOUBLE_TEAM", "BIDE", "REST", "SUBSTITUTE", "HYDRO_PUMP",
    },
  },
  GYARADOS = {
    start = { "TACKLE" },
    learn = {
      { 15, "TACKLE" }, { 24, "BITE" }, { 26, "DRAGON_RAGE" }, { 34, "LEER" },
      { 40, "BODY_SLAM" }, { 46, "CYCLONE" }, { 50, "TIDEBREAKER" },
      { 54, "WYRM_WRATH" }, { 56, "HYDRO_PUMP" }, { 62, "HYPER_BEAM" },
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
    start = { "BUBBLE", "GROWL" },
    learn = {
      { 10, "WATER_GUN" }, { 16, "SING" }, { 20, "MIST" }, { 24, "BUBBLEBEAM" },
      { 28, "AURORA_BEAM" }, { 31, "CONFUSE_RAY" }, { 40, "BODY_SLAM" },
      { 42, "ICE_BEAM" }, { 54, "BLIZZARD" }, { 56, "HYDRO_PUMP" },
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
      { 8, "QUICK_ATTACK" }, { 22, "BITE" }, { 24, "SWIFT" }, { 31, "TAIL_WHIP" },
      { 40, "BODY_SLAM" }, { 42, "TAKE_DOWN" },
    },
    machines = {
      "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "RAGE", "MIMIC", "DOUBLE_TEAM",
      "BIDE", "SWIFT", "REST", "SUBSTITUTE",
    },
  },
  VAPOREON = {
    start = { "TACKLE", "BUBBLE", "WATER_GUN", "SAND_ATTACK" },
    learn = {
      { 10, "QUICK_ATTACK" }, { 24, "BITE" }, { 31, "BUBBLEBEAM" },
      { 33, "TAIL_WHIP" }, { 44, "ACID_ARMOR" }, { 46, "TAKE_DOWN" }, { 48, "HAZE" },
      { 50, "MIST" }, { 56, "HYDRO_PUMP" },
    },
    machines = {
      "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "BUBBLEBEAM", "WATER_GUN",
      "ICE_BEAM", "BLIZZARD", "HYPER_BEAM", "RAGE", "MIMIC", "DOUBLE_TEAM", "BIDE",
      "SWIFT", "REST", "SUBSTITUTE", "HYDRO_PUMP", "AURORA_BEAM", "SURF",
    },
  },
  JOLTEON = {
    start = { "TACKLE", "THUNDERSHOCK", "SAND_ATTACK" },
    learn = {
      { 10, "QUICK_ATTACK" }, { 24, "BITE" }, { 31, "PIN_MISSILE" },
      { 33, "DOUBLE_KICK" }, { 35, "STATIC_BURST" }, { 37, "TAIL_WHIP" },
      { 42, "THUNDER_WAVE" }, { 44, "TAKE_DOWN" }, { 46, "AGILITY" },
      { 48, "THUNDERBOLT" }, { 56, "THUNDER" },
    },
    machines = {
      "MEGA_KICK", "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "HYPER_BEAM",
      "RAGE", "THUNDERBOLT", "THUNDER", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE",
      "SWIFT", "REST", "THUNDER_WAVE", "SUBSTITUTE", "THUNDERSHOCK", "STATIC_BURST",
      "FLASH",
    },
  },
  FLAREON = {
    start = { "TACKLE", "EMBER", "RAGE", "SAND_ATTACK" },
    learn = {
      { 10, "QUICK_ATTACK" }, { 24, "BITE" }, { 31, "FIRE_SPIN" }, { 33, "TAIL_WHIP" },
      { 38, "CINDER_RUSH" }, { 40, "BOILOVER" }, { 42, "FLAMETHROWER" },
      { 44, "LEER" }, { 46, "TAKE_DOWN" },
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
      { 12, "CONFUSION" }, { 22, "SWIFT" }, { 28, "RECOVER" }, { 30, "PSYBEAM" },
      { 32, "TRI_ATTACK" }, { 35, "AGILITY" },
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
    start = { "BUBBLE", "WITHDRAW" },
    learn = {
      { 10, "WATER_GUN" }, { 24, "BUBBLEBEAM" }, { 30, "BOULDER_BASH" },
      { 39, "LEER" }, { 54, "HYDRO_PUMP" },
    },
    machines = {
      "TOXIC", "BODY_SLAM", "TAKE_DOWN", "DOUBLE_EDGE", "BUBBLEBEAM", "WATER_GUN",
      "ICE_BEAM", "BLIZZARD", "RAGE", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE",
      "SKULL_BASH", "REST", "ROCK_SLIDE", "SUBSTITUTE", "ROCK_THROW", "BOULDER_BASH",
      "HYDRO_PUMP", "HEADBUTT", "AURORA_BEAM", "SURF",
    },
  },
  OMASTAR = {
    start = { "BUBBLE", "WITHDRAW" },
    learn = {
      { 10, "WATER_GUN" }, { 24, "BUBBLEBEAM" }, { 30, "BOULDER_BASH" },
      { 39, "LEER" }, { 56, "HYDRO_PUMP" },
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
      { 4, "ABSORB" }, { 12, "ROCK_THROW" }, { 16, "LEECH_LIFE" },
      { 30, "BOULDER_BASH" }, { 36, "SLASH" }, { 42, "ROCK_SLIDE" }, { 44, "LEER" },
      { 54, "HYDRO_PUMP" },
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
    start = { "SCRATCH", "HARDEN" },
    learn = {
      { 4, "ABSORB" }, { 12, "ROCK_THROW" }, { 16, "LEECH_LIFE" },
      { 30, "BOULDER_BASH" }, { 36, "SLASH" }, { 41, "WATERFALL" },
      { 42, "SCYTHE_RUSH" }, { 44, "ROCK_SLIDE" }, { 46, "LEER" },
      { 56, "HYDRO_PUMP" },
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
    start = { "ROCK_THROW", "AGILITY" },
    learn = {
      { 22, "WING_ATTACK" }, { 24, "BITE" }, { 30, "BOULDER_BASH" },
      { 33, "SUPERSONIC" }, { 40, "TAKE_DOWN" }, { 42, "ROCK_SLIDE" },
      { 52, "WYRM_WRATH" }, { 56, "SKY_ATTACK" }, { 60, "HYPER_BEAM" },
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
    start = { "TACKLE", "AMNESIA", "REST" },
    learn = {
      { 12, "ROCK_THROW" }, { 30, "HEADBUTT" }, { 40, "BODY_SLAM" },
      { 52, "DOUBLE_EDGE" }, { 60, "HYPER_BEAM" },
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
    start = { "PECK", "GUST" },
    learn = {
      { 8, "QUICK_ATTACK" }, { 20, "JETSTREAM" }, { 28, "AURORA_BEAM" },
      { 36, "RAZOR_WIND" }, { 40, "ICE_BEAM" }, { 54, "BLIZZARD" }, { 56, "AGILITY" },
      { 60, "MIST" },
    },
    machines = {
      "RAZOR_WIND", "WHIRLWIND", "TOXIC", "TAKE_DOWN", "DOUBLE_EDGE", "ICE_BEAM",
      "BLIZZARD", "HYPER_BEAM", "RAGE", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE",
      "SWIFT", "SKULL_BASH", "SKY_ATTACK", "REST", "SUBSTITUTE", "WING_ATTACK",
      "JETSTREAM", "DRILL_PECK", "AURORA_BEAM", "FLY",
    },
  },
  ZAPDOS = {
    start = { "THUNDERSHOCK", "GUST" },
    learn = {
      { 13, "SONICBOOM" }, { 20, "JETSTREAM" }, { 28, "STATIC_BURST" },
      { 34, "DRILL_PECK" }, { 36, "RAZOR_WIND" }, { 44, "THUNDERBOLT" },
      { 54, "THUNDER" }, { 56, "AGILITY" }, { 60, "LIGHT_SCREEN" },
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
    start = { "PECK", "GUST" },
    learn = {
      { 7, "EMBER" }, { 18, "FIRE_SPIN" }, { 20, "JETSTREAM" }, { 36, "RAZOR_WIND" },
      { 40, "FLAMETHROWER" }, { 41, "BOILOVER" }, { 51, "LEER" }, { 54, "FIRE_BLAST" },
      { 56, "AGILITY" }, { 58, "SKY_ATTACK" },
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
      { 10, "THUNDER_WAVE" }, { 20, "AGILITY" }, { 22, "SLAM" }, { 24, "DRAGON_RAGE" },
      { 40, "BODY_SLAM" }, { 41, "BOILOVER" }, { 44, "WYRM_BREATH" },
      { 46, "CYCLONE" },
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
    start = { "WRAP", "LEER" },
    learn = {
      { 10, "THUNDER_WAVE" }, { 20, "AGILITY" }, { 22, "SLAM" }, { 24, "DRAGON_RAGE" },
      { 42, "BODY_SLAM" }, { 43, "BOILOVER" }, { 46, "WYRM_BREATH" },
      { 48, "CYCLONE" },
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
    start = { "WRAP", "LEER" },
    learn = {
      { 10, "THUNDER_WAVE" }, { 20, "AGILITY" }, { 22, "SLAM" }, { 24, "DRAGON_RAGE" },
      { 42, "BODY_SLAM" }, { 43, "BOILOVER" }, { 46, "WYRM_BREATH" },
      { 48, "CYCLONE" }, { 56, "WYRM_WRATH" }, { 58, "WATERFALL" },
      { 60, "TIDEBREAKER" }, { 62, "SKY_ATTACK" }, { 64, "HYPER_BEAM" },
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
    start = { "CONFUSION", "DISABLE" },
    learn = {
      { 22, "SWIFT" }, { 26, "DREAD_GAZE" }, { 28, "PSYBEAM" }, { 44, "PSYCHIC_M" },
      { 63, "BARRIER" }, { 70, "RECOVER" }, { 81, "AMNESIA" },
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
