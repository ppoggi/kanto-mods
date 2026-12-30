-- Kanto Leaders: gym leaders, the rival, the Elite Four and the Champion get better move
-- sets, some new Pokemon and a better way of choosing moves.  Once you are Champion, someone
-- at the Indigo Plateau offers them again above level 100.  The teams are in teams.lua.
return function(mod)
  local function read(name)
    local chunk, problem = load(mod:read(name) or "", "@" .. mod.path .. "/" .. name)
    local ok, result = pcall(chunk or error, problem)
    if ok and result then return result end
    mod.log:error("%s could not be read, fix it and restart: %s", name, tostring(result))
  end
  local teams, ai, hard = read("teams.lua"), read("ai.lua"), read("hard.lua")
  if not (teams and ai and hard) then return end

  local LAST = 100 -- after every other mod's change to a team
  local trainers = mod.content.trainers
  local isRematch = {} -- class -> the party of its Hard Mode fight
  local isRival = {}
  for _, class in ipairs(teams.rival.classes) do isRival[class] = true end

  -- the first rival battle, with one Pokemon each, is left to Kanto Moves
  local function isFirstBattle(class, index)
    local trainer = trainers:get(class)
    return #(trainer and trainer.parties[index] or {}) <= 1
  end

  -- Brock keeps the original choices, except in Hard Mode.
  local layer = ai(mod, function(battle)
    local class = battle.oppClass
    return teams.gyms[class] or teams.elite[class] or class == teams.champion.class
      or isRematch[class] and isRematch[class] == battle.partyIndex
      or isRival[class] and not isFirstBattle(class, battle.partyIndex)
  end)

  local function copy(list)
    local out = {}
    for i, value in ipairs(list) do out[i] = value end
    return out
  end

  -- ------- gym leaders: the original team with new moves

  local grownMoves = {} -- class -> party -> slot -> species -> moves
  for class, rows in pairs(teams.gyms) do
    local trainer = trainers:get(class)
    local party = trainer and trainer.parties[rows.party]
    if party then
      local new, grown = {}, {}
      for i, slot in ipairs(party) do
        local row = rows[i]
        new[i] = { species = slot.species, level = slot.level, moves = slot.moves }
        if row and row[1] == slot.species then
          new[i].moves, grown[i] = row[2], row.as
        else -- another version of the game, or another mod's team
          mod.log:warn("%s has %s in place %d, so its moves are left alone", class, slot.species, i)
        end
      end
      local parties = copy(trainer.parties)
      parties[rows.party] = new
      grownMoves[class] = { [rows.party] = grown }
      trainers:patch(class, { parties = parties, aiMods = { layer } })
    end
  end

  -- ------- the rival: the original team, with moves that suit its levels

  for class in pairs(isRival) do
    local trainer = trainers:get(class)
    if trainer then
      local mods = copy(trainer.aiMods or {})
      mods[#mods + 1] = layer
      trainers:patch(class, { aiMods = mods })
    end
  end

  local function rivalMoves(species, level)
    local moves
    for _, row in ipairs(teams.rival.moves[species] or {}) do
      if level >= row[1] then moves = row[2] end
    end
    return moves
  end

  -- ------- the Elite Four and the Champion

  local function party(rows, levelOf, isHardTeam)
    local out = {}
    for i, row in ipairs(rows) do
      out[i] = { species = row[1], level = levelOf(row),
        moves = isHardTeam and row.hardMoves or row[3] }
    end
    return out
  end

  local function usual(row) return row[2] end
  local hardTeams = {} -- class -> party -> its Hard Mode team
  for class, rows in pairs(teams.elite) do
    if trainers:get(class) then
      trainers:patch(class, { aiMods = { layer },
        parties = { party(rows, usual) } })
      local other = teams.hardTeams[class]
      hardTeams[class] = { other and party(other, usual)
        or party(rows, function(row) return row.hard end, true) }
    end
  end

  local champion = teams.champion
  local rival = trainers:get(champion.class)
  if rival then
    local parties = {}
    for i, old in ipairs(rival.parties) do
      parties[i] = {}
      for j, slot in ipairs(old) do
        parties[i][j] = { species = slot.species, level = slot.level,
          moves = champion.moves[slot.species] or slot.moves }
      end
    end
    trainers:patch(champion.class, { aiMods = { layer }, parties = parties })
    hardTeams[champion.class] = {}
    for i, rows in ipairs(champion.hard) do
      local team = party(rows, usual)
      for _, slot in ipairs(team) do slot.moves = champion.moves[slot.species] end
      hardTeams[champion.class][i] = team
    end
  end

  -- ------- Hard Mode gym leaders are one more party of the same trainer, so the
  -- ------- badge and story that belong to the first are not given again

  local rematches = {} -- { name, class, party }
  for _, rows in ipairs(teams.rematches) do
    local trainer = trainers:get(rows.class)
    if trainer then
      local parties = copy(trainer.parties)
      parties[#parties + 1] = party(rows, usual)
      local mods = teams.gyms[rows.class] and {} or copy(trainer.aiMods or {})
      mods[#mods + 1] = layer
      trainers:patch(rows.class, { parties = parties, aiMods = mods })
      isRematch[rows.class] = #parties
      rematches[#rematches + 1] = { name = rows.name, class = rows.class, party = #parties }
    end
  end

  local isHard = hard(mod, rematches)

  mod.hooks:wrap("trainer.party", function(next, class, index, original)
    -- no other mod moves the levels of a Hard Mode fight
    if isRematch[class] == index then return original end
    local harder = isHard() and hardTeams[class] and hardTeams[class][index]
    if harder then return harder end
    local team = next(class, index, original)
    local grown = grownMoves[class] and grownMoves[class][index]
    local rivals = isRival[class] and not isFirstBattle(class, index)
    if not (grown or rivals) then return team end
    local out = {}
    for i, slot in ipairs(team) do
      out[i] = {}
      for key, value in pairs(slot) do out[i][key] = value end
      out[i].moves = rivals and rivalMoves(slot.species, slot.level)
        or grown and grown[i] and grown[i][slot.species] or slot.moves
    end
    return out
  end, LAST)

  mod.exports.teams = teams
end
