-- Treesitter parsers. The `main` branch (the old `master` branch is frozen and does not
-- support Neovim 0.12) only installs parsers and queries; highlighting and indentation are
-- switched on below with a FileType autocmd. Needs the `tree-sitter` CLI and a C compiler
-- (from Nix). See `:help nvim-treesitter`
--
-- More treesitter plugins: nvim-treesitter-context, nvim-treesitter-textobjects (`main` branch)
return {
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
}
