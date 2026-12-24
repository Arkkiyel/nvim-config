require("nvchad.configs.lspconfig").defaults()

-- To change the options of a server, see `:h vim.lsp.config`.
vim.lsp.enable { "html", "cssls", "ts_ls", "eslint" }
