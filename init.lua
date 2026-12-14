-- Neovim config (started from kickstart.nvim)
--
--   lua/config/options.lua   editor options
--   lua/config/lazy.lua      plugin manager; plugin specs live in lua/plugins/*.lua
--   lua/config/keymaps.lua   global keymaps
--   lua/config/autocmds.lua  autocommands
--   lua/config/terminal.lua  floating terminal and <leader>r (run file)
--
-- Language servers, formatters and build tools come from the NixOS config, not Mason.

-- Leader keys must be set before plugins are loaded
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- Set to true if you have a Nerd Font installed and selected in the terminal
vim.g.have_nerd_font = true

require 'config.options'
require 'config.lazy'
require 'config.keymaps'
require 'config.autocmds'
require 'config.terminal'
