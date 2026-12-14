-- Formatting (conform.nvim): <leader>f, and on save
return {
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
      -- No LSP formatting on save for languages without one standard style
      local no_lsp_format = { c = true, cpp = true, python = true }
      return {
        timeout_ms = 500,
        lsp_format = no_lsp_format[vim.bo[bufnr].filetype] and 'never' or 'fallback',
      }
    end,
    formatters_by_ft = {
      lua = { 'stylua' },
      -- python = { 'isort', 'black' }, -- run in sequence
      -- javascript = { 'prettierd', 'prettier', stop_after_first = true },
    },
  },
}
