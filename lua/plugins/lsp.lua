-- Language servers. The servers come from the NixOS config (environment.systemPackages),
-- not from Mason: Nix pins them via the flake lock and composes pylsp with its plugins.
-- nvim-lspconfig only provides the default server configs (its `lsp/*.lua` files).

-- Server settings, merged on top of nvim-lspconfig's defaults (see `:help vim.lsp.config()`),
-- so only list what differs. Install the binary through NixOS first.
-- All pre-configured servers: `:help lspconfig-all`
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
            format = { 'I' }, -- formatting only sorts imports; {} for no formatting
            lineLength = 88,
          },
        },
      },
    },
  },

  lua_ls = {
    settings = {
      Lua = {
        completion = { callSnippet = 'Replace' },
        -- diagnostics = { disable = { 'missing-fields' } }, -- silence noisy warnings
      },
    },
  },
}

-- Buffer-local keymaps and features when a server attaches.
--  Neovim's built-in LSP maps also apply: grn (rename), gra (code action), grx (codelens),
--  K (hover), <C-s> in insert mode (signature help). Don't map plain `gr`: it is the
--  prefix of those, so it would wait for 'timeoutlen' every time.
local function on_attach(event)
  local buf = event.buf
  local function map(keys, func, desc, mode)
    vim.keymap.set(mode or 'n', keys, func, { buffer = buf, desc = 'LSP: ' .. desc })
  end
  local telescope = require 'telescope.builtin'

  map('gd', telescope.lsp_definitions, '[G]oto [D]efinition') -- jump back with <C-t>
  map('gD', vim.lsp.buf.declaration, '[G]oto [D]eclaration') -- e.g. the header in C
  map('grr', telescope.lsp_references, '[G]oto [R]eferences')
  map('gI', telescope.lsp_implementations, '[G]oto [I]mplementation')
  map('gri', telescope.lsp_implementations, '[G]oto [I]mplementation')
  map('<leader>D', telescope.lsp_type_definitions, 'Type [D]efinition')
  map('grt', telescope.lsp_type_definitions, '[G]oto [T]ype Definition')
  map('gO', telescope.lsp_document_symbols, 'Open Document Symbols')
  map('gW', telescope.lsp_dynamic_workspace_symbols, 'Open [W]orkspace Symbols')
  map('<leader>n', vim.lsp.buf.rename, 'Re[n]ame')

  local client = vim.lsp.get_client_by_id(event.data.client_id)
  if not client then
    return
  end

  -- Highlight other uses of the word under the cursor while it rests there
  if client:supports_method(vim.lsp.protocol.Methods.textDocument_documentHighlight, buf) then
    local group = vim.api.nvim_create_augroup('custom-lsp-highlight', { clear = false })
    vim.api.nvim_create_autocmd({ 'CursorHold', 'CursorHoldI' }, {
      buffer = buf,
      group = group,
      callback = vim.lsp.buf.document_highlight,
    })
    vim.api.nvim_create_autocmd({ 'CursorMoved', 'CursorMovedI' }, {
      buffer = buf,
      group = group,
      callback = vim.lsp.buf.clear_references,
    })
    vim.api.nvim_create_autocmd('LspDetach', {
      group = vim.api.nvim_create_augroup('custom-lsp-detach', { clear = true }),
      callback = function(event2)
        vim.lsp.buf.clear_references()
        vim.api.nvim_clear_autocmds { group = 'custom-lsp-highlight', buffer = event2.buf }
      end,
    })
  end

  if client:supports_method(vim.lsp.protocol.Methods.textDocument_inlayHint, buf) then
    map('<leader>xh', function()
      vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled { bufnr = buf })
    end, 'Toggle Inlay [H]ints')
  end
end

return {
  { -- Lua LSP support for the Neovim API, runtime and plugins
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
    'neovim/nvim-lspconfig',
    dependencies = {
      { 'j-hui/fidget.nvim', opts = {} }, -- LSP progress messages
      'hrsh7th/cmp-nvim-lsp', -- completion capabilities from nvim-cmp
    },
    config = function()
      vim.api.nvim_create_autocmd('LspAttach', {
        group = vim.api.nvim_create_augroup('custom-lsp-attach', { clear = true }),
        callback = on_attach,
      })

      -- See `:help vim.diagnostic.Opts`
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
        virtual_text = { source = 'if_many', spacing = 2 },
      }

      -- Tell every server what nvim-cmp supports, apply the overrides above, start them
      local capabilities = vim.tbl_deep_extend('force', vim.lsp.protocol.make_client_capabilities(), require('cmp_nvim_lsp').default_capabilities())
      vim.lsp.config('*', { capabilities = capabilities })
      for name, config in pairs(servers) do
        vim.lsp.config(name, config)
      end
      vim.lsp.enable(vim.tbl_keys(servers))
    end,
  },
}
