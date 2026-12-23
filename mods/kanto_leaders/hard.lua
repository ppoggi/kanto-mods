-- Hard Mode: someone in the Indigo Plateau lobby offers it to a Champion.
return function(mod, rematches)
  local ListMenu = require("src.ui.ListMenu")
  local Menu = require("src.ui.Menu")
  local TextBox = require("src.render.TextBox")
  local romText = require("src.core.RomText")

  local LOBBY = "INDIGO_PLATEAU_LOBBY"
  local TEXT = "TEXT_KANTOLEADERS_HARD_MODE"
  local ELITE_ROOMS = {
    LORELEIS_ROOM = true, BRUNOS_ROOM = true, AGATHAS_ROOM = true, LANCES_ROOM = true,
    CHAMPIONS_ROOM = true, HALL_OF_FAME = true,
  }

  local map = mod.content.maps:get(LOBBY)
  if map then
    local objects, index = {}, 0
    for i, object in ipairs(map.objects or {}) do
      objects[i], index = object, math.max(index, object.index or 0)
    end
    objects[#objects + 1] = { index = index + 1, name = "KANTOLEADERS_HARD_MODE", text = TEXT,
      sprite = "SPRITE_COOLTRAINER_M", movement = "STAY", range = "DOWN", x = 9, y = 1 }
    mod.content.maps:patch(LOBBY, { objects = objects })
  end

  local function isHard() return mod.save:get("hard", false) end

  -- It lasts one challenge: it ends wherever the Elite Four's rooms do.
  -- Loading a game saved in the lobby does not end it.
  mod.events:on("map.entered", function(ev)
    if ev.via ~= "boot" and not ELITE_ROOMS[ev.mapId] and isHard() then
      mod.save:set("hard", false)
    end
  end)

  local function say(game, text, after) game.stack:push(TextBox.new(game, text, after)) end

  local function chooseLeader(game, world, done)
    local items = {}
    for i, leader in ipairs(rematches) do items[i] = { value = leader, label = leader.name } end
    items[#items + 1] = { cancel = true, label = romText(game.data, "CancelTextString", nil) }
    local list
    list = ListMenu.new(game, nil, items, {
      dialogue = true, itemBox = true, footer = "Fight who?", onCancel = done,
      onChoose = function(item)
        list:close()
        done()
        if item.cancel then return end
        world:queueScript({ { "start_battle", "trainer", item.value.class, item.value.party } })
      end,
    })
    game.stack:push(list)
  end

  local function offer(game, world, done)
    local items = {}
    local function add(label, run) items[#items + 1] = { label = label, onSelect = run } end
    if isHard() then
      add("NORMAL", function()
        mod.save:set("hard", false)
        say(game, "The ELITE FOUR\nwill go easy.", done)
      end)
    else
      add("ELITE FOUR", function()
        mod.save:set("hard", true)
        say(game, "They will give it\ntheir all. Go on!", done)
      end)
    end
    if #rematches > 0 then
      add("GYM LEADERS", function() chooseLeader(game, world, done) end)
    end
    add(romText(game.data, "CancelTextString", nil), done)
    game.stack:push(Menu.new(game, items, { onCancel = done }))
  end

  mod.hooks:wrap("world.talk", function(next, world, npc)
    local game = mod.world.game
    if not (game and npc.def and npc.def.text == TEXT) then return next(world, npc) end
    npc.frozen = true
    if npc.facePlayer and world.player then npc:facePlayer(world.player) end
    local function done() npc.frozen = false end
    if not (game.save.flags and game.save.flags.EVENT_BEAT_CHAMPION_RIVAL) then
      say(game, "Become CHAMPION,\nthen talk to me.", done)
      return
    end
    say(game, "Want a fight in\nHARD MODE?", function() offer(game, world, done) end)
  end)

  mod.exports.isHard = isHard
  return isHard
end
