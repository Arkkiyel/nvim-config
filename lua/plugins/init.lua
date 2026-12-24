return {
  -- Formatting
  {
    "stevearc/conform.nvim",
    event = "BufWritePre", -- needed for format on save
    opts = require "configs.conform",
  },

  -- Language servers
  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },

  -- Syntax highlighting
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        "vim",
        "lua",
        "vimdoc",
        "html",
        "css",
        "javascript",
        "typescript",
        "json",
      },
    },
  },

  -- Rainbow brackets
  {
    "HiPhish/rainbow-delimiters.nvim",
    event = "BufReadPost",
    config = function()
      local rainbow_delimiters = require "rainbow-delimiters"

      vim.g.rainbow_delimiters = {
        strategy = {
          [""] = rainbow_delimiters.strategy["global"],
          vim = rainbow_delimiters.strategy["local"],
        },
        query = {
          [""] = "rainbow-delimiters",
          lua = "rainbow-blocks",
        },
        highlight = {
          "RainbowDelimiterRed",
          "RainbowDelimiterYellow",
          "RainbowDelimiterBlue",
          "RainbowDelimiterOrange",
          "RainbowDelimiterGreen",
          "RainbowDelimiterViolet",
          "RainbowDelimiterCyan",
        },
      }
    end,
  },

  -- Smooth scrolling for Ctrl+d, Ctrl+u, Ctrl+f, Ctrl+b, zz and similar
  {
    "karb94/neoscroll.nvim",
    event = "User FilePost",
    opts = {
      easing = "sine",
      duration_multiplier = 0.7, -- lower is faster
    },
  },

  -- Draggable scrollbar, shown when the mouse is near the right edge
  {
    "dstein64/nvim-scrollview",
    event = "User FilePost",
    opts = {
      excluded_filetypes = { "NvimTree", "TelescopePrompt", "lazy", "mason" },
      current_only = true,
      on_startup = false, -- configs/scrollbar.lua shows it on hover
      signs_on_startup = { "diagnostics", "search" },
    },
    config = function(_, opts)
      require("scrollview").setup(opts)
      require "configs.scrollbar"
    end,
  },
}
