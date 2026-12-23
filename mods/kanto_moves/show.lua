-- Says whether a move is physical or special: in battle, and on the second page of
-- the status screen, where Up and Down also pick a move to see its numbers.
return function()
  local BattleState = require("src.battle.BattleState")
  local Font = require("src.render.Font")
  local SummaryMenu = require("src.ui.SummaryMenu")
  local TypeChart = require("src.battle.TypeChart")
  local WideBattle = require("src.battle.WideBattle")

  local SHORT = { physical = "PHYS", special = "SPEC", status = "STAT" }
  local LONG = { physical = "PHYSICAL", special = "SPECIAL", status = "STATUS" }

  local function kindOf(move)
    if move.category then return move.category end
    return (move.power or 0) == 0 and "status" or TypeChart.category(move.type) or "physical"
  end

  -- a second load in the same session must not wrap its own wrapper
  local function original(module, name)
    local key = "kantoMovesShow_" .. name
    local kept = rawget(module, key) or module[name]
    module[key] = kept
    return kept
  end

  -- ------- battle: the box that names the move's type

  -- Both layouts look the type's name up just before they draw it, with the pen and
  -- the canvas already set, so the kind is drawn at that moment.
  local drawing -- { battle, words, x, y } while a battle draws its menus
  local displayName = original(TypeChart, "displayName")
  function TypeChart.displayName(...)
    local at = drawing
    if at and at.battle.phase == "moveSelect" then
      local slot = at.battle.player.curMoves[at.battle.moveIndex]
      local move = slot and at.battle.data.moves[slot.id]
      if move then Font.draw(at.words[kindOf(move)] or "", at.x, at.y) end
    end
    return displayName(...)
  end

  local function during(place, draw, battle, ...)
    local before = drawing
    drawing = place
    local results = { pcall(draw, battle, ...) }
    drawing = before
    if not results[1] then error(results[2], 0) end
    return unpack(results, 2)
  end
  local drawTextArea = original(BattleState, "drawTextArea")
  function BattleState:drawTextArea(...)
    return during({ battle = self, words = SHORT, x = 48, y = 72 }, drawTextArea, self, ...)
  end
  local drawWide = original(WideBattle, "draw")
  function WideBattle.draw(battle, ...)
    return during({ battle = battle, words = LONG, x = 232, y = 120 }, drawWide, battle, ...)
  end

  -- ------- the status screen

  local update = original(SummaryMenu, "update")
  function SummaryMenu:update(...)
    local input = self.game.input
    local step = input:wasPressed("down") and 1 or input:wasPressed("up") and -1
    if step and self.page == 2 and not self.closing and (self.whiteHold or 0) <= 0 then
      -- one place more than there are moves: the experience it opens with
      self.kantoMove = ((self.kantoMove or 0) + step) % (#self.mon.moves + 1)
    end
    return update(self, ...)
  end

  local function number(value) return value and value > 1 and tostring(value) or "--" end

  local draw = original(SummaryMenu, "draw")
  function SummaryMenu:draw(...)
    draw(self, ...)
    if self.page ~= 2 or (self.whiteHold or 0) > 0 then return end
    local data, g = self.game.data, love.graphics
    g.setColor(0, 0, 0, 1)
    for i = 1, 4 do
      local slot = self.mon.moves[i]
      local move = slot and data.moves[slot.id]
      if move then
        local y = 56 + i * 16
        Font.draw(SHORT[kindOf(move)] or "", 120, y)
        Font.draw(displayName(move.type, data), 16, y + 8)
      end
    end
    local slot = self.mon.moves[self.kantoMove or 0]
    local move = slot and data.moves[slot.id]
    if move then
      Font.drawCode(0xED, 8, 56 + self.kantoMove * 16)
      g.setColor(1, 1, 1, 1)
      g.rectangle("fill", 72, 16, 80, 40)
      g.rectangle("fill", 64, 48, 8, 8)
      g.setColor(0, 0, 0, 1)
      Font.draw(displayName(move.type, data), 72, 24)
      Font.draw(LONG[kindOf(move)] or "", 72, 32)
      Font.draw(("POWER%5s"):format(number(move.power)), 72, 40)
      Font.draw(("ACC.%6s"):format(number(move.accuracy)), 72, 48)
    end
    g.setColor(1, 1, 1, 1)
  end
end
