return {
  formatters_by_ft = {
    lua = { "stylua" },
    javascript = { "prettier" },
    typescript = { "prettier" },
    css = { "prettier" },
    html = { "prettier" },
    json = { "prettier" },
  },

  format_on_save = {
    timeout_ms = 500, -- skip formatting instead of blocking the editor
    lsp_format = "fallback",
  },
}
