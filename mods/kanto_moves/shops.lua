-- Which TMs the shops sell and for how much.  Selling a TM back pays the same as
-- in the original game, and little for the new ones.
return {
  shops = {
    -- Viridian City: Ground, for the locked gym
    { map = "ViridianMart", clerk = "TEXT_VIRIDIANMART_CLERK", { "TREMOR", 8000 }, { "DIG", 16000 }, { "EARTHQUAKE", 30000 } },
    -- Pewter City: Rock, for Brock
    { map = "PewterMart", clerk = "TEXT_PEWTERMART_CLERK", { "ROCK_THROW", 1500 }, { "BOULDER_BASH", 4000 }, { "ROCK_SLIDE", 9000 } },
    -- Cerulean City: Water, for Misty
    { map = "CeruleanMart", clerk = "TEXT_CERULEANMART_CLERK", { "WATER_GUN", 1500 }, { "BUBBLEBEAM", 4500 }, { "HYDRO_PUMP", 12000 } },
    -- Vermilion City: Electric, for Lt. Surge
    { map = "VermilionMart", clerk = "TEXT_VERMILIONMART_CLERK", { "THUNDERSHOCK", 2000 }, { "STATIC_BURST", 6000 }, { "THUNDERBOLT", 14000 } },
    -- Lavender Town: Ghost, for the Tower
    { map = "LavenderMart", clerk = "TEXT_LAVENDERMART_CLERK", { "LICK", 2000 }, { "DREAD_GAZE", 7000 }, { "HAUNT", 15000 } },
    -- Fuchsia City: Poison, for Koga
    { map = "FuchsiaMart", clerk = "TEXT_FUCHSIAMART_CLERK", { "POISON_STING", 2500 }, { "VENOM_LANCE", 8000 }, { "SLUDGE", 12000 } },
    -- Saffron City: Psychic, for Sabrina
    { map = "SaffronMart", clerk = "TEXT_SAFFRONMART_CLERK", { "CONFUSION", 3000 }, { "PSYBEAM", 9000 }, { "PSYCHIC_M", 18000 } },
    -- Cinnabar Island: Fire, for Blaine
    { map = "CinnabarMart", clerk = "TEXT_CINNABARMART_CLERK", { "EMBER", 3000 }, { "FLAMETHROWER", 14000 }, { "FIRE_BLAST", 20000 } },
    -- Indigo Plateau: Dragon, for Lance
    { map = "IndigoPlateauLobby", clerk = "TEXT_INDIGOPLATEAULOBBY_CLERK", { "DRAGON_RAGE", 8000 }, { "WYRM_WRATH", 20000 }, { "WYRM_BREATH", 25000 } },
    -- Celadon City: Grass, for Erika, and a counter of TMs for everything else
    { map = "CeladonMart2F", clerk = "TEXT_CELADONMART2F_CLERK2", restocks = true,
      { "ABSORB", 2000 }, { "MEGA_DRAIN", 7000 }, { "SOLARBEAM", 15000 },
      { "HEADBUTT", 6000 }, { "SLASH", 9000 }, { "THRASH", 14000 },
      { "WING_ATTACK", 5000 }, { "JETSTREAM", 7000 }, { "DRILL_PECK", 10000 },
      { "AURORA_BEAM", 6000 }, { "ICE_BEAM", 12000 }, { "BLIZZARD", 16000 },
      { "FIRE_PUNCH", 9000 }, { "ICE_PUNCH", 9000 }, { "THUNDERPUNCH", 9000 },
      { "SCYTHE_RUSH", 10000 }, { "GRIME_SLAM", 10000 }, { "WATERFALL", 11000 }, { "CINDER_RUSH", 14000 }, { "TIDEBREAKER", 15000 },
    },
  },

  -- Celadon also sells any TM you have already found, at these prices, unless another
  -- town sells it.
  restock = {
    SWORDS_DANCE = 5000,
    WHIRLWIND = 5000,
    TOXIC = 5000,
    BODY_SLAM = 8000,
    DOUBLE_EDGE = 14000,
    HYPER_BEAM = 14000,
    PAY_DAY = 8000,
    COUNTER = 8000,
    SEISMIC_TOSS = 8000,
    RAGE = 5000,
    THUNDER = 14000,
    FISSURE = 14000,
    TELEPORT = 5000,
    MIMIC = 5000,
    BIDE = 8000,
    METRONOME = 5000,
    SELFDESTRUCT = 14000,
    SWIFT = 8000,
    SKULL_BASH = 8000,
    SOFTBOILED = 5000,
    DREAM_EATER = 14000,
    SKY_ATTACK = 8000,
    REST = 5000,
    THUNDER_WAVE = 5000,
    PSYWAVE = 8000,
    EXPLOSION = 14000,
    TRI_ATTACK = 8000,
    SUBSTITUTE = 5000,
  },
}
