-- Stops scrolling once the last line reaches the bottom of the window.
local function clamp(win)
  if not vim.api.nvim_win_is_valid(win) or vim.api.nvim_win_get_config(win).relative ~= "" then
    return
  end
  local buf = vim.api.nvim_win_get_buf(win)
  if vim.bo[buf].buftype ~= "" or vim.wo[win].diff then
    return
  end
  local info = vim.fn.getwininfo(win)[1]
  local last = vim.api.nvim_buf_line_count(buf)
  if info.topline <= 1 or info.botline < last then
    return
  end
  local height = vim.api.nvim_win_get_height(win)
  local function rows(top)
    return vim.api.nvim_win_text_height(win, { start_row = top - 1, max_height = height }).all
  end
  local top = info.topline
  while top > 1 and rows(top) < height do
    top = top - 1
  end
  if top < info.topline then
    vim.api.nvim_win_call(win, function()
      vim.fn.winrestview { topline = top, skipcol = 0 }
    end)
  end
end

vim.api.nvim_create_autocmd("WinScrolled", {
  group = vim.api.nvim_create_augroup("ScrollLimit", { clear = true }),
  callback = function()
    for id in pairs(vim.v.event) do
      local win = tonumber(id)
      if win then
        clamp(win)
      end
    end
  end,
})

-- Ignore the mouse wheel when the window under the pointer is already at the end.
local function at_end()
  local win = vim.fn.getmousepos().winid
  if win == 0 or not vim.api.nvim_win_is_valid(win) then
    return false
  end
  local buf = vim.api.nvim_win_get_buf(win)
  if vim.bo[buf].buftype ~= "" then
    return false
  end
  local info = vim.fn.getwininfo(win)[1]
  if info.botline < vim.api.nvim_buf_line_count(buf) then
    return false
  end
  local height = vim.api.nvim_win_get_height(win)
  return vim.api.nvim_win_text_height(win, { start_row = info.topline - 1, max_height = height + 1 }).all <= height
end

-- Insert mode is left unmapped on purpose; the WinScrolled handler covers it.
vim.keymap.set({ "n", "x" }, "<ScrollWheelDown>", function()
  return at_end() and "" or "<ScrollWheelDown>"
end, { expr = true, desc = "Scroll down, stop at the end of the file" })
