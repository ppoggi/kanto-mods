-- Shows the player's Pokemon as a full body: its front picture, turned to face
-- the foe and enlarged.  The original back pictures stop at the shoulders,
-- which only looks right on a plain white field.
--
-- The game asks for a back picture by path.  This answers with a path of its
-- own and builds that picture when it is loaded, so everything the game does to
-- a battle picture (slides, fades, fainting, colors) works as usual.
local PREFIX = "kanto_biomes/full/"
-- The picture's size, then the most the Pokemon may fill of it.  Both stay clear
-- of the status boxes, and center it on its platform.
local SIZES = {
  wide = { 72, 73, 72, 69 },
  classic = { 64, 65, 64, 62 },
}
local LARGEST = 1.5
local FEET = 3 -- rows below the feet, for the front of the shadow

return function(mod, original, active, giveUp)
  local BattleState = require("src.battle.BattleState")
  local Sprites = require("src.pokemon.Sprites")

  local backOf = {} -- our path -> the back picture it stands in for
  local built = {} -- our path -> finished picture

  -- Double a picture, rounding its corners (the Scale2x method).
  local function double(src, w, h)
    local out = {}
    for y = 0, h - 1 do
      for x = 0, w - 1 do
        local i = y * w + x
        local p = src[i]
        local up, down = y > 0 and src[i - w] or p, y < h - 1 and src[i + w] or p
        local left, right = x > 0 and src[i - 1] or p, x < w - 1 and src[i + 1] or p
        local a, b, c, d = p, p, p, p
        if up ~= down and left ~= right then
          if left == up then a = left end
          if up == right then b = right end
          if left == down then c = left end
          if down == right then d = right end
        end
        local o = y * 4 * w + x * 2
        out[o], out[o + 1], out[o + 2 * w], out[o + 2 * w + 1] = a, b, c, d
      end
    end
    return out, w * 2, h * 2
  end

  local function build(front, size)
    local id = original.imageData(front)
    local w, h = id:getDimensions()
    -- the part of the picture that is not empty
    local x1, y1, x2, y2 = w, h, -1, -1
    for y = 0, h - 1 do
      for x = 0, w - 1 do
        local _, _, _, a = id:getPixel(x, y)
        if a > 0 then
          x1, y1 = math.min(x1, x), math.min(y1, y)
          x2, y2 = math.max(x2, x), math.max(y2, y)
        end
      end
    end
    if x2 < 0 then error(front .. " is empty") end
    local bw, bh = x2 - x1 + 1, y2 - y1 + 1

    -- mirrored, with each color as one number; 0 is see-through
    local pixels, colors, numbers = {}, {}, {}
    for y = 0, bh - 1 do
      for x = 0, bw - 1 do
        local r, g, b, a = id:getPixel(x2 - x, y1 + y)
        local n = 0
        if a > 0 then
          local key = ("%.4f %.4f %.4f %.4f"):format(r, g, b, a)
          n = numbers[key]
          if not n then
            n = #colors + 1
            colors[n], numbers[key] = { r, g, b, a }, n
          end
        end
        pixels[y * bw + x] = n
      end
    end

    local scale = math.min(LARGEST, size[3] / bw, size[4] / bh)
    local fine, fw, fh = double(pixels, bw, bh)
    fine, fw, fh = double(fine, fw, fh)
    local tw, th = math.floor(bw * scale + 0.5), math.floor(bh * scale + 0.5)

    local out = love.image.newImageData(size[1], size[2])
    if active() then
      local cx, cy, rx, ry = size[1] / 2, size[2] - FEET - 1, tw * 0.42, 3.5
      for y = 0, size[2] - 1 do
        for x = 0, size[1] - 1 do
          local dx, dy = (x + 0.5 - cx) / rx, (y + 0.5 - cy) / ry
          if dx * dx + dy * dy <= 1 then out:setPixel(x, y, 0, 0, 0, 0.3) end
        end
      end
    end
    local left, top = math.floor((size[1] - tw) / 2), size[2] - FEET - th
    for y = 0, th - 1 do
      local sy = math.min(fh - 1, math.floor((y + 0.5) * fh / th))
      for x = 0, tw - 1 do
        local sx = math.min(fw - 1, math.floor((x + 0.5) * fw / tw))
        local color = colors[fine[sy * fw + sx]]
        if color then out:setPixel(left + x, top + y, color[1], color[2], color[3], color[4]) end
      end
    end
    return out
  end

  local asking = false
  mod.hooks:wrap("pokemon.sprite", function(next, path, ctx)
    path = next(path, ctx)
    if asking or not (ctx and ctx.side == "back" and ctx.kind == "battle" and ctx.species)
        or mod.options:get("body") ~= "full" then
      return path
    end
    -- another mod's own back picture is left alone
    local def = ctx.data and ctx.data.pokemon[ctx.species]
    if not (def and path and path == def.spriteBack) then
      return path
    end
    asking = true
    local ok, front = pcall(Sprites.path, ctx.data, ctx.species, "front",
      { mon = ctx.mon, kind = "battle" })
    asking = false
    if not ok or type(front) ~= "string" then return path end
    local layout = BattleState.isWideBattleLayout(
      { game = require("src.core.Game") }) and "wide" or "classic"
    local own = PREFIX .. layout .. (active() and "/" or "/plain/") .. front
    backOf[own] = { path, front, SIZES[layout] }
    return own
  end)

  -- loads our pictures; nil for anyone else's
  local function imageData(path)
    local from = backOf[path]
    if not from then return nil end
    if not built[path] then
      local ok, made = pcall(build, from[2], from[3])
      if not ok then
        giveUp(made)
        return original.imageData(from[1])
      end
      built[path] = made
    end
    return built[path]:clone() -- the caller recolors it in place
  end

  -- known by its size, which no other back picture has
  local function isFull(battler)
    if not (battler and battler.isPlayer and battler.sprite) then return false end
    local w, h = battler.sprite:getDimensions()
    for _, size in pairs(SIZES) do
      if w == size[1] and h == size[2] then return true end
    end
    return false
  end

  -- back pictures are doubled by default, but ours is already the right size
  function BattleState.resolveBattleScale(data, side, path, ...)
    if backOf[path] then return 1 end
    return original.resolveBattleScale(data, side, path, ...)
  end

  -- it is taller than the 56 rows a faint slides by
  function BattleState:fxFaintOffset(battler, scale)
    local offset = original.fxFaintOffset(self, battler, scale)
    if offset > 0 and isFull(battler) then
      offset = math.floor(offset * battler.sprite:getHeight() / 56 + 0.5)
    end
    return offset
  end

  -- The game squeezes a picture by dropping columns of a 56-wide one, which
  -- would cut the side off ours.  Narrow the whole picture instead.
  function BattleState:drawBattlerPic(battler, x, y, scale, ...)
    local fx = self.picFx and self.picFx[battler]
    if not (fx and fx.kind == "squish" and not fx.hidden and not fx.minimized
        and not battler.fainted and not battler.substituteHP
        and isFull(battler) and not self:fxFaintActive(battler)) then
      return original.drawBattlerPic(self, battler, x, y, scale, ...)
    end
    local left = 1 - math.min(7, math.floor((fx.t or 0) / 3) + 1) / 7
    if left <= 0 then return end
    local image = self:picImage(battler.sprite)
    local width = image:getWidth()
    love.graphics.draw(image, x + (fx.ox or 0) + math.floor(width * (1 - left) / 2),
      y + (fx.oy or 0), 0, left, 1)
  end

  return imageData
end
