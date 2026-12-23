-- Every team this mod changes.  Edit this file to rebalance the fights.
--
-- A gym leader's rows follow the original team: only the moves change.  "as" gives
-- the moves to use when Kanto Level Caps has evolved that Pokemon.
-- Elsewhere a row is { species, level, moves }, and "hard" is its Hard Mode level.
return {
  -- Brock comes first and stays as he was.
  gyms = {
    OPP_MISTY = { party = 1,
      { "STARYU", { "WATER_GUN", "AURORA_BEAM", "SWIFT", "HARDEN" } },
      { "STARMIE", { "BUBBLEBEAM", "PSYBEAM", "SWIFT", "RECOVER" } },
    },
    OPP_LT_SURGE = { party = 1,
      { "VOLTORB", { "STATIC_BURST", "SWIFT", "THUNDER_WAVE", "SONICBOOM" } },
      { "PIKACHU", { "STATIC_BURST", "QUICK_ATTACK", "SEISMIC_TOSS", "THUNDER_WAVE" } },
      { "RAICHU", { "THUNDERPUNCH", "SWIFT", "SEISMIC_TOSS", "THUNDER_WAVE" } },
    },
    OPP_ERIKA = { party = 1,
      { "VICTREEBEL", { "RAZOR_LEAF", "SLUDGE", "SLAM", "SLEEP_POWDER" } },
      { "TANGELA", { "MEGA_DRAIN", "SLAM", "BIND", "STUN_SPORE" } },
      { "VILEPLUME", { "PETAL_DANCE", "SLUDGE", "DIG", "STUN_SPORE" } },
    },
    OPP_KOGA = { party = 1,
      { "KOFFING", { "SLUDGE", "TACKLE", "SMOKESCREEN", "SELFDESTRUCT" },
        as = { WEEZING = { "SLUDGE", "BUBBLEBEAM", "THUNDERBOLT", "SMOKESCREEN" } } },
      { "MUK", { "GRIME_SLAM", "EARTHQUAKE", "MEGA_PUNCH", "MINIMIZE" } },
      { "KOFFING", { "SLUDGE", "TACKLE", "TOXIC", "HAZE" },
        as = { WEEZING = { "SLUDGE", "ICE_BEAM", "FIRE_BLAST", "TOXIC" } } },
      { "WEEZING", { "SLUDGE", "ICE_BEAM", "THUNDERBOLT", "SELFDESTRUCT" } },
    },
    OPP_SABRINA = { party = 1,
      { "KADABRA", { "PSYBEAM", "SEISMIC_TOSS", "THUNDER_WAVE", "REFLECT" } },
      { "MR_MIME", { "PSYCHIC_M", "SEISMIC_TOSS", "LIGHT_SCREEN", "SUBSTITUTE" } },
      { "VENOMOTH", { "SCALE_DUST", "SLUDGE", "PSYCHIC_M", "SLEEP_POWDER" } },
      { "ALAKAZAM", { "PSYCHIC_M", "SEISMIC_TOSS", "THUNDER_WAVE", "RECOVER" } },
    },
    OPP_BLAINE = { party = 1,
      { "GROWLITHE", { "CINDER_RUSH", "FLAMETHROWER", "DIG", "TAKE_DOWN" } },
      { "PONYTA", { "FLAMETHROWER", "STOMP", "DOUBLE_KICK", "FIRE_SPIN" } },
      { "RAPIDASH", { "CINDER_RUSH", "BOILOVER", "TAKE_DOWN", "DOUBLE_KICK" } },
      { "ARCANINE", { "CINDER_RUSH", "BOILOVER", "EARTHQUAKE", "TAKE_DOWN" } },
    },
    OPP_GIOVANNI = { party = 3, -- the first two are Team Rocket's fights
      { "RHYHORN", { "EARTHQUAKE", "ROCK_SLIDE", "HORN_ATTACK", "SWORDS_DANCE" } },
      { "DUGTRIO", { "EARTHQUAKE", "ROCK_SLIDE", "SLASH", "SAND_ATTACK" } },
      { "NIDOQUEEN", { "EARTHQUAKE", "SLUDGE", "ICE_BEAM", "BODY_SLAM" } },
      { "NIDOKING", { "EARTHQUAKE", "VENOM_LANCE", "THUNDERBOLT", "ROCK_SLIDE" } },
      { "RHYDON", { "EARTHQUAKE", "ROCK_SLIDE", "DOUBLE_EDGE", "BODY_SLAM" } },
    },
  },

  elite = {
    OPP_LORELEI = {
      { "DEWGONG", 54, { "SURF", "ICE_BEAM", "EARTHQUAKE", "BODY_SLAM" }, hard = 101 },
      { "CLOYSTER", 53, { "SURF", "BLIZZARD", "DOUBLE_EDGE", "EXPLOSION" }, hard = 101 },
      { "SLOWBRO", 54, { "SURF", "PSYCHIC_M", "EARTHQUAKE", "ICE_BEAM" }, hard = 102 },
      { "JYNX", 56, { "ICE_BEAM", "PSYCHIC_M", "HYPER_BEAM", "LOVELY_KISS" }, hard = 102 },
      { "LAPRAS", 56, { "SURF", "ICE_BEAM", "PSYCHIC_M", "EARTHQUAKE" }, hard = 103 },
    },
    OPP_BRUNO = {
      { "PRIMEAPE", 53, { "SUBMISSION", "KARATE_CHOP", "ROCK_SLIDE", "MANTIS_BLOW" }, hard = 102 },
      { "HITMONCHAN", 55, { "SUBMISSION", "THUNDERPUNCH", "ICE_PUNCH", "FIRE_PUNCH" }, hard = 103 },
      { "HITMONLEE", 55, { "HI_JUMP_KICK", "HAMMER_KICK", "MANTIS_BLOW", "MEDITATE" }, hard = 103 },
      { "POLIWRATH", 56, { "SURF", "SUBMISSION", "ICE_BEAM", "EARTHQUAKE" }, hard = 103 },
      { "MACHAMP", 58, { "SUBMISSION", "ROCK_SLIDE", "EARTHQUAKE", "MANTIS_BLOW" }, hard = 104 },
    },
    OPP_AGATHA = {
      { "GENGAR", 56, { "HAUNT", "SLUDGE", "THUNDERBOLT", "ICE_BEAM" }, hard = 104 },
      { "GOLBAT", 56, { "WING_ATTACK", "SLUDGE", "LEECH_LIFE", "MEGA_DRAIN" }, hard = 103 },
      { "WEEZING", 55, { "SLUDGE", "ICE_BEAM", "FIRE_BLAST", "EXPLOSION" }, hard = 104 },
      { "ARBOK", 58, { "VENOM_LANCE", "DIG", "DREAD_GAZE", "GLARE" }, hard = 105 },
      { "GENGAR", 60, { "HAUNT", "SLUDGE", "PSYCHIC_M", "MEGA_DRAIN" }, hard = 106 },
    },
    OPP_LANCE = {
      { "GYARADOS", 58, { "TIDEBREAKER", "CYCLONE", "EARTHQUAKE", "THUNDERBOLT" }, hard = 107 },
      { "CHARIZARD", 56, { "FLAMETHROWER", "WING_ATTACK", "EARTHQUAKE", "WYRM_BREATH" }, hard = 106 },
      { "SEADRA", 56, { "SURF", "WYRM_BREATH", "ICE_BEAM", "SLUDGE" }, hard = 105 },
      { "AERODACTYL", 60, { "ROCK_SLIDE", "WING_ATTACK", "WYRM_WRATH", "DOUBLE_EDGE" }, hard = 108 },
      { "DRAGONITE", 62, { "WYRM_WRATH", "CYCLONE", "CINDER_RUSH", "EARTHQUAKE" }, hard = 110 },
    },
  },

  -- The Champion keeps his three teams, which depend on your starter.
  champion = {
    class = "OPP_RIVAL3",
    hard = { 109, 108, 109, 110, 111, 112 },
    moves = {
      PIDGEOT = { "DRILL_PECK", "DOUBLE_EDGE", "JETSTREAM", "TOXIC" },
      ALAKAZAM = { "PSYCHIC_M", "HYPER_BEAM", "THUNDER_WAVE", "REFLECT" },
      RHYDON = { "EARTHQUAKE", "ROCK_SLIDE", "DOUBLE_EDGE", "BODY_SLAM" },
      ARCANINE = { "CINDER_RUSH", "FIRE_BLAST", "EARTHQUAKE", "DOUBLE_EDGE" },
      EXEGGUTOR = { "PSYCHIC_M", "MEGA_DRAIN", "EARTHQUAKE", "SLEEP_POWDER" },
      GYARADOS = { "TIDEBREAKER", "CYCLONE", "EARTHQUAKE", "ICE_BEAM" },
      BLASTOISE = { "SURF", "ICE_BEAM", "EARTHQUAKE", "DOUBLE_EDGE" },
      VENUSAUR = { "RAZOR_LEAF", "SLUDGE", "EARTHQUAKE", "SLEEP_POWDER" },
      CHARIZARD = { "FIRE_BLAST", "WING_ATTACK", "EARTHQUAKE", "SUBMISSION" },
    },
  },

  -- Hard Mode gym leaders, offered in this order: { class, name, rows as in "elite" }.
  -- With none, the option is not shown.
  rematches = {},
}
