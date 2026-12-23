-- Draws a scene behind battles.  The engine has no hook between the white
-- battle field and what is drawn on it, so this wraps three BattleState
-- methods.  If the engine changes and one is missing, or a draw ever fails,
-- the backgrounds switch off and battles look as they always did.
local FIELD_HEIGHT = 96 -- classic layout; the message box starts here
local HUD_DROP = 2 -- moves the status text off the top edge of its box
local FRAME = { 72 / 255, 80 / 255, 96 / 255 }

return function(mod, biomeByMap, scenes, bodies)
  local BattleState = require("src.battle.BattleState")
  local PaletteFX = require("src.render.PaletteFX")
  local Assets = require("src.render.Assets")
  local Renderer = require("src.render.Renderer")
  local FaithfulRes = require("src.core.FaithfulRes")

  local broken = false
  local function giveUp(why)
    if broken then return end
    broken = true
    mod.log:warn("battle backgrounds are off, this engine version draws "
      .. "battles differently; update the mod (%s)", tostring(why))
  end

  -- a second load in the same session must not wrap its own wrappers
  local original = rawget(BattleState, "kantoBiomesOriginal")
  if not original then
    original = { imageData = Assets.imageData }
    for _, name in ipairs({ "drawHUDs", "drawZonePass", "drawPicsLayer",
        "drawBattlerPic", "fxFaintOffset", "resolveBattleScale" }) do
      original[name] = BattleState[name]
      if type(BattleState[name]) ~= "function" then return giveUp("no " .. name) end
    end
    BattleState.kantoBiomesOriginal = original
  end

  -- ------- which scene

  local fishing = false
  local sceneOf = setmetatable({}, { __mode = "k" })

  local function sceneForMap(id, tileset)
    if scenes.maps[id] then return scenes.maps[id] end
    for pattern, scene in pairs(scenes.maps) do
      local prefix = pattern:match("^(.*)%*$")
      if prefix and id:sub(1, #prefix) == prefix then return scene end
    end
    local biome = biomeByMap[id]
    if biome and biome.scene then return biome.scene end
    return tileset == "OVERWORLD" and scenes.outdoors or scenes.indoors
  end

  local function sceneFor(battle)
    local game = battle.game
    local world = game and game.overworld
    local map = world and world.map
    if not map then return scenes.indoors end
    local trainer = battle.trainer and battle.trainer.id
    if fishing or scenes.swimmers[trainer]
        or (world.player and world.player.surfing) then
      return scenes.water
    end
    return sceneForMap(map.id, map.def and map.def.tileset)
  end

  mod.hooks:wrap("encounter.fishing", function(next, ...)
    local enc = next(...)
    fishing = enc ~= nil
    return enc
  end)
  mod.events:on("map.entered", function() fishing = false end)
  mod.events:on("battle.started", function(ev)
    if ev.battle then sceneOf[ev.battle] = sceneFor(ev.battle) end
    fishing = false
  end)

  mod.exports.battleScene = sceneForMap

  -- The mono color modes repaint the finished screen in four shades, which
  -- would turn a scene into noise, so they keep the plain field.
  local function active(battle)
    if broken or not mod.options:get("scenes") then return false end
    local mode = PaletteFX.mode
    return not (mode == "og" or mode == "og_inv" or mode == "classic"
      or PaletteFX.forcesRawGrays())
  end

  -- ------- the picture

  -- Each picture is 320x208 with its two platforms in a strip below.  It is
  -- wider and taller than a battle, so the rest can cover the window around it.
  local WIDTH, HEIGHT, STRIP = 320, 208, 40
  local ART_TOP = 24 -- rows of the picture above the battle screen
  local LAYOUTS = { -- battle width, then where the foe and the player stand
    classic = { 160, { 124, 55 }, { 40, 95 } },
    wide = { 304, { 260, 55 }, { 60, 102 } },
  }
  local FOE_PIECE, PLAYER_PIECE = { 0, 92, 46 }, { 92, 128, 64 } -- x, width, center
  local SKY_HEIGHT, MOVE_HEIGHT = 96, 128

  local quad
  local function piece(image, sx, sy, sw, sh, x, y, scaleX, scaleY)
    quad = quad or love.graphics.newQuad(0, 0, 1, 1, 1, 1)
    quad:setViewport(sx, sy, sw, sh, image:getDimensions())
    love.graphics.draw(image, quad, x, y, 0, scaleX or 1, scaleY or 1)
  end

  local function sceneOfBattle(battle)
    local scene = sceneOf[battle]
    if not scene then
      scene = sceneFor(battle)
      sceneOf[battle] = scene
    end
    return scene
  end

  -- how far the clouds or dust have drifted, in whole pixels
  local function drift(layers)
    if not mod.options:get("motion") then return 0 end
    return math.floor(love.timer.getTime() * layers.speed) % WIDTH
  end

  -- Draw the part of the scene inside left..right, top..bottom.  0, 0 is the
  -- top left corner of the battle screen.  A window wider than the picture
  -- gets mirrored copies beside it, a taller one more sky
  -- and a mirrored copy of the ground.
  local function paint(battle, layout, left, top, right, bottom)
    local scene = sceneOfBattle(battle)
    local style = mod.options:get("style")
    local folder = "assets/battle/gen" .. style .. "/" .. scene
    local image = mod.assets:image(folder .. ".png")
    local layers = style == 5 and scenes.moving[scene]
    local x0, y0 = -(WIDTH - layout[1]) / 2, -ART_TOP

    local function across(draw)
      for copy = math.floor((left - x0) / WIDTH), math.ceil((right - x0) / WIDTH) - 1 do
        local x = x0 + copy * WIDTH
        if copy % 2 == 0 then draw(x, 1) else draw(x + WIDTH, -1) end
      end
    end
    local function moving()
      local move = mod.assets:image(folder .. "_move.png")
      local x = x0 - drift(layers)
      while x > left do x = x - WIDTH end
      while x < right do
        piece(move, 0, 0, WIDTH, MOVE_HEIGHT, x, y0)
        x = x + WIDTH
      end
    end

    if layers and layers.sky then
      local sky = mod.assets:image(folder .. "_sky.png")
      across(function(x, flip)
        if top < y0 then piece(sky, 0, 0, WIDTH, 1, x, top, flip, y0 - top) end
        piece(sky, 0, 0, WIDTH, SKY_HEIGHT, x, y0, flip)
      end)
      moving()
    end
    across(function(x, flip)
      if top < y0 and not (layers and layers.sky) then
        piece(image, 0, 0, WIDTH, 1, x, top, flip, y0 - top)
      end
      piece(image, 0, 0, WIDTH, HEIGHT, x, y0, flip)
      local under = y0 + HEIGHT
      if bottom > under then
        piece(image, 0, HEIGHT / 2, WIDTH, HEIGHT / 2, x, under + HEIGHT / 2, flip, -1)
      end
    end)
    if layers and not layers.sky then moving() end
    for i, part in ipairs({ FOE_PIECE, PLAYER_PIECE }) do
      local spot = layout[i + 1]
      -- in the wide layout a full body stands a little further right
      local shift = i == 2 and layout == LAYOUTS.wide and mod.options:get("body") == "full" and 4 or 0
      piece(image, part[1], HEIGHT, part[2], STRIP, spot[1] - part[3] + shift, spot[2] - 16)
    end
  end

  -- move flashes darken the field by remapping its white
  local function setFieldColor(battle)
    local bgp = battle.activeBgp and battle:activeBgp()
    local white = PaletteFX.permute(PaletteFX.GRAYS, bgp)[1][1] / 255
    love.graphics.setColor(white, white, white, 1)
  end

  -- What the last frame drew, so the window around it can match.
  local drawn

  local function guarded(draw, ...)
    love.graphics.push("all")
    local ok, err = pcall(draw, ...)
    love.graphics.pop()
    if not ok then giveUp(err) end
  end

  -- ------- classic layout

  local slideOf = setmetatable({}, { __mode = "k" })

  -- the parts of the field that hold text and must stay plain: x, y, w, h
  local function boxes(b)
    local out = {}
    local shown = (slideOf[b] or 0) == 0 and not b.fieldCleared
    local status = shown and b:statusHUDVisible()
    local versus = b.enemyParty and (b.kind == "trainer" or b.kind == "link")
    if (status and b.enemy and not b.showEnemyTrainer and not b.enemySendingOut
          and not b.enemyHudPending and not b:growInScale(b.enemy)
          and not b.introBalls and not b.enemy.fainted)
        or (shown and b.showEnemyBalls and b.enemyParty)
        or (shown and b.introBalls == true and versus) then
      out[#out + 1] = { 4, 0, 88, 28, frame = true }
    end
    if status and b.player and not b.safari and not b.demo
        and not b.showPlayerBack and not b.player.fainted then
      out[#out + 1] = { 76, 56, 84, 38, frame = true }
    elseif shown and b.introBalls == true then
      out[#out + 1] = { 76, 78, 84, 16, frame = true }
    end
    if b:bottomUIVisible() then
      if b.phase == "moveSelect" then out[#out + 1] = { 0, 64, 88, 32 } end
      if b.phase == "mimicSelect" then out[#out + 1] = { 0, 56, 128, 40 } end
    end
    return out
  end

  local function band(battle, left, top, right, bottom)
    love.graphics.setScissor(left, top, right - left, bottom - top)
    paint(battle, LAYOUTS.classic, left, top, right, bottom)
    love.graphics.setScissor()
  end

  -- everything in the field except the boxes, as horizontal bands
  local function drawAround(battle, list, bottom)
    local cuts = { 0, bottom }
    for _, r in ipairs(list) do
      cuts[#cuts + 1] = r[2]
      cuts[#cuts + 1] = r[2] + r[4]
    end
    table.sort(cuts)
    for i = 1, #cuts - 1 do
      local top, low = math.max(0, cuts[i]), math.min(bottom, cuts[i + 1])
      if low > top then
        local row = {}
        for _, r in ipairs(list) do
          if r[2] < low and r[2] + r[4] > top then row[#row + 1] = r end
        end
        table.sort(row, function(a, b) return a[1] < b[1] end)
        local x = 0
        for _, r in ipairs(row) do
          if r[1] > x then band(battle, x, top, r[1], low) end
          x = math.max(x, r[1] + r[3])
        end
        if x < 160 then band(battle, x, top, 160, low) end
      end
    end
  end

  local function drawFrame(r)
    local x, y, w, h = r[1], r[2], r[3], r[4]
    local g = love.graphics
    g.setColor(FRAME)
    g.rectangle("fill", x, y, 1, h - 1)
    g.rectangle("fill", x + 1, y + h - 2, w - 1, 2)
    if y > 0 then g.rectangle("fill", x + 1, y, w - 1, 1) end
    if x + w < 160 then g.rectangle("fill", x + w - 1, y, 1, h - 1) end
  end

  function BattleState:drawHUDs(slide)
    slideOf[self] = slide
    if not (active(self) and self:colorMode()) then
      return original.drawHUDs(self, slide)
    end
    local g = love.graphics
    g.push()
    g.translate(0, HUD_DROP)
    original.drawHUDs(self, slide)
    -- the original's bracket lines, which the boxes replace
    g.setColor(1, 1, 1, 1)
    g.rectangle("fill", 8, 16, 8, 8)
    g.rectangle("fill", 8, 24, 80, 8)
    g.rectangle("fill", 144, 72, 8, 16)
    g.rectangle("fill", 72, 88, 88, 6)
    g.pop()
  end

  function BattleState:drawZonePass(src, sx, sy)
    original.drawZonePass(self, src, sx, sy)
    if not active(self) then return end
    guarded(function()
      local list = boxes(self)
      for _, r in ipairs(list) do r[1], r[2] = r[1] + sx, r[2] + sy end
      setFieldColor(self)
      drawAround(self, list, FIELD_HEIGHT + math.max(0, sy))
      drawn = { battle = self, layout = LAYOUTS.classic }
      -- an open move menu covers part of the player's box, border included
      local menu
      for _, r in ipairs(list) do if not r.frame then menu = r end end
      for _, r in ipairs(list) do
        if r.frame and menu then
          love.graphics.setScissor(0, 0, 160, math.max(0, menu[2]))
          drawFrame(r)
          local right = math.max(0, menu[1] + menu[3])
          love.graphics.setScissor(right, 0, 160 - right, FIELD_HEIGHT)
        end
        if r.frame then drawFrame(r) end
        love.graphics.setScissor()
      end
    end)
    -- a wavy screen has the Pokemon baked into what was just covered
    if self.fx and self.fx.wavy and not broken then
      local g = love.graphics
      g.setScissor(0, 0, 160, FIELD_HEIGHT)
      original.drawPicsLayer(self, slideOf[self] or 0, sx, sy)
      g.setScissor()
    end
  end

  -- ------- wide layout: its status boxes already have a white background

  function BattleState:drawPicsLayer(slide, sx, sy, onlySide, ...)
    -- the player's side is the first thing drawn on the empty field
    if self.wideRegion and onlySide == "player" and active(self)
        and not (self:extendedHUD() and self:extendedWorldHUD()) then
      guarded(function()
        love.graphics.origin()
        love.graphics.setScissor()
        setFieldColor(self)
        local width, height = self:uiSize()
        paint(self, LAYOUTS.wide, 0, 0, width, height)
        drawn = { battle = self, layout = LAYOUTS.wide }
      end)
    end
    return original.drawPicsLayer(self, slide, sx, sy, onlySide, ...)
  end

  -- ------- the window around the battle

  -- The battle screen is centered in the window and rarely fills it.  Paint the
  -- same scene behind it at the same scale, so the edges cannot be seen.  A
  -- menu that covers the battle, and BATTLE BG set to BLACK or WORLD, keep the
  -- engine's own surround.
  mod.hooks:wrap("render.letterbox", function(next, ctx)
    next(ctx)
    local now = drawn
    drawn = nil
    if not now or broken or ctx.worldActive or not mod.options:get("window") then return end
    local battle = now.battle
    if battle:bgMode() ~= "white" or FaithfulRes.scaleCap() then return end
    guarded(function()
      local g = love.graphics
      local r = Renderer:frameRects()
      local left, top = (r.vux - r.uox) / r.Ux, (r.vuy - r.uoy) / r.Uy
      g.translate(r.uox, r.uoy)
      g.scale(r.Ux, r.Uy)
      g.setScissor(r.vux, r.vuy, r.vuw, r.vuh)
      setFieldColor(battle)
      local right, bottom = left + r.vuw / r.Ux, top + r.vuh / r.Uy
      paint(battle, now.layout, left, top, right, bottom)
      local fx = battle.fx
      if fx and fx.flash and fx.flash > 0 and battle.frame % 4 < 2 then
        g.setColor(1, 1, 1, 0.85)
        g.rectangle("fill", left, top, right - left, bottom - top)
      end
    end)
  end)

  -- ------- back sprites

  -- The importer makes the white around a sprite see-through by filling in
  -- from every edge.  Back sprites are cut off at the bottom, so for some
  -- (Pikachu, Nidorino) the fill leaks up into the body.  It never showed on a
  -- white field.  Redo the fill from the top and sides only, with a 2x2 brush
  -- so it cannot slip through a dotted outline either.
  local function solidBody(id)
    local w, h = id:getDimensions()
    local clear, bottom = {}, 0
    for y = 0, h - 1 do
      for x = 0, w - 1 do
        local _, _, _, a = id:getPixel(x, y)
        clear[y * w + x] = a == 0
        if a > 0 then bottom = y + 1 end
      end
    end
    local function open(x, y)
      return x < 0 or x >= w or y < 0 or (y < bottom and clear[y * w + x])
    end
    local function fits(x, y)
      return x >= -1 and x < w and y >= -1 and y < bottom - 1
        and open(x, y) and open(x + 1, y) and open(x, y + 1) and open(x + 1, y + 1)
    end
    local seen, stack, outside = {}, {}, {}
    local function visit(x, y)
      local key = (y + 1) * (w + 2) + x + 1
      if seen[key] or not fits(x, y) then return end
      seen[key] = true
      stack[#stack + 1] = { x, y }
    end
    for x = -1, w - 1 do visit(x, -1) end
    for y = -1, bottom - 2 do visit(-1, y) visit(w - 1, y) end
    while #stack > 0 do
      local at = table.remove(stack)
      local x, y = at[1], at[2]
      for dy = 0, 1 do
        for dx = 0, 1 do
          if x + dx >= 0 and x + dx < w and y + dy >= 0 then
            outside[(y + dy) * w + x + dx] = true
          end
        end
      end
      visit(x - 1, y) visit(x + 1, y) visit(x, y - 1) visit(x, y + 1)
    end
    for y = 0, bottom - 1 do
      for x = 0, w - 1 do
        local i = y * w + x
        if clear[i] and not outside[i] then
          -- a notch in the outline, too narrow for the brush, stays open
          local notch = (x > 0 and outside[i - 1]) or (x < w - 1 and outside[i + 1])
            or outside[i - w] or outside[i + w]
          if not notch then id:setPixel(x, y, 1, 1, 1, 1) end
        end
      end
    end
  end

  local fullBody = bodies and bodies(mod, original, active, giveUp)

  function Assets.imageData(path, ...)
    local full = fullBody and fullBody(path)
    if full then return full end
    local id = original.imageData(path, ...)
    if type(path) == "string" and (path:find("/battle/back/", 1, true)
        or path:find("/battle/%a+b%.png$")) and not broken then
      local w, h = id:getDimensions()
      if w == 32 and h == 32 then
        local ok, err = pcall(solidBody, id)
        if not ok then giveUp(err) end
      end
    end
    return id
  end
end
