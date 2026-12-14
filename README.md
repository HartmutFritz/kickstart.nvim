# Neovim config

Personal Neovim config for Neovim 0.12+, started from
[kickstart.nvim](https://github.com/nvim-lua/kickstart.nvim) (see `LICENSE.md`).
Plugins are managed by [lazy.nvim](https://github.com/folke/lazy.nvim), and the plugin
versions are pinned in `lazy-lock.json`.

On the NixOS machines, `~/.config/nvim` is a symlink to this repo (created by the NixOS
activation script).

## Layout

```
init.lua                  leader keys, then loads lua/config/*
lua/config/options.lua    editor options
lua/config/lazy.lua       lazy.nvim bootstrap; imports every lua/plugins/*.lua
lua/config/keymaps.lua    global keymaps (leader prefixes are listed at the top)
lua/config/autocmds.lua   autocommands
lua/config/terminal.lua   floating terminal (<C-s>) and <leader>r (run file)
lua/config/health.lua     :checkhealth config
lua/plugins/*.lua         plugin specs, one file per topic (lsp, completion, telescope, ...)
lua/plugins/extras/*.lua  optional plugins that are not loaded (see below)
```

## External tools (from the NixOS config, not Mason)

| Tool | Used for |
|---|---|
| `clangd` (clang-tools), `gcc` | C language server |
| `python3.withPackages (ps: [ ps.python-lsp-server ps.python-lsp-ruff ])` | Python language server with ruff |
| `lua-language-server`, `stylua` | Lua language server and formatter |
| `tree-sitter`, a C compiler | building treesitter parsers |
| `gnumake` | building LuaSnip's regex support and telescope-fzf-native |
| `ripgrep`, `fd` | Telescope search |
| `texlive` with `latexmk`, `zathura` | VimTeX |

`:checkhealth config` checks the basics. To add a language server, install it through
NixOS and add it to the `servers` table in `lua/plugins/lsp.lua`.

## Optional plugins

The files in `lua/plugins/extras/` are not loaded. To turn one on, add it to the
`require('lazy').setup` list in `lua/config/lazy.lua`, e.g.:

```lua
{ import = 'plugins.extras.gitsigns' },
```

- `debug` – nvim-dap with a UI, set up for Go (install `delve` via NixOS)
- `gitsigns` – git hunk keymaps under `<leader>g`
- `indent_line` – indentation guides
- `lint` – nvim-lint (markdownlint)
- `neo-tree` – file tree on `\`
