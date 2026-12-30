-- Move tutors: one person per type teaches a Pokemon moves of that type, for a fee.
return function(mod, given)
  local moves, tutors, learnsets = given.moves, given.tutors, given.learnsets
  local ListMenu = require("src.ui.ListMenu")
  local Screens = require("src.ui.Screens")
  local TextBox = require("src.render.TextBox")
  local Font = require("src.render.Font")
  local Strings = require("src.core.Strings")
  local romText = require("src.core.RomText")

  local FIELD_MOVES = { CUT = true, FLY = true, SURF = true, STRENGTH = true, FLASH = true }

  local suits = {} -- move -> set of species it suits but that cannot get it otherwise
  for id, entry in pairs(tutors.extra) do
    suits[id] = {}
    for _, species in ipairs(entry) do suits[id][species] = true end
  end

  -- the Ice tutor stands where the original has nobody
  local NEW_PEOPLE = {
    SEAFOAM_ISLANDS_1F = { name = "KANTOMOVES_ICE_TUTOR", text = "TEXT_KANTOMOVES_ICE_TUTOR",
      sprite = "SPRITE_COOLTRAINER_F", movement = "STAY", range = "DOWN", x = 8, y = 15 },
  }
  for mapId, person in pairs(NEW_PEOPLE) do
    local map = mod.content.maps:get(mapId)
    if map then
      local objects, index = {}, 0
      for i, object in ipairs(map.objects or {}) do
        objects[i], index = object, math.max(index, object.index or 0)
      end
      person.index = index + 1
      objects[#objects + 1] = person
      mod.content.maps:patch(mapId, { objects = objects })
    end
  end

  local before = {} -- species -> what it evolved from
  for id, def in mod.content.pokemon:each() do
    for _, evolution in ipairs(def.evolutions or {}) do
      before[evolution.species] = id
    end
  end

  -- { move, level } rows this Pokemon could be taught, in level order
  local function lessons(data, mon, kind)
    local levels = {}
    local function offer(id, level)
      local move = data.moves[id]
      if move and move.type == kind and not FIELD_MOVES[id] then
        levels[id] = math.min(levels[id] or level, level)
      end
    end
    local species, seen = mon.species, {}
    while species and not seen[species] do
      seen[species] = true
      local def = data.pokemon[species]
      for _, id in ipairs(def and def.level1Moves or {}) do offer(id, 1) end
      for _, row in ipairs(def and def.learnset or {}) do offer(row.move, row.level) end
      local set = learnsets[species]
      for _, row in ipairs(set and set.tutors or {}) do offer(row[2], row[1]) end
      species = before[species]
    end
    for id, species_ in pairs(suits) do
      -- never a cheap way around a TM that is for sale
      local machine = given.machineFor[id]
      if species_[mon.species] and not levels[id] and not (machine and given.onSale[machine]) then
        offer(id, tutors.extra[id].level)
      end
    end
    for _, known in ipairs(mon.moves) do levels[known.id] = nil end
    local rows = {}
    for id, level in pairs(levels) do
      if level <= mon.level then rows[#rows + 1] = { id = id, level = level } end
    end
    table.sort(rows, function(a, b)
      if a.level ~= b.level then return a.level < b.level end
      return a.id < b.id
    end)
    return rows
  end

  local function fee(id)
    return tutors.fees[moves[id] and moves[id].fee or "medium"]
  end

  local function say(game, text, after) game.stack:push(TextBox.new(game, text, after)) end
  local function ask(game, text, answer)
    game.stack:push(TextBox.new(game, text, nil, { choice = answer }))
  end
  local function nameOf(game, mon)
    return mon.nickname or game.data.pokemon[mon.species].name
  end

  local function teach(game, mon, id, done)
    local move = game.data.moves[id]
    local function paid(learned)
      if learned then game.save.money = game.save.money - fee(id) end
      done()
    end
    if #mon.moves < 4 then
      mon.moves[#mon.moves + 1] = { id = id, pp = move.pp }
      require("src.world.PikachuFollower").onMoveLearned(game.save, mon, id)
      game.stack:push(TextBox.new(game,
        romText(game.data, "_LearnedMove1Text", nil, nameOf(game, mon), move.name),
        function() paid(true) end, TextBox.soundOpts(game, "Get_Item1")))
    else
      Screens.push(game, "MoveLearnMenu", mon, id, paid)
    end
  end

  local function pickMove(game, kind, mon, done)
    local rows = lessons(game.data, mon, kind)
    if #rows == 0 then
      say(game, ("Nothing to teach\n%s yet."):format(nameOf(game, mon)), done)
      return
    end
    local items = {}
    for i, row in ipairs(rows) do
      items[i] = { value = row.id, label = game.data.moves[row.id].name,
        price = ("¥%d"):format(fee(row.id)) }
    end
    items[#items + 1] = { cancel = true, label = romText(game.data, "CancelTextString", nil) }
    local list
    local function leave()
      list:close()
      done()
    end
    list = ListMenu.new(game, nil, items, {
      dialogue = true, itemBox = true,
      footer = "Which move?",
      onCancel = done,
      onChoose = function(item)
        if item.cancel then return leave() end
        local price = fee(item.value)
        ask(game, ("%s for\n¥%d. OK?"):format(item.label, price), function(yes)
          if not yes then return end
          if game.save.money < price then
            say(game, romText(game.data, "_PokemartNotEnoughMoneyText", nil))
            return
          end
          list:close()
          teach(game, mon, item.value, done)
        end)
      end,
    })
    -- the shop's money box, which this kind of list leaves to the screen below it
    function list:draw()
      love.graphics.setColor(1, 1, 1, 1)
      Font.drawBox(11, 0, 9, 3)
      love.graphics.rectangle("fill", 13 * 8, 0, 5 * 8, 8)
      love.graphics.setColor(0, 0, 0, 1)
      Font.draw(Strings("MONEY"), 13 * 8, 0)
      local money = ("¥%d"):format(game.save.money)
      Font.draw(money, 152 - Font.width(money), 8)
      ListMenu.draw(self)
    end
    game.stack:push(list)
  end

  local function open(game, tutor)
    if tutor.badge then return (game.save.inventory[tutor.badge] or 0) > 0 end
    return not tutor.flag or (game.save.flags and game.save.flags[tutor.flag]) and true or false
  end

  local byPlace = {}
  for _, tutor in ipairs(tutors.tutors) do
    byPlace[tutor.map .. "/" .. tutor.text] = tutor
    if tutor.also then byPlace[tutor.map .. "/" .. tutor.also] = tutor end
  end

  mod.hooks:wrap("world.talk", function(next, world, npc)
    local tutor = npc.def and byPlace[world.map.id .. "/" .. tostring(npc.def.text)]
    local game = mod.world.game
    if not (tutor and game and open(game, tutor)) then return next(world, npc) end
    local label = tutor.type:gsub("_TYPE$", "")
    npc.frozen = true
    if npc.facePlayer and world.player then npc:facePlayer(world.player) end
    local function finish() npc.frozen = false end
    ask(game, ("Want to learn a\n%s move?"):format(label), function(yes)
      if not yes then
        finish()
        -- the usual words; the person added for this mod has none
        if not tutor.new then world:talkTo(npc) end
        return
      end
      Screens.push(game, "PartyMenu", {
        pickOnly = true, onCancel = finish,
        onSwitch = function(mon) pickMove(game, tutor.type, mon, finish) end,
      })
    end)
  end)

  mod.exports.lessons = lessons
end
