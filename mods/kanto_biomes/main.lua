-- Kanto Biomes: every wild area belongs to a biome, and every area in a
-- biome draws from that biome's pool.  The data lives in biomes.lua.
--
-- The map still decides how often something appears and the range of levels;
-- this mod decides which species it is.  The exceptions are listed per biome in
-- biomes.lua: raised levels, water that had nothing in it, and move sets.
local SCREEN = "KantoBiomesList"
local BANNER_SECONDS = 2.5

return function(mod)
  mod.options:define({
    { key = "share", label = "BIOME POKEMON", type = "choice", default = 100,
      choices = { { "ALWAYS", 100 }, { "HALF", 50 }, { "RARELY", 20 } } },
    { key = "banner", label = "BIOME BANNER", type = "toggle", default = true },
    { key = "colors", label = "BIOME COLORS", type = "toggle", default = true },
    { key = "scenes", label = "BATTLE SCENES", type = "toggle", default = true },
    { key = "style", label = "BATTLE STYLE", type = "choice", default = 4,
      choices = { { "GEN 1", 1 }, { "GEN 2", 2 }, { "GEN 3", 3 }, { "GEN 4", 4 }, { "GEN 5", 5 } } },
    { key = "body", label = "YOUR POKEMON", type = "choice", default = "full",
      choices = { { "FULL BODY", "full" }, { "ORIGINAL", "original" } } },
    { key = "window", label = "FULL SCREEN", type = "toggle", default = true },
    { key = "motion", label = "GEN 5 MOVEMENT", type = "toggle", default = true },
  })

  -- ------- data

  local function loadFile(file, kind)
    local source = mod:read(file)
    if not source then
      mod.log:error("%s is missing from %s; reinstall the mod", file, mod.path)
      return nil
    end
    local chunk, compileErr = load(source, "@" .. mod.path .. "/" .. file)
    if not chunk then
      mod.log:error("%s has a syntax error, fix it and restart: %s", file,
        tostring(compileErr))
      return nil
    end
    local ok, result = pcall(chunk)
    if not ok or type(result) ~= kind then
      mod.log:error("%s must return a %s: %s", file, kind, tostring(result))
      return nil
    end
    return result
  end

  local biomes, towns = loadFile("biomes.lua", "table"), loadFile("towns.lua", "table")
  local fishing, anglers = loadFile("fishing.lua", "table"), loadFile("anglers.lua", "function")
  if not biomes then return end

  local biomeByMap = {}
  for id, biome in pairs(biomes) do
    biome.id = id
    for _, mapId in ipairs(biome.maps or {}) do
      if biomeByMap[mapId] then
        mod.log:warn("%s is listed under both %s and %s; keep it in one biome",
          mapId, biomeByMap[mapId].id, id)
      else
        biomeByMap[mapId] = biome
      end
    end
  end

  -- grass and cave floors share a pool; only surfing is different
  local function poolFor(mapId, terrain)
    local biome = biomeByMap[mapId]
    if not biome then return nil end
    if terrain == "water" then return biome.water end
    return biome.land
  end

  -- A species another mod removed (or a typo in biomes.lua) is skipped with
  -- one warning instead of starting a battle that cannot be built.
  local warned = {}
  local function speciesExists(id)
    if mod.content.pokemon:get(id) then return true end
    if not warned[id] then
      warned[id] = true
      mod.log:warn("unknown species %s skipped; check its spelling in biomes.lua",
        tostring(id))
    end
    return false
  end

  local function livesOn(row, mapId)
    if not row.only then return true end
    for _, id in ipairs(row.only) do
      if id == mapId then return true end
    end
    return false
  end

  -- ------- outgrown Pokemon

  -- On a map whose lowest level is this far past a species' evolution level, half
  -- of them have evolved.  Only a mod that raises levels gets a map that far.
  local OUTGROWN, STONE_LEVEL = 10, 35
  -- Pokemon that evolve by trading: from this level, this part of them has evolved
  local TRADE_LEVEL, TRADE_PART = 40, 1 / 4

  -- species with a fixed share ("1%") must not gain more by others growing up
  local fixedShare = {}
  for _, biome in pairs(biomes) do
    for _, pool in ipairs({ biome.land or {}, biome.water or {} }) do
      for _, row in ipairs(pool) do
        if type(row[2]) == "string" then fixedShare[row[1]] = true end
      end
    end
  end

  -- what an outgrown species has become here, or nil if it has not outgrown the map
  local function grown(species, low)
    local def = mod.content.pokemon:get(species)
    local evos = def and def.evolutions or {}
    local evo = evos[1]
    -- Eevee has a choice to make, and trading has its own rule below
    if #evos ~= 1 or fixedShare[evo.species] then return nil end
    local level = evo.method == "LEVEL" and evo.level or evo.method == "ITEM" and STONE_LEVEL
    if not level or low < level + OUTGROWN or not speciesExists(evo.species) then
      return nil
    end
    return evo.species
  end

  -- what a species becomes by trading, or nil
  local function traded(species)
    local def = mod.content.pokemon:get(species)
    for _, evo in ipairs(def and def.evolutions or {}) do
      if evo.method == "TRADE" and not fixedShare[evo.species] and speciesExists(evo.species) then
        return evo.species
      end
    end
  end

  -- the forms a row takes on a map with levels low to high, as { species, part of
  -- the row's weight, lowest level or nil }
  local function formsOf(row, low, high)
    local forms, species, part = {}, row[1], 1
    local evolved = not row.young and grown(species, low)
    while evolved do
      part = part / 2
      forms[#forms + 1] = { species, part }
      species, evolved = evolved, grown(evolved, low)
    end
    local final = high >= TRADE_LEVEL and (row[4] or 100) >= TRADE_LEVEL and traded(species)
    if final then
      forms[#forms + 1] = { final, part * TRADE_PART, TRADE_LEVEL }
      part = part * (1 - TRADE_PART)
    end
    forms[#forms + 1] = { species, part }
    return forms
  end

  -- The rows that can appear on this map at levels low to high, as a list of
  -- { row, weight, species, lowest level }, and their total weight.  A "1%" row gets that share
  -- of encounters whatever else is in the list.
  local function eligible(pool, low, high, mapId)
    local rows, total, fixed = {}, 0, 0
    for _, row in ipairs(pool or {}) do
      local weight, min, max = row[2], row[3], row[4]
      if weight ~= 0 and high >= (min or 1) and low <= (max or 100)
          and livesOn(row, mapId) and speciesExists(row[1]) then
        local percent = type(weight) == "string" and tonumber(weight:match("^([%d.]+)%%$"))
        rows[#rows + 1] = { row, percent or weight, percent = percent }
        if percent then fixed = fixed + percent else total = total + weight end
      end
    end
    if fixed > 0 then
      -- the plain weights share what the fixed rows leave
      local scale = total > 0 and total / (100 - fixed) or 1
      for _, item in ipairs(rows) do
        if item.percent then item[2] = item.percent * scale end
      end
      total = total + fixed * scale
    end
    local out = {}
    for _, item in ipairs(rows) do
      for _, form in ipairs(formsOf(item[1], low, high)) do
        out[#out + 1] = { item[1], item[2] * form[2], form[1], form[3] or item[1][3] or 1 }
      end
    end
    return out, total
  end

  -- a row from the pool, the species it gives and that species' lowest level, or
  -- nil when nothing fits
  local function pick(pool, low, high, mapId, rng)
    local rows, total = eligible(pool, low, high, mapId)
    if #rows == 0 then return nil end
    -- in fine steps, because a fixed share is rarely a whole weight
    local roll = rng(1, 100000) / 100000 * total
    for _, item in ipairs(rows) do
      roll = roll - item[2]
      if roll <= 1e-9 then return item[1], item[3], item[4] end
    end
    local last = rows[#rows]
    return last[1], last[3], last[4]
  end

  -- the lowest and highest level in a map's own wild table
  local function levelRange(mapId, terrain)
    local def = mod.content.encounters:get(mapId)
    local wild = def and def[terrain == "water" and "water" or "grass"]
    local low, high
    for _, slot in ipairs(wild and wild.slots or {}) do
      low, high = math.min(low or 100, slot.level), math.max(high or 1, slot.level)
    end
    return low, high
  end

  -- a copy, so anything else on the encounter (level included) survives
  local function withSpecies(enc, species)
    local out = {}
    for key, value in pairs(enc) do out[key] = value end
    out.species = species
    return out
  end

  -- ------- wild tables

  -- A new table for one terrain.  Levels climb with the slot, so the strongest
  -- Pokemon are the rarest.  The species given here only show when BIOME
  -- POKEMON is not ALWAYS.
  local function addTable(mapId, terrain, rate, levels, species)
    local low, high, slots = levels[1], levels[2], {}
    for i = 1, 10 do
      slots[i] = {
        species = species[(i - 1) % #species + 1],
        level = low + math.floor((high - low) * (i - 1) / 9 + 0.5),
      }
    end
    local def = { [terrain] = { rate = rate, slots = slots } }
    if mod.content.encounters:get(mapId) then
      mod.content.encounters:patch(mapId, def)
    else
      mod.content.encounters:register(mapId, def)
    end
  end

  -- Stretch a map's wild levels onto a tougher range, keeping their order.  A
  -- map that is already that tough (another mod) is left alone.
  local function raiseLevels(mapId, levels)
    local def = mod.content.encounters:get(mapId)
    local grass = def and def.grass
    if not (grass and grass.slots and grass.slots[1]) then return end
    local low, high = math.huge, 0
    for _, slot in ipairs(grass.slots) do
      low, high = math.min(low, slot.level), math.max(high, slot.level)
    end
    if low >= levels[1] then return end
    local slots = {}
    for i, slot in ipairs(grass.slots) do
      local along = high > low and (slot.level - low) / (high - low) or 1
      slots[i] = withSpecies(slot, slot.species)
      slots[i].level = levels[1] + math.floor((levels[2] - levels[1]) * along + 0.5)
    end
    mod.content.encounters:patch(mapId, { grass = { slots = slots } })
  end

  local SURF_RATE = 5 -- out of 256 per step, the same as the sea routes

  for _, biome in pairs(biomes) do
    for mapId, levels in pairs(biome.levels or {}) do raiseLevels(mapId, levels) end
    for mapId, levels in pairs(biome.surf or {}) do
      local def = mod.content.encounters:get(mapId)
      local water = def and def.water
      if not (water and (water.rate or 0) > 0) and mod.content.maps:get(mapId) then
        addTable(mapId, "water", SURF_RATE, levels, { "TENTACOOL" })
      end
    end
  end

  -- ------- tall grass in towns

  local TOWN_SPECIES = { "RATTATA", "PIDGEY", "MEOWTH" }

  for mapId, town in pairs(towns and towns.towns or {}) do
    local map = mod.content.maps:get(mapId)
    if map and map.blocks then
      local blocks, planted = {}, 0
      for i, block in ipairs(map.blocks) do blocks[i] = block end
      for _, spot in ipairs(town.grass) do
        local i = spot[2] * map.width + spot[1] + 1
        if blocks[i] == spot[3] then
          blocks[i] = towns.block
          planted = planted + 1
        end
      end
      if planted < #town.grass then
        mod.log:warn("%s has a different layout, so %d of its %d grass patches "
          .. "were skipped; adjust towns.lua to move them", mapId,
          #town.grass - planted, #town.grass)
      end
      if planted > 0 then
        mod.content.maps:patch(mapId, { blocks = blocks })
        addTable(mapId, "grass", towns.rate, town.levels, TOWN_SPECIES)
      end
    end
  end

  -- ------- encounters

  mod.hooks:wrap("encounter.species", function(next, enc, ctx)
    local pool = enc and ctx and poolFor(ctx.mapId, ctx.terrain)
    if not pool then return next(enc, ctx) end
    local share = mod.options:get("share")
    if share < 100 and ctx.rng(1, 100) > share then return next(enc, ctx) end

    local low, high = levelRange(ctx.mapId, ctx.terrain)
    local row, species, min = pick(pool, low or enc.level, high or enc.level, ctx.mapId, ctx.rng)
    if not row then return next(enc, ctx) end
    local out = withSpecies(enc, species)
    out.level = math.max(min, math.min(row[4] or 100, enc.level))
    return next(out, ctx)
  end)

  if anglers then anglers(mod) end

  -- The Old Rod has two short lists of its own.  Its level is set again here
  -- because Kanto Level Caps raises every rod to the area's levels.
  local function oldRod(enc, mapId)
    local rng = love.math.random
    local biome = biomeByMap[mapId]
    local sea = fishing.seaMaps[mapId] or biome and fishing.seaBiomes[biome.id]
    local rows = fishing.oldRod[sea and "sea" or "river"]
    local total, species = 0, nil
    for _, row in ipairs(rows) do
      if speciesExists(row[1]) then total = total + row[2] end
    end
    if total == 0 then return enc end
    local roll = rng(1, total)
    for _, row in ipairs(rows) do
      if speciesExists(row[1]) then
        roll = roll - row[2]
        if roll <= 0 then species = row[1]; break end
      end
    end
    local out = withSpecies(enc, rng(1, 100) <= mod.options:get("share") and species or enc.species)
    out.level = fishing.oldRodLevel
    return out
  end

  -- The other rods keep their own bite chance and level.  A map with nothing to
  -- catch stays that way.
  mod.hooks:wrap("encounter.fishing", function(next, rod, mapId, candidates)
    local enc = next(rod, mapId, candidates)
    if enc and fishing and rod == "OLD_ROD" then return oldRod(enc, mapId) end
    local pool = poolFor(mapId, "water")
    if not (enc and pool) or rod == "OLD_ROD" then return enc end
    local rng = love.math.random
    if rng(1, 100) > mod.options:get("share") then return enc end
    -- the rod sets the level, so only what fits it can bite
    local row, species = pick(pool, enc.level, enc.level, mapId, rng)
    return row and withSpecies(enc, species) or enc
  end)

  -- The same change for mods that preview a map's odds without rolling.
  mod.hooks:wrap("encounter.table", function(next, dist, ctx)
    local pool = poolFor(ctx.mapId, ctx.terrain)
    local low, high = levelRange(ctx.mapId, ctx.terrain)
    if not (pool and low) then return next(dist, ctx) end
    local rows, total = eligible(pool, low, high, ctx.mapId)
    if #rows == 0 then return next(dist, ctx) end

    local distTotal = 0
    for _, weight in pairs(dist) do distTotal = distTotal + weight end
    local share = mod.options:get("share") / 100
    local out = {}
    local function add(species, weight)
      if weight > 0 then out[species] = (out[species] or 0) + weight end
    end
    for species, weight in pairs(dist) do add(species, weight * (1 - share)) end
    for _, item in ipairs(rows) do
      add(item[3], distTotal * share * item[2] / total)
    end
    return next(out, ctx)
  end)

  -- ------- move sets

  -- The enemy is built with its level-up moves; swap them before its first
  -- turn.  They are the Pokemon's real moves, so it keeps them when caught.
  mod.events:on("battle.started", function(ev)
    local enemy = ev.kind == "wild" and ev.battle and ev.battle.enemy
    local here = enemy and mod.world:current()
    local biome = here and biomeByMap[here.mapId]
    if not biome then return end
    local species = enemy.mon.species
    local set = biome.moves and biome.moves[species]
    -- a move only Kanto Moves adds: its version of the set comes first
    if set and mod.content.moves:get("WYRM_WRATH") then
      set = biome.kantoMoves[species] or set
    end
    if not set then return end
    local slots = {}
    for _, id in ipairs(set) do
      local move = mod.content.moves:get(id)
      if move then slots[#slots + 1] = { id = id, pp = move.pp } end
    end
    if #slots == 0 then return end
    -- the battle holds this same list, so fill it in place
    local moves = enemy.mon.moves
    for i = math.max(#moves, #slots), 1, -1 do moves[i] = slots[i] end
  end)

  -- ------- colors

  mod.hooks:wrap("map.palette", function(next, name, map, ctx)
    local biome = map and biomeByMap[map.id]
    if biome and biome.palette and mod.options:get("colors") then
      name = biome.palette
    end
    return next(name, map, ctx)
  end)

  -- ------- battle backgrounds

  local scenes = loadFile("scenes.lua", "table")
  local backgrounds = loadFile("backgrounds.lua", "function")
  if scenes and backgrounds then
    backgrounds(mod, biomeByMap, scenes, loadFile("bodies.lua", "function"))
  end

  -- ------- banner, shown when the player crosses into a different biome

  local current, banner

  mod.events:on("map.entered", function(ev)
    local biome = biomeByMap[ev.mapId]
    if biome ~= current then
      banner = biome and { text = biome.name } or nil
    end
    current = biome
  end)

  mod.hooks:wrap("render.hud", function(next, game, viewport)
    next(game, viewport)
    if not (banner and viewport and mod.options:get("banner")) then return end
    -- wait out fades, battles and menus; the clock starts once it is visible
    if game.stack:top() ~= game.overworld then return end
    local now = love.timer.getTime()
    banner.start = banner.start or now
    if now - banner.start > BANNER_SECONDS then
      banner = nil
      return
    end
    local Font = mod.ui.Font
    local tiles = math.ceil(Font.width(banner.text) / 8) + 2
    love.graphics.push("all")
    love.graphics.translate(viewport.gameX, viewport.gameY)
    -- scale counts framebuffer pixels; gameX/gameY are window units
    love.graphics.scale(viewport.scale / (viewport.dpiX or 1),
      viewport.scale / (viewport.dpiY or 1))
    love.graphics.setColor(1, 1, 1, 1)
    Font.drawBox(0, 0, tiles, 3)
    Font.draw(banner.text, 8, 8)
    love.graphics.pop()
  end)

  -- ------- START > BIOME: what lives here

  mod.content.screens:register(SCREEN, {
    new = function(game)
      local here = mod.world:current()
      local biome = here and biomeByMap[here.mapId]
      local dex = (game.save and game.save.pokedex) or {}
      local seen, owned = dex.seen or {}, dex.owned or {}
      local items, listed = {}, {}
      for terrain, pool in pairs({ grass = biome and biome.land, water = biome and biome.water }) do
        local low, high = levelRange(here.mapId, terrain)
        for _, row in ipairs(pool) do
          for _, form in ipairs(formsOf(row, low or 1, high or 1)) do
            local id = form[1]
            if not listed[id] and livesOn(row, here.mapId) and speciesExists(id) then
              listed[id] = true
              local known = seen[id] or owned[id]
              items[#items + 1] = {
                label = known and (mod.content.pokemon:get(id).name or id) or "?????",
                right = owned[id] and "OWN" or (known and "SEEN" or ""),
                value = id,
              }
            end
          end
        end
      end
      return mod.ui.ListMenu.new(game, biome and biome.name or "NO BIOME HERE",
        items, {
          pageJump = true,
          onChoose = function(_, menu) menu:close() end,
        })
    end,
  })

  mod.hooks:wrap("ui.start_menu.items", function(next, game, items)
    local out = next(game, items)
    if type(out) ~= "table" then return out end
    return mod.ui.insertBefore(out, "SAVE", {
      label = "BIOME",
      onSelect = function() mod.ui.push(game, SCREEN) end,
    })
  end)

  -- ------- for other mods: mod.find("kanto_biomes").exports

  mod.exports.biomes = biomes
  mod.exports.biomeOf = function(mapId)
    local biome = biomeByMap[mapId]
    return biome and biome.id
  end
end
