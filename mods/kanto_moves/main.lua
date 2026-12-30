-- Kanto Moves: rebalanced and new moves, who learns them, and where to get them.
--
--   moves.lua       every move's type, category and numbers
--   effects.lua     what the changed and new moves do in battle
--   learnsets.lua   what each Pokemon learns
--   shops.lua       TMs for sale
--   tutors.lua      who teaches which type
--   show.lua        move details in battle and on the status screen
return function(mod)
  local function fail(file, problem)
    mod.log:error("%s could not be read, fix it and restart: %s", file, tostring(problem))
  end

  local function read(file)
    local chunk, problem = load(mod:read(file) or "", "@" .. mod.path .. "/" .. file)
    local ok, value = pcall(chunk or error, problem)
    if ok and value ~= nil then return value end
    fail(file, value or "it is empty or missing")
  end

  local files = {}
  for _, name in ipairs({ "moves", "effects", "learnsets", "shops", "tutors", "teach", "show" }) do
    files[name] = read(name .. ".lua")
    if not files[name] then return end
  end
  local moves, learnsets, shops = files.moves, files.learnsets, files.shops

  -- ------- moves

  files.effects(mod)

  local OURS = { note = true, fee = true, anim = true } -- not the engine's fields
  for id, entry in pairs(moves) do
    local record = {}
    for key, value in pairs(entry) do
      if not OURS[key] then record[key] = value end
    end
    -- Counter answers any physical attack, not only Normal and Fighting ones
    record.counterable = entry.category == "physical"
    if mod.content.moves:get(id) then
      mod.content.moves:patch(id, record)
    elseif entry.name then -- one of the new ones
      record.id = id
      mod.content.moves:register(id, record)
      local anim = mod.content.battle_anims:get(entry.anim)
      if anim then mod.content.battle_anims:register(id, anim) end
    end
  end

  -- ------- who learns what

  for species, set in pairs(learnsets) do
    if mod.content.pokemon:get(species) then
      local learnset = {}
      for i, row in ipairs(set.learn) do learnset[i] = { level = row[1], move = row[2] } end
      mod.content.pokemon:patch(species, {
        level1Moves = set.start, learnset = learnset, tmhm = set.machines,
        types = set.types, -- nil keeps its own
      })
    end
  end

  -- ------- the first rival battle

  -- Your first Pokemon starts without a move of its type.  The rival's always has one,
  -- and it is super effective.  His later teams use the usual learnsets.
  local FIRST_BATTLE = {
    BULBASAUR = { "TACKLE", "GROWL", "ABSORB" },
    CHARMANDER = { "SCRATCH", "GROWL", "EMBER" },
    SQUIRTLE = { "TACKLE", "TAIL_WHIP", "BUBBLE" },
  }
  local rival = mod.content.trainers:get("OPP_RIVAL1")
  if rival then
    local parties = {}
    for i, party in ipairs(rival.parties) do
      local only = #party == 1 and party[1]
      local known = only and only.level == 5 and FIRST_BATTLE[only.species]
      parties[i] = known and { { species = only.species, level = only.level, moves = known } } or party
    end
    mod.content.trainers:patch("OPP_RIVAL1", { parties = parties })
  end

  -- ------- TMs

  local machineFor, lastNumber = {}, 0 -- move id -> TM item id
  for id, item in mod.content.items:each() do
    if item.machine and item.machine.kind == "TM" then
      machineFor[item.machine.move] = id
      lastNumber = math.max(lastNumber, item.machine.number)
    end
  end

  local RESALE_LIMIT = 5000 -- a new TM counts as worth this at most when sold back
  local function machine(move, price)
    if machineFor[move] then return machineFor[move] end
    lastNumber = lastNumber + 1
    local id = "TM_" .. move
    mod.content.items:register(id, {
      id = id, name = "TM" .. lastNumber, price = math.min(RESALE_LIMIT, math.floor(price / 2)),
      machine = { kind = "TM", move = move, number = lastNumber },
    })
    machineFor[move] = id
    return id
  end

  local shopPrice, onSale, restocker = {}, {}, nil
  for move, price in pairs(shops.restock) do
    if machineFor[move] then shopPrice[machineFor[move]] = price end
  end
  for _, shop in ipairs(shops.shops) do
    local shelf = mod.content.text_pointers:get(shop.map)
    local clerk = shelf and shelf[shop.clerk]
    if clerk and clerk.mart then
      local listed, added = {}, {} -- a patched list adds to what is there
      for _, id in ipairs(clerk.mart) do listed[id], onSale[id] = true, true end
      for _, row in ipairs(shop) do
        local id = machine(row[1], row[2])
        shopPrice[id], onSale[id] = row[2], true
        if not listed[id] then added[#added + 1] = id end
      end
      mod.content.text_pointers:patch(shop.map, { [shop.clerk] = { mart = added } })
      if shop.restocks then restocker = shop end
    end
  end

  -- which TMs this player has ever had
  local function remember(id)
    local found = mod.save:get("found", {})
    if not found[id] then
      found[id] = true
      mod.save:set("found", found)
    end
  end
  local function rememberBag(game)
    for id in pairs(game and game.save and game.save.inventory or {}) do
      if type(id) == "string" and id:find("^TM_") then remember(id) end
    end
  end
  mod.events:on("map.entered", function() rememberBag(mod.world.game) end)
  mod.hooks:wrap("item.use", function(next, game, ...)
    rememberBag(game) -- before a TM is used up
    return next(game, ...)
  end)

  local function restocked(game, stock)
    local out, listed = {}, {}
    for i, id in ipairs(stock) do out[i], listed[id] = id, true end
    local found = mod.save:get("found", {})
    local extra = {}
    for id in pairs(found) do
      -- a TM that another town sells is only sold there
      if shopPrice[id] and not listed[id] and not onSale[id] and game.data.items[id] then extra[#extra + 1] = id end
    end
    table.sort(extra, function(a, b)
      return game.data.items[a].machine.number < game.data.items[b].machine.number
    end)
    for _, id in ipairs(extra) do out[#out + 1] = id end
    return out
  end

  -- Item lists (the bag, selling, the PC) say which move a TM or HM holds.  Only the
  -- drawn row changes: messages, and lists that name the move already, do not.
  local ListMenu = require("src.ui.ListMenu")
  local Font = require("src.render.Font")
  local ROW_WIDTH = 13 * 8 -- from the name's column to the box's right edge
  local function machineLabel(data, row)
    local item = row.value and data.items[row.value]
    local move = item and item.machine and data.moves[item.machine.move]
    if not (move and row.label and row.label:find("^[TH]M%d+$")) then return nil end
    local text = row.label .. " " .. move.name
    local glyphs = Font.split(text)
    local fits = Font.spansFitting(glyphs, ROW_WIDTH)
    if fits >= #glyphs then return text end
    return (text:sub(1, glyphs[fits - 1].to):gsub("%s+$", "")) .. "."
  end
  local drawRows = rawget(ListMenu, "kantoMovesDraw") or ListMenu.drawItemBox
  ListMenu.kantoMovesDraw = drawRows
  function ListMenu:drawItemBox()
    local plain = {}
    for i = self.scroll + 1, math.min(self.scroll + self.rows, #self.items) do
      local row = self.items[i]
      local label = machineLabel(self.game.data, row)
      if label then plain[row], row.label = row.label, label end
    end
    drawRows(self)
    for row, label in pairs(plain) do row.label = label end
  end
  mod.exports.machineLabel = machineLabel

  -- The shop screen shows a TM as its number and buys and sells it at one price.
  -- While its buying list is open, each TM goes by its move's name and shop price.
  local ShopMenu = require("src.ui.ShopMenu")
  -- a second load in the same session must not wrap its own wrapper
  local newShop = rawget(ShopMenu, "kantoMovesNew") or ShopMenu.new
  ShopMenu.kantoMovesNew = newShop
  local shelved = {} -- item id -> its own name and price while buying

  local function shelve(data, stock)
    for _, id in ipairs(stock) do
      local item = data.items[id]
      if item and item.machine and not shelved[id] then
        shelved[id] = { name = item.name, price = item.price }
        item.name = data.moves[item.machine.move].name
        item.price = shopPrice[id] or item.price
      end
    end
  end
  local function unshelve(data)
    for id, was in pairs(shelved) do
      data.items[id].name, data.items[id].price = was.name, was.price
    end
    shelved = {}
  end

  function ShopMenu.new(game, stock, onQuit)
    rememberBag(game)
    unshelve(game.data)
    local shelf = restocker and game.data.text_pointers[restocker.map]
    if shelf and shelf[restocker.clerk] and shelf[restocker.clerk].mart == stock then
      stock = restocked(game, stock)
    end
    local menu = newShop(game, stock, function(...)
      unshelve(game.data)
      if onQuit then return onQuit(...) end
    end)
    local buy, sell = menu.items[1], menu.items[2]
    local openBuy, openSell = buy.onSelect, sell.onSelect
    buy.onSelect = function(...)
      shelve(game.data, stock)
      return openBuy(...)
    end
    sell.onSelect = function(...)
      unshelve(game.data)
      return openSell(...)
    end
    return menu
  end

  -- ------- tutors

  files.teach(mod, { moves = moves, learnsets = learnsets, tutors = files.tutors, onSale = onSale, machineFor = machineFor })

  files.show()

  -- ------- for other mods: mod.find("kanto_moves").exports

  mod.exports.moves = moves
end
