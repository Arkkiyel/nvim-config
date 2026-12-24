-- Shows the scrollbar only while the mouse is near the right edge of the window.
local ZONE = 3 -- distance from the right edge, in columns
local HIDE_DELAY = 600 -- milliseconds before it hides again

local scrollview = require "scrollview"
local move = vim.keycode "<MouseMove>"
local timer = assert(vim.uv.new_timer())
local shown, hiding = false, false

vim.o.mousemoveevent = true

-- Soft pink, reapplied whenever the theme changes.
local function set_color()
  local pink = "#ff9ecf"
  vim.api.nvim_set_hl(0, "ScrollView", { bg = pink })
  vim.api.nvim_set_hl(0, "ScrollViewHover", { bg = pink })
end
set_color()
local group = vim.api.nvim_create_augroup("ScrollbarColor", { clear = true })
vim.api.nvim_create_autocmd("ColorScheme", { group = group, callback = set_color })
vim.api.nvim_create_autocmd("User", { group = group, pattern = "NvThemeReload", callback = set_color })

local function near_edge()
  local pos = vim.fn.getmousepos()
  local win = pos.winid
  if win == 0 or not vim.api.nvim_win_is_valid(win) then
    return false
  end
  if vim.api.nvim_win_get_config(win).relative ~= "" then
    return shown -- the pointer is on the scrollbar itself
  end
  return win == vim.api.nvim_get_current_win() and pos.wincol > vim.api.nvim_win_get_width(win) - ZONE
end

local function on_move()
  if near_edge() then
    timer:stop()
    hiding = false
    if not shown then
      shown = true
      scrollview.set_state(true)
    end
  elseif shown and not hiding then
    hiding = true
    timer:start(
      HIDE_DELAY,
      0,
      vim.schedule_wrap(function()
        if hiding then
          shown, hiding = false, false
          scrollview.set_state(false)
        end
      end)
    )
  end
end

vim.on_key(function(key, typed)
  if key == move or typed == move then
    vim.schedule(on_move)
  end
end, vim.api.nvim_create_namespace "scrollbar_hover")
