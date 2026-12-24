require "nvchad.options"

local o = vim.o

-- Scrolling
o.mousescroll = "ver:2,hor:4" -- lines and columns per mouse wheel step
o.scrolloff = 5 -- lines kept visible above and below the cursor
o.smoothscroll = true -- scroll wrapped lines one screen line at a time

require "configs.scroll_limit"
