-- LaTeX and Markdown
return {
  {
    'lervag/vimtex',
    lazy = false, -- VimTeX does its own lazy-loading
    init = function()
      vim.g.vimtex_view_method = 'zathura_simple'
      vim.g.vimtex_compiler_method = 'latexmk'
    end,
    keys = {
      { '<leader>ll', '<cmd>VimtexCompile<CR>', desc = 'LaTeX compile' },
      { '<leader>lv', '<cmd>VimtexView<CR>', desc = 'LaTeX view PDF' },
    },
  },

  { -- Render headings, lists, code blocks etc. inside markdown buffers
    'MeanderingProgrammer/render-markdown.nvim',
    dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-mini/mini.nvim' }, -- icons from mini.icons
    ---@module 'render-markdown'
    ---@type render.md.UserConfig
    opts = {},
  },
}
