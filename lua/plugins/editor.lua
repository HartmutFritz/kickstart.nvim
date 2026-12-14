-- General editing and navigation plugins
return {
  'tpope/vim-sleuth', -- detect tabstop and shiftwidth automatically

  { -- Git signs in the gutter. More keymaps: lua/plugins/extras/gitsigns.lua
    'lewis6991/gitsigns.nvim',
    opts = {
      signs = {
        add = { text = '+' },
        change = { text = '~' },
        delete = { text = '_' },
        topdelete = { text = '‾' },
        changedelete = { text = '~' },
      },
    },
  },

  { -- Highlight TODO, NOTE, etc. in comments
    'folke/todo-comments.nvim',
    event = 'VimEnter',
    dependencies = { 'nvim-lua/plenary.nvim' },
    opts = { signs = false },
  },

  { -- File explorer as a buffer (<leader>e, see config/keymaps.lua)
    'stevearc/oil.nvim',
    lazy = false, -- lazy-loading oil is unreliable
    dependencies = { 'nvim-mini/mini.nvim' }, -- icons from mini.icons
    ---@module 'oil'
    ---@type oil.SetupOpts
    opts = {},
  },

  { -- Quick switching between a few marked files
    'ThePrimeagen/harpoon',
    branch = 'harpoon2',
    dependencies = { 'nvim-lua/plenary.nvim' },
    config = function()
      require('harpoon'):setup() -- harpoon2 needs `:setup()`, so no `opts = {}` here
    end,
    keys = {
      -- stylua: ignore start
      { '<leader>a', function() require('harpoon'):list():add() end, desc = 'Harpoon: [A]dd file' },
      { '<C-e>', function() local h = require 'harpoon'; h.ui:toggle_quick_menu(h:list()) end, desc = 'Harpoon: menu' },
      { '<C-h>', function() require('harpoon'):list():select(1) end, desc = 'Harpoon: file 1' },
      { '<C-j>', function() require('harpoon'):list():select(2) end, desc = 'Harpoon: file 2' },
      { '<C-k>', function() require('harpoon'):list():select(3) end, desc = 'Harpoon: file 3' },
      { '<C-l>', function() require('harpoon'):list():select(4) end, desc = 'Harpoon: file 4' },
      -- stylua: ignore end
    },
  },
}
