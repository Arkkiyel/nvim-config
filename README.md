# Neovim config

A small Neovim setup built on [NvChad](https://nvchad.com) v2.5, focused on comfortable scrolling.

## Features

- **Smooth scrolling** for <kbd>Ctrl</kbd>+<kbd>D</kbd>, <kbd>Ctrl</kbd>+<kbd>U</kbd>, `zz` and similar.
- **No scrolling past the end.** The view stops when the last line reaches the bottom of the window.
- **Soft pink scrollbar** that appears when the mouse is near the right edge, and can be dragged.
- **Format on save** for Lua, JavaScript, TypeScript, CSS, HTML and JSON.
- **Rainbow brackets** and Tree-sitter highlighting.
- Tokyo Night theme.

## Requirements

- Neovim 0.12 or newer (developed on 0.13)
- Git, a C compiler, `tree-sitter` CLI and ripgrep
- Node.js and npm, for the web language servers and Prettier
- A [Nerd Font](https://www.nerdfonts.com) in the terminal
- `wl-clipboard` (Wayland) or `xclip` (X11) for the system clipboard

## Installation

Back up an existing config first, then clone:

```sh
mv ~/.config/nvim ~/.config/nvim.bak
git clone https://github.com/Arkkiyel/nvim-config ~/.config/nvim
nvim
```

Plugins install on the first start. Then install the language servers and formatters from inside Neovim:

```vim
:MasonInstall html-lsp css-lsp typescript-language-server eslint-lsp prettier stylua
```

To get the exact plugin versions in `lazy-lock.json`, run `:Lazy restore`.

## Shortcuts

The leader key is <kbd>Space</kbd>. Shortcuts are the NvChad defaults, including:

| Keys | Mode | Action |
| --- | --- | --- |
| `;` | Normal | Enter command mode |
| `jk` | Insert | Leave insert mode |

Run `:NvCheatsheet` for the full list.

## Structure

```
init.lua               entry point, loads plugins and the modules below
lua/
├── chadrc.lua         theme and NvChad options
├── options.lua        editor options
├── mappings.lua       shortcuts
├── autocmds.lua       NvChad autocommands
├── plugins/init.lua   plugin list
└── configs/
    ├── conform.lua        formatters
    ├── lazy.lua           plugin manager
    ├── lspconfig.lua      language servers
    ├── scroll_limit.lua   stops scrolling at the end of the file
    └── scrollbar.lua      shows the scrollbar on hover
```

## Credits

Based on the [NvChad starter](https://github.com/NvChad/starter), which was inspired by the
[LazyVim starter](https://github.com/LazyVim/starter). Released into the public domain under the
[Unlicense](LICENSE).
