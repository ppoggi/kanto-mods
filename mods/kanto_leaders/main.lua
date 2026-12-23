-- Kanto Leaders: gym leaders, the Elite Four and the Champion get better move sets,
-- some new Pokemon and a better way of choosing moves.  Once you are Champion, someone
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

  -- Brock keeps the original choices, except in Hard Mode.
  local layer = ai(mod, function(battle)
    local class = battle.oppClass
    return teams.gyms[class] or teams.elite[class] or class == teams.champion.class
      or isRematch[class] and isRematch[class] == battle.partyIndex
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

  -- ------- the Elite Four and the Champion

  local function party(rows, levelOf)
    local out = {}
    for i, row in ipairs(rows) do
      out[i] = { species = row[1], level = levelOf(row), moves = row[3] }
    end
    return out
  end

  local hardLevels = {} -- class -> slot -> level
  for class, rows in pairs(teams.elite) do
    if trainers:get(class) then
      trainers:patch(class, { aiMods = { layer },
        parties = { party(rows, function(row) return row[2] end) } })
      hardLevels[class] = {}
      for i, row in ipairs(rows) do hardLevels[class][i] = row.hard end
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
    hardLevels[champion.class] = champion.hard
  end

  -- ------- Hard Mode gym leaders are one more party of the same trainer, so the
  -- ------- badge and story that belong to the first are not given again

  local rematches = {} -- { name, class, party }
  for _, rows in ipairs(teams.rematches) do
    local trainer = trainers:get(rows.class)
    if trainer then
      local parties = copy(trainer.parties)
      parties[#parties + 1] = party(rows, function(row) return row[2] end)
      local mods = teams.gyms[rows.class] and {} or copy(trainer.aiMods or {})
      mods[#mods + 1] = layer
      trainers:patch(rows.class, { parties = parties, aiMods = mods })
      isRematch[rows.class] = #parties
      rematches[#rematches + 1] = { name = rows.name, class = rows.class, party = #parties }
    end
  end

  local isHard = hard(mod, rematches)

  mod.hooks:wrap("trainer.party", function(next, class, index, original)
    if isRematch[class] == index then return original end -- no other mod moves its levels
    local team = next(class, index, original)
    local grown = grownMoves[class] and grownMoves[class][index]
    local levels = isHard() and hardLevels[class]
    if not (grown or levels) then return team end
    local out = {}
    for i, slot in ipairs(team) do
      out[i] = {}
      for key, value in pairs(slot) do out[i][key] = value end
      out[i].moves = grown and grown[i] and grown[i][slot.species] or slot.moves
      out[i].level = levels and levels[i] or slot.level
    end
    return out
  end, LAST)

  mod.exports.teams = teams
end
