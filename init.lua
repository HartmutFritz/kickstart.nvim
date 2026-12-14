-- Set <space> as the leader key
-- See `:help mapleader`
--  NOTE: Must happen before plugins are loaded (otherwise wrong leader will be used)
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- Set to true if you have a Nerd Font installed and selected in the terminal
vim.g.have_nerd_font = true

-- [[ Setting options ]]
-- See `:help vim.opt`
-- NOTE: You can change these options as you wish!
--  For more options, you can see `:help option-list`

-- Make line numbers default
vim.opt.number = true
-- You can also add relative line numbers, to help with jumping.
--  Experiment for yourself to see if you like it!
-- vim.opt.relativenumber = true

-- Enable mouse mode, can be useful for resizing splits for example!
vim.opt.mouse = 'a'

-- Don't show the mode, since it's already in the status line
vim.opt.showmode = false

-- Sync clipboard between OS and Neovim.
--  Schedule the setting after `UiEnter` because it can increase startup-time.
--  Remove this option if you want your OS clipboard to remain independent.
--  See `:help 'clipboard'`
vim.schedule(function()
  vim.opt.clipboard = 'unnamedplus'
end)

-- Enable break indent
vim.opt.breakindent = true

-- Save undo history
vim.opt.undofile = true

-- Case-insensitive searching UNLESS \C or one or more capital letters in the search term
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Keep signcolumn on by default
vim.opt.signcolumn = 'yes'

-- Decrease update time
vim.opt.updatetime = 250

-- Decrease mapped sequence wait time
vim.opt.timeoutlen = 300

-- Configure how new splits should be opened
vim.opt.splitright = true
vim.opt.splitbelow = true

-- Sets how neovim will display certain whitespace characters in the editor.
--  See `:help 'list'`
--  and `:help 'listchars'`
vim.opt.list = false
vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }

-- Preview substitutions live, as you type!
vim.opt.inccommand = 'split'

-- Show which line your cursor is on
vim.opt.cursorline = false

-- Minimal number of screen lines to keep above and below the cursor.
vim.opt.scrolloff = 10

-- [[ Basic Keymaps ]]
--  See `:help vim.keymap.set()`

-- Clear highlights on search when pressing <Esc> in normal mode
--  See `:help hlsearch`
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')

-- Diagnostic keymaps
--  (<leader>q is :wq, see REMAP section below)
vim.keymap.set('n', '<leader>xl', vim.diagnostic.setloclist, { desc = 'Open diagnostic [L]ocation list' })

-- Exit terminal mode in the builtin terminal with a shortcut that is a bit easier
-- for people to discover. Otherwise, you normally need to press <C-\><C-n>, which
-- is not what someone will guess without a bit more experience.
--
-- NOTE: This won't work in all terminal emulators/tmux/etc. Try your own mapping
-- or just use <C-\><C-n> to exit terminal mode
vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

-- TIP: Disable arrow keys in normal mode
-- vim.keymap.set('n', '<left>', '<cmd>echo "Use h to move!!"<CR>')
-- vim.keymap.set('n', '<right>', '<cmd>echo "Use l to move!!"<CR>')
-- vim.keymap.set('n', '<up>', '<cmd>echo "Use k to move!!"<CR>')
-- vim.keymap.set('n', '<down>', '<cmd>echo "Use j to move!!"<CR>')

-- Keybinds to make split navigation easier.
--  Use CTRL+<hjkl> to switch between windows
--
--  See `:help wincmd` for a list of all window commands
-- vim.keymap.set('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
-- vim.keymap.set('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
-- vim.keymap.set('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
-- vim.keymap.set('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })

-- [[ Basic Autocommands ]]
--  See `:help lua-guide-autocommands`

-- Highlight when yanking (copying) text
--  Try it with `yap` in normal mode
--  See `:help vim.hl.on_yank()`
vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking (copying) text',
  group = vim.api.nvim_create_augroup('kickstart-highlight-yank', { clear = true }),
  callback = function()
    vim.hl.on_yank()
  end,
})

-- [[ Install `lazy.nvim` plugin manager ]]
--    See `:help lazy.nvim.txt` or https://github.com/folke/lazy.nvim for more info
local lazypath = vim.fn.stdpath 'data' .. '/lazy/lazy.nvim'
if not vim.uv.fs_stat(lazypath) then
  local lazyrepo = 'https://github.com/folke/lazy.nvim.git'
  local out = vim.fn.system { 'git', 'clone', '--filter=blob:none', '--branch=stable', lazyrepo, lazypath }
  if vim.v.shell_error ~= 0 then
    error('Error cloning lazy.nvim:\n' .. out)
  end
end
vim.opt.rtp:prepend(lazypath)

-- [[ Configure and install plugins ]]
--
--  To check the current status of your plugins, run
--    :Lazy
--
--  You can press `?` in this menu for help. Use `:q` to close the window
--
--  To update plugins you can run
--    :Lazy update
--
-- NOTE: Here is where you install your plugins.
require('lazy').setup({
  -- NOTE: Plugins can be added with a link (or for a github repo: 'owner/repo' link).
  'tpope/vim-sleuth', -- Detect tabstop and shiftwidth automatically

  -- NOTE: Plugins can also be added by using a table,
  -- with the first argument being the link and the following
  -- keys can be used to configure plugin behavior/loading/etc.
  --
  -- Use `opts = {}` to automatically pass options to a plugin's `setup()` function, forcing the plugin to be loaded.

  -- Alternatively, use `config = function() ... end` for full control over the configuration.
  -- If you prefer to call `setup` explicitly, use:
  --    {
  --        'lewis6991/gitsigns.nvim',
  --        config = function()
  --            require('gitsigns').setup({
  --                -- Your gitsigns configuration here
  --            })
  --        end,
  --    }
  --
  -- Here is a more advanced example where we pass configuration
  -- options to `gitsigns.nvim`.
  --
  -- See `:help gitsigns` to understand what the configuration keys do
  { -- Adds git related signs to the gutter, as well as utilities for managing changes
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

  -- NOTE: Plugins can also be configured to run Lua code when they are loaded.
  --
  -- This is often very useful to both group configuration, as well as handle
  -- lazy loading plugins that don't need to be loaded immediately at startup.
  --
  -- For example, in the following configuration, we use:
  --  event = 'VimEnter'
  --
  -- which loads which-key before all the UI elements are loaded. Events can be
  -- normal autocommands events (`:help autocmd-events`).
  --
  -- Then, because we use the `opts` key (recommended), the configuration runs
  -- after the plugin has been loaded as `require(MODULE).setup(opts)`.

  -- { -- Useful plugin to show you pending keybinds.
  --   'folke/which-key.nvim',
  --   event = 'VimEnter', -- Sets the loading event to 'VimEnter'
  --   opts = {
  --     -- delay between pressing a key and opening which-key (milliseconds)
  --     -- this setting is independent of vim.opt.timeoutlen
  --     delay = 0,
  --     icons = {
  --       -- set icon mappings to true if you have a Nerd Font
  --       mappings = vim.g.have_nerd_font,
  --       -- If you are using a Nerd Font: set icons.keys to an empty table which will use the
  --       -- default which-key.nvim defined Nerd Font icons, otherwise define a string table
  --       keys = vim.g.have_nerd_font and {} or {
  --         Up = '<Up> ',
  --         Down = '<Down> ',
  --         Left = '<Left> ',
  --         Right = '<Right> ',
  --         C = '<C-…> ',
  --         M = '<M-…> ',
  --         D = '<D-…> ',
  --         S = '<S-…> ',
  --         CR = '<CR> ',
  --         Esc = '<Esc> ',
  --         ScrollWheelDown = '<ScrollWheelDown> ',
  --         ScrollWheelUp = '<ScrollWheelUp> ',
  --         NL = '<NL> ',
  --         BS = '<BS> ',
  --         Space = '<Space> ',
  --         Tab = '<Tab> ',
  --         F1 = '<F1>',
  --         F2 = '<F2>',
  --         F3 = '<F3>',
  --         F4 = '<F4>',
  --         F5 = '<F5>',
  --         F6 = '<F6>',
  --         F7 = '<F7>',
  --         F8 = '<F8>',
  --         F9 = '<F9>',
  --         F10 = '<F10>',
  --         F11 = '<F11>',
  --         F12 = '<F12>',
  --       },
  --     },
  --
  --     -- Document existing key chains
  --     spec = {
  --       -- { '<leader>c', group = '[C]ode', mode = { 'n', 'x' } },
  --       { '<leader>x', group = 'Diagnostics / e[x]tras' },
  --       -- { '<leader>r', group = '[R]ename' },
  --       { '<leader>s', group = '[S]earch' },
  --       { '<leader>g', group = '[G]it', mode = { 'n', 'x' } },
  --       { '<leader>l', group = '[L]aTeX' },
  --     },
  --   },
  -- },

  -- NOTE: Plugins can specify dependencies.
  --
  -- The dependencies are proper plugin specifications as well - anything
  -- you do for a plugin at the top level, you can do for a dependency.
  --
  -- Use the `dependencies` key to specify the dependencies of a particular plugin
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

  {
    'lervag/vimtex',
    lazy = false,
    init = function()
      vim.g.vimtex_view_method = 'zathura_simple'
      vim.g.vimtex_compiler_method = 'latexmk'
    end,
  },

  { -- Fuzzy Finder (files, lsp, etc)
    'nvim-telescope/telescope.nvim',
    event = 'VimEnter',
    dependencies = {
      'nvim-lua/plenary.nvim',
      { -- If encountering errors, see telescope-fzf-native README for installation instructions
        'nvim-telescope/telescope-fzf-native.nvim',

        -- `build` is used to run some command when the plugin is installed/updated.
        -- This is only run then, not every time Neovim starts up.
        build = 'make',

        -- `cond` is a condition used to determine whether this plugin should be
        -- installed and loaded.
        cond = function()
          return vim.fn.executable 'make' == 1
        end,
      },
      { 'nvim-telescope/telescope-ui-select.nvim' },

      -- Icons come from mini.icons (in mini.nvim), which stands in for nvim-web-devicons.
      'nvim-mini/mini.nvim',
    },
    config = function()
      -- Telescope is a fuzzy finder that comes with a lot of different things that
      -- it can fuzzy find! It's more than just a "file finder", it can search
      -- many different aspects of Neovim, your workspace, LSP, and more!
      --
      -- The easiest way to use Telescope, is to start by doing something like:
      --  :Telescope help_tags
      --
      -- After running this command, a window will open up and you're able to
      -- type in the prompt window. You'll see a list of `help_tags` options and
      -- a corresponding preview of the help.
      --
      -- Two important keymaps to use while in Telescope are:
      --  - Insert mode: <c-/>
      --  - Normal mode: ?
      --
      -- This opens a window that shows you all of the keymaps for the current
      -- Telescope picker. This is really useful to discover what Telescope can
      -- do as well as how to actually do it!

      -- [[ Configure Telescope ]]
      -- See `:help telescope` and `:help telescope.setup()`
      require('telescope').setup {
        -- You can put your default mappings / updates / etc. in here
        --  All the info you're looking for is in `:help telescope.setup()`
        --
        -- defaults = {
        --   mappings = {
        --     i = { ['<c-enter>'] = 'to_fuzzy_refine' },
        --   },
        -- },
        -- pickers = {}
        extensions = {
          ['ui-select'] = {
            require('telescope.themes').get_dropdown(),
          },
        },
      }

      -- Enable Telescope extensions if they are installed
      pcall(require('telescope').load_extension, 'fzf')
      pcall(require('telescope').load_extension, 'ui-select')

      -- See `:help telescope.builtin`
      local builtin = require 'telescope.builtin'
      vim.keymap.set('n', '<leader>sh', builtin.help_tags, { desc = '[S]earch [H]elp' })
      vim.keymap.set('n', '<leader>sk', builtin.keymaps, { desc = '[S]earch [K]eymaps' })
      vim.keymap.set('n', '<leader>sf', builtin.find_files, { desc = '[S]earch [F]iles' })
      vim.keymap.set('n', '<leader>o', builtin.find_files, { desc = '[S]earch [F]iles' })
      vim.keymap.set('n', '<leader>ss', builtin.builtin, { desc = '[S]earch [S]elect Telescope' })
      vim.keymap.set('n', '<leader>sw', builtin.grep_string, { desc = '[S]earch current [W]ord' })
      vim.keymap.set('n', '<leader>sg', builtin.live_grep, { desc = '[S]earch by [G]rep' })
      vim.keymap.set('n', '<leader>sd', builtin.diagnostics, { desc = '[S]earch [D]iagnostics' })
      vim.keymap.set('n', '<leader>sr', builtin.resume, { desc = '[S]earch [R]esume' })
      vim.keymap.set('n', '<leader>s.', builtin.oldfiles, { desc = '[S]earch Recent Files ("." for repeat)' })
      vim.keymap.set('n', '<leader><leader>', builtin.buffers, { desc = '[ ] Find existing buffers' })

      -- Slightly advanced example of overriding default behavior and theme
      vim.keymap.set('n', '<leader>/', function()
        -- You can pass additional configuration to Telescope to change the theme, layout, etc.
        builtin.current_buffer_fuzzy_find(require('telescope.themes').get_dropdown {
          winblend = 10,
          previewer = false,
        })
      end, { desc = '[/] Fuzzily search in current buffer' })

      -- It's also possible to pass additional configuration options.
      --  See `:help telescope.builtin.live_grep()` for information about particular keys
      vim.keymap.set('n', '<leader>s/', function()
        builtin.live_grep {
          grep_open_files = true,
          prompt_title = 'Live Grep in Open Files',
        }
      end, { desc = '[S]earch [/] in Open Files' })

      -- Shortcut for searching your Neovim configuration files
      vim.keymap.set('n', '<leader>sn', function()
        builtin.find_files { cwd = vim.fn.stdpath 'config' }
      end, { desc = '[S]earch [N]eovim files' })
    end,
  },

  -- LSP Plugins
  {
    -- `lazydev` configures Lua LSP for your Neovim config, runtime and plugins
    -- used for completion, annotations and signatures of Neovim apis
    'folke/lazydev.nvim',
    ft = 'lua',
    opts = {
      library = {
        -- Load luvit types when the `vim.uv` word is found
        { path = '${3rd}/luv/library', words = { 'vim%.uv' } },
      },
    },
  },
  {
    -- Main LSP Configuration
    'neovim/nvim-lspconfig',
    -- nvim-lspconfig only provides the default server configs (its `lsp/*.lua` files).
    -- The servers themselves come from the NixOS config (environment.systemPackages),
    -- not from Mason: Nix pins them via the flake lock and composes pylsp with its plugins.
    dependencies = {
      -- Useful status updates for LSP.
      { 'j-hui/fidget.nvim', opts = {} },

      -- Allows extra capabilities provided by nvim-cmp
      'hrsh7th/cmp-nvim-lsp',
    },
    config = function()
      -- Brief aside: **What is LSP?**
      --
      -- LSP is an initialism you've probably heard, but might not understand what it is.
      --
      -- LSP stands for Language Server Protocol. It's a protocol that helps editors
      -- and language tooling communicate in a standardized fashion.
      --
      -- In general, you have a "server" which is some tool built to understand a particular
      -- language (such as `gopls`, `lua_ls`, `rust_analyzer`, etc.). These Language Servers
      -- (sometimes called LSP servers, but that's kind of like ATM Machine) are standalone
      -- processes that communicate with some "client" - in this case, Neovim!
      --
      -- LSP provides Neovim with features like:
      --  - Go to definition
      --  - Find references
      --  - Autocompletion
      --  - Symbol Search
      --  - and more!
      --
      -- Thus, Language Servers are external tools that must be installed separately from
      -- Neovim. Here they are installed through the NixOS config.
      --
      -- If you're wondering about lsp vs treesitter, you can check out the wonderfully
      -- and elegantly composed help section, `:help lsp-vs-treesitter`

      --  This function gets run when an LSP attaches to a particular buffer.
      --    That is to say, every time a new file is opened that is associated with
      --    an lsp (for example, opening `main.rs` is associated with `rust_analyzer`) this
      --    function will be executed to configure the current buffer
      vim.api.nvim_create_autocmd('LspAttach', {
        group = vim.api.nvim_create_augroup('kickstart-lsp-attach', { clear = true }),
        callback = function(event)
          -- NOTE: Remember that Lua is a real programming language, and as such it is possible
          -- to define small helper and utility functions so you don't have to repeat yourself.
          --
          -- In this case, we create a function that lets us more easily define mappings specific
          -- for LSP related items. It sets the mode, buffer and description for us each time.
          local map = function(keys, func, desc, mode)
            mode = mode or 'n'
            vim.keymap.set(mode, keys, func, { buffer = event.buf, desc = 'LSP: ' .. desc })
          end

          -- Jump to the definition of the word under your cursor.
          --  This is where a variable was first declared, or where a function is defined, etc.
          --  To jump back, press <C-t>.
          map('gd', require('telescope.builtin').lsp_definitions, '[G]oto [D]efinition')

          -- Find references for the word under your cursor.
          --  Overrides Neovim's built-in `grr` (quickfix list) with Telescope.
          --  NOTE: Don't map plain `gr`: Neovim 0.11+ has built-in `grn`, `grr`, `gra`, `gri`,
          --  `grt` and `grx`, so a `gr` mapping would wait for 'timeoutlen' every time.
          map('grr', require('telescope.builtin').lsp_references, '[G]oto [R]eferences')

          -- Jump to the implementation of the word under your cursor.
          --  Useful when your language has ways of declaring types without an actual implementation.
          map('gI', require('telescope.builtin').lsp_implementations, '[G]oto [I]mplementation')
          map('gri', require('telescope.builtin').lsp_implementations, '[G]oto [I]mplementation')

          -- Jump to the type of the word under your cursor.
          --  Useful when you're not sure what type a variable is and you want to see
          --  the definition of its *type*, not where it was *defined*.
          map('<leader>D', require('telescope.builtin').lsp_type_definitions, 'Type [D]efinition')
          map('grt', require('telescope.builtin').lsp_type_definitions, '[G]oto [T]ype Definition')

          -- Fuzzy find all the symbols in your current document.
          --  Symbols are things like variables, functions, types, etc.
          --  (Overrides Neovim's built-in `gO`; not under <leader>d, which is the black-hole delete.)
          map('gO', require('telescope.builtin').lsp_document_symbols, 'Open Document Symbols')

          -- Fuzzy find all the symbols in your current workspace.
          --  Similar to document symbols, except searches over your entire project.
          --  (Not under <leader>w, which is save.)
          map('gW', require('telescope.builtin').lsp_dynamic_workspace_symbols, 'Open [W]orkspace Symbols')

          -- Rename the variable under your cursor.
          --  Most Language Servers support renaming across files, etc.
          map('<leader>n', vim.lsp.buf.rename, 'Re[n]ame')

          -- Execute a code action, usually your cursor needs to be on top of an error
          -- or a suggestion from your LSP for this to activate.
          --  Use Neovim's built-in `gra` (normal and visual mode).
          --  (Not under <leader>c, which is comment.)

          -- WARN: This is not Goto Definition, this is Goto Declaration.
          --  For example, in C this would take you to the header.
          map('gD', vim.lsp.buf.declaration, '[G]oto [D]eclaration')

          -- The following two autocommands are used to highlight references of the
          -- word under your cursor when your cursor rests there for a little while.
          --    See `:help CursorHold` for information about when this is executed
          --
          -- When you move your cursor, the highlights will be cleared (the second autocommand).
          local client = vim.lsp.get_client_by_id(event.data.client_id)
          if client and client:supports_method(vim.lsp.protocol.Methods.textDocument_documentHighlight, event.buf) then
            local highlight_augroup = vim.api.nvim_create_augroup('kickstart-lsp-highlight', { clear = false })
            vim.api.nvim_create_autocmd({ 'CursorHold', 'CursorHoldI' }, {
              buffer = event.buf,
              group = highlight_augroup,
              callback = vim.lsp.buf.document_highlight,
            })

            vim.api.nvim_create_autocmd({ 'CursorMoved', 'CursorMovedI' }, {
              buffer = event.buf,
              group = highlight_augroup,
              callback = vim.lsp.buf.clear_references,
            })

            vim.api.nvim_create_autocmd('LspDetach', {
              group = vim.api.nvim_create_augroup('kickstart-lsp-detach', { clear = true }),
              callback = function(event2)
                vim.lsp.buf.clear_references()
                vim.api.nvim_clear_autocmds { group = 'kickstart-lsp-highlight', buffer = event2.buf }
              end,
            })
          end

          -- The following code creates a keymap to toggle inlay hints in your
          -- code, if the language server you are using supports them
          --
          -- This may be unwanted, since they displace some of your code
          if client and client:supports_method(vim.lsp.protocol.Methods.textDocument_inlayHint, event.buf) then
            -- (Not under <leader>t, which is :q!)
            map('<leader>xh', function()
              vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled { bufnr = event.buf })
            end, 'Toggle Inlay [H]ints')
          end
        end,
      })

      -- Diagnostic Config
      -- See :help vim.diagnostic.Opts
      vim.diagnostic.config {
        severity_sort = true,
        float = { border = 'rounded', source = 'if_many' },
        underline = { severity = vim.diagnostic.severity.ERROR },
        signs = vim.g.have_nerd_font and {
          text = {
            [vim.diagnostic.severity.ERROR] = '󰅚 ',
            [vim.diagnostic.severity.WARN] = '󰀪 ',
            [vim.diagnostic.severity.INFO] = '󰋽 ',
            [vim.diagnostic.severity.HINT] = '󰌶 ',
          },
        } or {},
        virtual_text = {
          source = 'if_many',
          spacing = 2,
        },
      }

      -- LSP servers and clients are able to communicate to each other what features they support.
      --  By default, Neovim doesn't support everything that is in the LSP specification.
      --  When you add nvim-cmp, luasnip, etc. Neovim now has *more* capabilities.
      --  So, we create new capabilities with nvim cmp, and then broadcast that to the servers.
      local capabilities = vim.lsp.protocol.make_client_capabilities()
      capabilities = vim.tbl_deep_extend('force', capabilities, require('cmp_nvim_lsp').default_capabilities())

      -- Enable the following language servers
      --  Feel free to add/remove any LSPs that you want here. Install the binary via NixOS first.
      --
      --  Add any additional override configuration in the following tables. Available keys are:
      --  - cmd (table): Override the default command used to start the server
      --  - filetypes (table): Override the default list of associated filetypes for the server
      --  - capabilities (table): Override fields in capabilities. Can be used to disable certain LSP features.
      --  - settings (table): Override the default settings passed when initializing the server.
      --        For example, to see the options for `lua_ls`, you could go to: https://luals.github.io/wiki/settings/
      --  The tables are merged on top of nvim-lspconfig's defaults (see `:help vim.lsp.config()`),
      --  so only list what differs. Binaries are found on $PATH (provided by Nix).
      local servers = {
        clangd = {
          cmd = {
            'clangd',
            '--background-index',
            -- Let clangd ask gcc for its system include paths (gcc comes from Nix)
            '--query-driver=/run/current-system/sw/bin/gcc,/nix/store/*/bin/gcc',
          },
          filetypes = { 'c' },
        },
        -- gopls = {},
        -- pyright = {
        --   settings = {
        --     python = {
        --       analysis = {
        --         typeCheckingMode = 'basic',
        --         strictOptional = false,
        --         diagnosticSeverityOverrides = {
        --           reportGeneralTypeIssues = 'none',
        --           reportOptionalSubscript = 'none',
        --           reportOptionalMemberAccess = 'none',
        --           reportOptionalIterable = 'none',
        --           reportOptionalCall = 'none',
        --         },
        --       },
        --     },
        --   },
        -- },
        pylsp = {
          settings = {
            pylsp = {
              plugins = {
                -- ruff (python-lsp-ruff) replaces these linters
                pycodestyle = { enabled = false },
                pyflakes = { enabled = false },
                mccabe = { enabled = false },
                ruff = {
                  enabled = true,
                  -- Linting only, no formatting:
                  format = { 'I' }, -- only import sorting, or set to {} for no formatting
                  lineLength = 88,
                },
              },
            },
          },
        },
        -- rust_analyzer = {},
        -- ... etc. See `:help lspconfig-all` for a list of all the pre-configured LSPs
        --
        -- Some languages (like typescript) have entire language plugins that can be useful:
        --    https://github.com/pmizio/typescript-tools.nvim
        --
        -- But for many setups, the LSP (`ts_ls`) will work just fine
        -- ts_ls = {},
        --

        lua_ls = {
          -- cmd = { ... },
          -- filetypes = { ... },
          -- capabilities = {},
          settings = {
            Lua = {
              completion = {
                callSnippet = 'Replace',
              },
              -- You can toggle below to ignore Lua_LS's noisy `missing-fields` warnings
              -- diagnostics = { disable = { 'missing-fields' } },
            },
          },
        },
      }

      -- Capabilities for every server, then the per-server overrides, then start them.
      vim.lsp.config('*', { capabilities = capabilities })
      for name, config in pairs(servers) do
        vim.lsp.config(name, config)
      end
      vim.lsp.enable(vim.tbl_keys(servers))
    end,
  },

  { -- Autoformat
    'stevearc/conform.nvim',
    event = { 'BufWritePre' },
    cmd = { 'ConformInfo' },
    keys = {
      {
        '<leader>f',
        function()
          require('conform').format { async = true, lsp_format = 'fallback' }
        end,
        mode = { 'n', 'x' },
        desc = '[F]ormat buffer',
      },
    },
    opts = {
      notify_on_error = false,
      format_on_save = function(bufnr)
        -- Disable "format_on_save lsp_fallback" for languages that don't
        -- have a well standardized coding style. You can add additional
        -- languages here or re-enable it for the disabled ones.
        local disable_filetypes = { c = true, cpp = true, python = true }
        local lsp_format_opt
        if disable_filetypes[vim.bo[bufnr].filetype] then
          lsp_format_opt = 'never'
        else
          lsp_format_opt = 'fallback'
        end
        return {
          timeout_ms = 500,
          lsp_format = lsp_format_opt,
        }
      end,
      formatters_by_ft = {
        lua = { 'stylua' },
        -- Conform can also run multiple formatters sequentially
        -- python = { "isort", "black" },
        --
        -- You can use 'stop_after_first' to run the first available formatter from the list
        -- javascript = { "prettierd", "prettier", stop_after_first = true },
      },
    },
  },

  { -- Autocompletion
    'hrsh7th/nvim-cmp',
    event = 'InsertEnter',
    dependencies = {
      -- Snippet Engine & its associated nvim-cmp source
      {
        'L3MON4D3/LuaSnip',
        build = (function()
          -- Build Step is needed for regex support in snippets.
          -- This step is not supported in many windows environments.
          -- Remove the below condition to re-enable on windows.
          if vim.fn.has 'win32' == 1 or vim.fn.executable 'make' == 0 then
            return
          end
          return 'make install_jsregexp'
        end)(),
        dependencies = {
          -- `friendly-snippets` contains a variety of premade snippets.
          --    See the README about individual language/framework/plugin snippets:
          --    https://github.com/rafamadriz/friendly-snippets
          -- {
          --   'rafamadriz/friendly-snippets',
          --   config = function()
          --     require('luasnip.loaders.from_vscode').lazy_load()
          --   end,
          -- },
        },
      },
      'saadparwaiz1/cmp_luasnip',

      -- Adds other completion capabilities.
      --  nvim-cmp does not ship with all sources by default. They are split
      --  into multiple repos for maintenance purposes.
      'hrsh7th/cmp-nvim-lsp',
      'hrsh7th/cmp-omni', -- LaTeX (VimTeX omnifunc)
      'hrsh7th/cmp-path',
      'hrsh7th/cmp-nvim-lsp-signature-help',
    },
    config = function()
      -- See `:help cmp`
      local cmp = require 'cmp'
      local luasnip = require 'luasnip'
      luasnip.config.setup {}

      cmp.setup {
        snippet = {
          expand = function(args)
            luasnip.lsp_expand(args.body)
          end,
        },
        completion = { completeopt = 'menu,menuone,noinsert' },

        -- For an understanding of why these mappings were
        -- chosen, you will need to read `:help ins-completion`
        --
        -- No, but seriously. Please read `:help ins-completion`, it is really good!
        mapping = cmp.mapping.preset.insert {
          -- Select the [n]ext item
          ['<C-n>'] = cmp.mapping.select_next_item(),
          -- Select the [p]revious item
          ['<C-p>'] = cmp.mapping.select_prev_item(),

          -- Scroll the documentation window [b]ack / [f]orward
          ['<C-b>'] = cmp.mapping.scroll_docs(-4),
          ['<C-f>'] = cmp.mapping.scroll_docs(4),

          -- Accept ([y]es) the completion.
          --  This will auto-import if your LSP supports it.
          --  This will expand snippets if the LSP sent a snippet.
          ['<C-y>'] = cmp.mapping.confirm { select = true },
          ['<Tab>'] = cmp.mapping.confirm { select = true },

          -- If you prefer more traditional completion keymaps,
          -- you can uncomment the following lines
          -- ['<CR>'] = cmp.mapping.confirm { select = true },
          -- ['<Tab>'] = cmp.mapping.select_next_item(),
          -- ['<S-Tab>'] = cmp.mapping.select_prev_item(),

          -- Manually trigger a completion from nvim-cmp.
          --  Generally you don't need this, because nvim-cmp will display
          --  completions whenever it has completion options available.
          ['<C-Space>'] = cmp.mapping.complete {},

          -- Think of <c-l> as moving to the right of your snippet expansion.
          --  So if you have a snippet that's like:
          --  function $name($args)
          --    $body
          --  end
          --
          -- <c-l> will move you to the right of each of the expansion locations.
          -- <c-h> is similar, except moving you backwards.
          ['<C-l>'] = cmp.mapping(function()
            if luasnip.expand_or_locally_jumpable() then
              luasnip.expand_or_jump()
            end
          end, { 'i', 's' }),
          ['<C-h>'] = cmp.mapping(function()
            if luasnip.locally_jumpable(-1) then
              luasnip.jump(-1)
            end
          end, { 'i', 's' }),

          -- For more advanced Luasnip keymaps (e.g. selecting choice nodes, expansion) see:
          --    https://github.com/L3MON4D3/LuaSnip?tab=readme-ov-file#keymaps
        },
        sources = {
          {
            name = 'lazydev',
            -- set group index to 0 to skip loading LuaLS completions as lazydev recommends it
            group_index = 0,
          },
          { name = 'nvim_lsp' },
          { name = 'luasnip' },
          { name = 'omni' }, -- VimTeX
          { name = 'path' },
          { name = 'nvim_lsp_signature_help' },
        },
      }
    end,
  },

  {
    -- If you want to see what colorschemes are already installed, you can use `:Telescope colorscheme`.

    'rose-pine/neovim',
    priority = 1000, -- Make sure to load this before all the other start plugins.
    config = function()
      require('rose-pine').setup {
        enable = {
          terminal = false,
          legacy_highlights = true, -- Improve compatibility for previous versions of Neovim
          migrations = true, -- Handle deprecated options automatically
        },
        styles = {
          bold = true,
          italic = true,
          transparency = true,
        },
      }
      vim.cmd 'colorscheme rose-pine'
      -- vim.cmd("colorscheme rose-pine-main")
      -- vim.cmd 'colorscheme rose-pine-moon'
      -- vim.cmd("colorscheme rose-pine-dawn")
    end,

    -- 'folke/tokyonight.nvim',
    -- priority = 1000, -- Make sure to load this before all the other start plugins.
    -- config = function()
    --   ---@diagnostic disable-next-line: missing-fields
    --   require('tokyonight').setup {
    --     styles = {
    --       comments = { italic = false }, -- Disable italics in comments
    --     },
    --   }
    --
    --   -- Load the colorscheme here.
    --   -- Like many other themes, this one has different styles, and you could load
    --   -- any other, such as 'tokyonight-storm', 'tokyonight-moon', or 'tokyonight-day'.
    --   vim.cmd.colorscheme 'tokyonight-night'
    -- end,

    -- 'neanias/everforest-nvim',
    -- priority = 1000, -- Make sure to load this before all the other start plugins.
    -- config = function()
    --   require('everforest').setup {
    --     transparent_background_level = 1,
    --   }
    --   vim.cmd [[colorscheme everforest]]
    -- end,

    -- "catppuccin/nvim",
    -- priority = 1000, -- Make sure to load this before all the other start plugins.
    -- config = function()
    -- 	require("catppuccin").setup({
    -- 		transparent_background = true, -- disables setting the background color.
    -- 	})
    -- 	vim.cmd.colorscheme("catppuccin")
    -- end,

    -- 'olimorris/onedarkpro.nvim',
    -- priority = 1000, -- Make sure to load this before all the other start plugins.
    -- config = function()
    --   require('onedarkpro').setup {
    --     options = {
    --       transparency = false,
    --     },
    --   }
    --   vim.cmd 'colorscheme onedark'
    -- end,

    -- do not comment the next },
  },

  -- Highlight todo, notes, etc in comments
  {
    'folke/todo-comments.nvim',
    event = 'VimEnter',
    dependencies = { 'nvim-lua/plenary.nvim' },
    opts = { signs = false },
  },
  {
    'MeanderingProgrammer/render-markdown.nvim',
    dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-mini/mini.nvim' }, -- icons from mini.icons
    ---@module 'render-markdown'
    ---@type render.md.UserConfig
    opts = {},
  },
  {
    'stevearc/oil.nvim',
    ---@module 'oil'
    ---@type oil.SetupOpts
    opts = {},
    dependencies = { 'nvim-mini/mini.nvim' }, -- icons from mini.icons
    -- Lazy loading is not recommended because it is very tricky to make it work correctly in all situations.
    lazy = false,
  },

  { -- Collection of various small independent plugins/modules
    'nvim-mini/mini.nvim',
    config = function()
      -- File and filetype icons (needs a Nerd Font). Also pretends to be nvim-web-devicons,
      -- so plugins that only know that one (Telescope) use these icons too.
      if vim.g.have_nerd_font then
        require('mini.icons').setup()
        MiniIcons.mock_nvim_web_devicons()
      end

      -- Better Around/Inside textobjects
      --
      -- Examples:
      --  - va)  - [V]isually select [A]round [)]paren
      --  - yinq - [Y]ank [I]nside [N]ext [Q]uote
      --  - ci'  - [C]hange [I]nside [']quote
      require('mini.ai').setup { n_lines = 500 }

      -- Add/delete/replace surroundings (brackets, quotes, etc.)
      --
      -- - saiw) - [S]urround [A]dd [I]nner [W]ord [)]Paren
      -- - sd'   - [S]urround [D]elete [']quotes
      -- - sr)'  - [S]urround [R]eplace [)] [']
      require('mini.surround').setup()

      -- Simple and easy statusline.
      --  You could remove this setup call if you don't like it,
      --  and try some other statusline plugin
      local statusline = require 'mini.statusline'
      -- set use_icons to true if you have a Nerd Font
      statusline.setup { use_icons = vim.g.have_nerd_font }

      -- You can configure sections in the statusline by overriding their
      -- default behavior. For example, here we set the section for
      -- cursor location to LINE:COLUMN
      ---@diagnostic disable-next-line: duplicate-set-field
      statusline.section_location = function()
        return '%2l:%-2v'
      end

      -- ... and there is more!
      --  Check out: https://github.com/nvim-mini/mini.nvim
    end,
  },
  { -- Highlight, edit, and navigate code
    -- The `main` branch (the old `master` branch is frozen and does not support Neovim 0.12).
    -- It only installs parsers and queries; highlighting and indentation are switched on
    -- below with a FileType autocmd. Needs the `tree-sitter` CLI and a C compiler (from Nix).
    -- See `:help nvim-treesitter`
    'nvim-treesitter/nvim-treesitter',
    branch = 'main',
    lazy = false, -- the plugin does not support lazy-loading
    build = ':TSUpdate',
    config = function()
      local ts = require 'nvim-treesitter'

      -- Always installed; parsers for other languages are installed the first time
      -- a file of that type is opened (see below).
      ts.install {
        'bash',
        'c',
        'diff',
        'html',
        'lua',
        'luadoc',
        'markdown',
        'markdown_inline',
        'python',
        'query',
        'vim',
        'vimdoc',
      }

      -- Filetypes that keep Vim's regex syntax highlighting.
      --  tex: VimTeX's syntax is needed for its math-zone detection and concealing.
      local skip_filetypes = { tex = true }

      local function enable(buf, lang)
        -- Without highlight queries treesitter would replace the regex syntax with nothing
        if not vim.api.nvim_buf_is_valid(buf) or not vim.treesitter.query.get(lang, 'highlights') then
          return
        end
        if not pcall(vim.treesitter.start, buf, lang) then
          return
        end
        if vim.treesitter.query.get(lang, 'indents') then
          vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
      end

      local available = nil -- languages nvim-treesitter can install (looked up once)
      vim.api.nvim_create_autocmd('FileType', {
        group = vim.api.nvim_create_augroup('custom-treesitter', { clear = true }),
        callback = function(args)
          local buf, ft = args.buf, args.match
          local lang = vim.treesitter.language.get_lang(ft)
          if skip_filetypes[ft] or not lang then
            return
          end
          if vim.treesitter.language.add(lang) then
            enable(buf, lang)
            return
          end
          -- Not installed yet: install it (in the background) if nvim-treesitter knows the language
          available = available or ts.get_available()
          if vim.tbl_contains(available, lang) and vim.fn.executable 'tree-sitter' == 1 then
            ts.install(lang):await(function()
              vim.schedule(function()
                enable(buf, lang)
              end)
            end)
          end
        end,
      })
    end,
    -- There are additional treesitter plugins that you can use with Neovim.
    -- You should go explore a few and see what interests you:
    --
    --    - Show your current context: https://github.com/nvim-treesitter/nvim-treesitter-context
    --    - Treesitter + textobjects: https://github.com/nvim-treesitter/nvim-treesitter-textobjects (also has a `main` branch)
  },

  -- The following comments only work if you have downloaded the kickstart repo, not just copy pasted the
  -- init.lua. If you want these files, they are in the repository, so you can just download them and
  -- place them in the correct locations.

  -- NOTE: Next step on your Neovim journey: Add/Configure additional plugins for Kickstart
  --
  --  Here are some example plugins that I've included in the Kickstart repository.
  --  Uncomment any of the lines below to enable them (you will need to restart nvim).
  --
  -- require 'kickstart.plugins.debug',
  -- require 'kickstart.plugins.indent_line',
  -- require 'kickstart.plugins.lint',
  require 'kickstart.plugins.autopairs',
  -- require 'kickstart.plugins.neo-tree',
  -- require 'kickstart.plugins.gitsigns', -- adds gitsigns recommend keymaps

  -- NOTE: The import below can automatically add your own plugins, configuration, etc from `lua/custom/plugins/*.lua`
  --    This is the easiest way to modularize your config.
  --
  --  Uncomment the following line and add your plugins to `lua/custom/plugins/*.lua` to get going.
  -- { import = 'custom.plugins' },
  --
  -- For additional information with loading, sourcing and examples see `:help lazy.nvim-🔌-plugin-spec`
  -- Or use telescope!
  -- In normal mode type `<space>sh` then write `lazy.nvim-plugin`
  -- you can continue same window with `<space>sr` which resumes last telescope search
}, {
  ui = {
    -- If you are using a Nerd Font: set icons to an empty table which will use the
    -- default lazy.nvim defined Nerd Font icons, otherwise define a unicode icons table
    icons = vim.g.have_nerd_font and {} or {
      cmd = '⌘',
      config = '🛠',
      event = '📅',
      ft = '📂',
      init = '⚙',
      keys = '🗝',
      plugin = '🔌',
      runtime = '💻',
      require = '🌙',
      source = '📄',
      start = '🚀',
      task = '📌',
      lazy = '💤 ',
    },
  },
})

-- #################################
-- ########## Terminal #############
-- #################################

-- vim.api.nvim_create_autocmd('TermOpen', {
--   group = vim.api.nvim_create_augroup('custom-term-open', { clear = true }),
--   callback = function()
--     vim.opt.number = false
--     vim.opt.relativenumber = false
--   end,
-- })
--
-- local job_id = 0
-- vim.keymap.set('n', '<space>to', function()
--   vim.cmd.vnew()
--   vim.cmd.term()
--   -- vim.cmd.wincmd 'J'
--   -- vim.api.nvim_win_set_height(20, 0)
--   job_id = vim.bo.channel
--   vim.fn.chansend(job_id, { 'fish\r\n' })
--   vim.fn.chansend(job_id, { 'clear\r\n' })
-- end)

-- #################################
-- ######## FloatTerminal ##########
-- #################################

local state = {
  floating = {
    buf = -1,
    win = -1,
    job = nil, -- channel id of the shell running in the terminal buffer
    insert_mode = true, -- Track if terminal was in insert mode
  },
}

-- True while the shell in the floating terminal is still running
-- (it is gone after `exit`, or when the buffer was deleted).
local function terminal_alive()
  local f = state.floating
  return f.job ~= nil and vim.api.nvim_buf_is_valid(f.buf) and vim.fn.jobwait({ f.job }, 0)[1] == -1
end

local function open_floating_window(buf)
  local width = math.floor(vim.o.columns * 0.9)
  local height = math.floor(vim.o.lines * 0.8)
  return vim.api.nvim_open_win(buf, true, {
    relative = 'editor',
    width = width,
    height = height,
    col = math.floor((vim.o.columns - width) / 2),
    row = 0,
    style = 'minimal',
    border = 'rounded',
  })
end

-- Show the floating terminal, starting a new shell if there is none (or it has exited).
local function open_terminal()
  local f = state.floating
  if not terminal_alive() then
    -- Throw away the buffer of an exited shell ("[Process exited]")
    if vim.api.nvim_buf_is_valid(f.buf) then
      vim.api.nvim_buf_delete(f.buf, { force = true })
    end
    f.buf = vim.api.nvim_create_buf(false, true)
    f.win = open_floating_window(f.buf)
    vim.cmd.terminal() -- turns the empty scratch buffer into the terminal
    f.job = vim.bo[f.buf].channel
  else
    f.win = open_floating_window(f.buf)
  end
  -- A terminal window opens in normal mode; enter terminal mode if that is how it was left
  if f.insert_mode then
    vim.cmd.startinsert()
  end
end

local function hide_terminal()
  local f = state.floating
  -- Remember the mode so it is restored the next time the terminal is shown
  f.insert_mode = vim.api.nvim_get_current_win() == f.win and vim.fn.mode() == 't'
  vim.api.nvim_win_hide(f.win)
end

local function toggle_terminal()
  if vim.api.nvim_win_is_valid(state.floating.win) then
    hide_terminal()
  else
    open_terminal()
  end
end

-- Send a command line to the floating terminal, show it in normal mode and follow the output.
local function run_in_terminal(cmd)
  local f = state.floating
  if not vim.api.nvim_win_is_valid(f.win) then
    f.insert_mode = false
    open_terminal()
  else
    vim.api.nvim_set_current_win(f.win)
    vim.cmd.stopinsert()
  end
  vim.fn.chansend(f.job, cmd .. '\r')
  -- In normal mode the terminal keeps scrolling with new output while the cursor is on the last line
  vim.cmd 'normal! G'
  f.insert_mode = false
end

-- Create a floating window with default dimensions
vim.api.nvim_create_user_command('Floaterminal', toggle_terminal, {})
vim.keymap.set({ 'n', 't' }, '<C-s>', toggle_terminal)

-- <leader>r: save and run the current file in the floating terminal.
-- Only mapped for filetypes listed here; the file's absolute path is quoted for the shell,
-- so spaces in names and a changed working directory don't matter.
local runners = {
  python = 'python',
}

vim.api.nvim_create_autocmd('FileType', {
  group = vim.api.nvim_create_augroup('custom-run-file', { clear = true }),
  pattern = vim.tbl_keys(runners),
  callback = function(args)
    vim.keymap.set('n', '<leader>r', function()
      vim.cmd 'write'
      local file = vim.api.nvim_buf_get_name(args.buf)
      run_in_terminal(runners[vim.bo[args.buf].filetype] .. ' ' .. vim.fn.shellescape(file))
    end, { buffer = args.buf, desc = '[R]un current file' })
  end,
})

-- #################################
-- ##########  REMAP  ##############
-- #################################

-- Move by screen line through wrapped text, but by real line when given a count (e.g. `5j`),
-- so counts and relative line numbers stay correct.
vim.keymap.set({ 'n', 'x' }, 'j', "v:count == 0 ? 'gj' : 'j'", { expr = true, desc = 'Down (wrap-aware)' })
vim.keymap.set({ 'n', 'x' }, 'k', "v:count == 0 ? 'gk' : 'k'", { expr = true, desc = 'Up (wrap-aware)' })

-- select all, Y
-- vim.keymap.set('n', '<C-a>', 'ggVG', { silent = true })

vim.keymap.set('n', '<C-d>', '<C-d>zz')
vim.keymap.set('n', '<C-u>', '<C-u>zz')

vim.keymap.set('n', 'n', 'nzzzv')
vim.keymap.set('n', 'N', 'Nzzzv')

-- L and H
vim.keymap.set({ 'n', 'x', 'o' }, 'H', '_')
vim.keymap.set({ 'n', 'x', 'o' }, 'L', '$')

-- move lines
vim.keymap.set('x', 'J', ":m '>+1<CR>gv=gv")
vim.keymap.set('x', 'K', ":m '<-2<CR>gv=gv")

-- No clipboard override
vim.keymap.set('x', '<leader>p', [["_dP]])
vim.keymap.set({ 'n', 'x' }, '<leader>d', [["_d]])

-- Undo tree (built into Neovim 0.12, replaces the mbbill/undotree plugin)
vim.cmd.packadd 'nvim.undotree'
vim.keymap.set('n', '<leader>u', '<cmd>Undotree<CR>', { desc = 'Toggle [U]ndo tree' })

-- comment
vim.keymap.set('n', '<leader>c', 'gcc', { remap = true })
vim.keymap.set('x', '<leader>c', 'gc', { remap = true })

vim.keymap.set('n', '<leader>e', '<cmd>Oil<CR>')

-- <leader>i: append `# type: ignore` (Python only)
vim.api.nvim_create_autocmd('FileType', {
  group = vim.api.nvim_create_augroup('custom-python-maps', { clear = true }),
  pattern = 'python',
  callback = function(args)
    vim.keymap.set('n', '<leader>i', 'A # type: ignore<Esc>', { buffer = args.buf, desc = 'Add # type: ignore' })
  end,
})

vim.keymap.set('n', '<C-S-a>', 'ggVG', { silent = true })
vim.keymap.set('x', '<C-S-a>', '<Esc>ggVG', { silent = true })
vim.keymap.set('i', '<C-S-a>', '<Esc>ggVG', { silent = true })

vim.keymap.set('n', '<leader>w', '<cmd>w<CR>')
vim.keymap.set('n', '<leader>q', '<cmd>wq<CR>')
vim.keymap.set('n', '<leader>t', '<cmd>q!<CR>')

-- ###################
-- ### Settings ######
-- ###################

vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

vim.o.linebreak = true -- Wrap long lines at word boundaries instead of in the middle of a word
-- (breakindent, which indents wrapped lines like their 'parent' line, is set at the top)

-- When editing a file, always jump to the last known cursor position.
--  (Not for commit messages and rebase lists, which should start at the top.)
vim.api.nvim_create_autocmd('BufReadPost', {
  group = vim.api.nvim_create_augroup('custom-restore-cursor', { clear = true }),
  callback = function(args)
    if vim.tbl_contains({ 'gitcommit', 'gitrebase' }, vim.bo[args.buf].filetype) then
      return
    end
    local mark = vim.api.nvim_buf_get_mark(args.buf, '"')
    if mark[1] > 0 and mark[1] <= vim.api.nvim_buf_line_count(args.buf) then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

vim.opt.swapfile = false
vim.opt.backup = false
-- (undofile is set at the top; undo files go to Neovim's default 'undodir', ~/.local/state/nvim/undo)

-- to not have the keystrokes in the bottom right corner
vim.opt.showcmd = false

-- fish for :terminal and :!, if installed (falls back to Neovim's default otherwise)
if vim.fn.executable 'fish' == 1 then
  vim.o.shell = vim.fn.exepath 'fish'
end

-- Per-filetype window options: no line wrap for code, no line numbers for markdown.
--  'wrap' and 'number' belong to the window, not the buffer, so they are set again
--  every time a file is shown in a window (BufWinEnter). Otherwise a markdown file
--  would leave its window without numbers for the next file opened in it, and a
--  Python file would leave it without wrapping.
--  Only real files (buftype '') are touched, so popups like LSP hover (which are
--  markdown too), Telescope, Oil and terminals keep their own settings.
local nowrap_filetypes = { python = true, lua = true, c = true }
local function set_filetype_window_options(args)
  local buf = args.buf
  if vim.bo[buf].buftype ~= '' or vim.api.nvim_get_current_buf() ~= buf then
    return
  end
  local ft = vim.bo[buf].filetype
  vim.wo.wrap = not nowrap_filetypes[ft]
  vim.wo.number = ft ~= 'markdown'
end
local window_options_group = vim.api.nvim_create_augroup('custom-filetype-window-options', { clear = true })
vim.api.nvim_create_autocmd({ 'FileType', 'BufWinEnter' }, {
  group = window_options_group,
  callback = set_filetype_window_options,
})

-- Markdown: save when leaving insert mode (only that buffer, only if it changed)
local markdown_autosave_group = vim.api.nvim_create_augroup('custom-markdown-autosave', { clear = true })
vim.api.nvim_create_autocmd('FileType', {
  group = markdown_autosave_group,
  pattern = 'markdown',
  callback = function(args)
    if vim.bo[args.buf].buftype ~= '' then
      return -- e.g. LSP hover popups
    end
    vim.api.nvim_clear_autocmds { group = markdown_autosave_group, event = 'InsertLeave', buffer = args.buf }
    vim.api.nvim_create_autocmd('InsertLeave', {
      group = markdown_autosave_group,
      buffer = args.buf,
      callback = function()
        if vim.bo[args.buf].modified and vim.api.nvim_buf_get_name(args.buf) ~= '' then
          vim.api.nvim_buf_call(args.buf, function()
            vim.cmd 'silent! update'
          end)
        end
      end,
    })
  end,
})

-- Highlight all occurrences of word under cursor
vim.keymap.set('n', '<leader>h', function()
  local word = vim.fn.expand '<cword>'
  vim.fn.setreg('/', '\\<' .. word .. '\\>')
  vim.opt.hlsearch = true
end, { desc = 'Highlight word under cursor' })

-- also indent comments
vim.opt.formatoptions:append 'j'

-- no clipboard for c and x
vim.keymap.set({ 'n', 'x' }, 'c', '"_c')
vim.keymap.set({ 'n', 'x' }, 'C', '"_C')
vim.keymap.set({ 'n', 'x' }, 'x', '"_x')

vim.keymap.set('n', '<leader>ll', '<cmd>VimtexCompile<CR>', { desc = 'LaTeX compile' })
vim.keymap.set('n', '<leader>lv', '<cmd>VimtexView<CR>', { desc = 'LaTeX view PDF' })

-- The line beneath this is called `modeline`. See `:help modeline`
-- vim: ts=2 sts=2 sw=2 et
