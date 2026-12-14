-- Colorscheme. `:Telescope colorscheme` lists the installed ones.
-- Variants: rose-pine-main, rose-pine-moon, rose-pine-dawn.
-- Tried before: folke/tokyonight.nvim, neanias/everforest-nvim, catppuccin/nvim,
-- olimorris/onedarkpro.nvim (see the git history for their setup).
return {
  'rose-pine/neovim',
  priority = 1000, -- load before all other start plugins
  config = function()
    require('rose-pine').setup {
      enable = {
        terminal = false,
        legacy_highlights = true,
        migrations = true, -- handle deprecated options automatically
      },
      styles = {
        bold = true,
        italic = true,
        transparency = true,
      },
    }
    vim.cmd.colorscheme 'rose-pine'
  end,
}
