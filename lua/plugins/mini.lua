-- mini.nvim: icons, text objects, surround, statusline. See https://github.com/nvim-mini/mini.nvim
return {
  'nvim-mini/mini.nvim',
  config = function()
    -- File and filetype icons (needs a Nerd Font). Also pretends to be nvim-web-devicons,
    -- so plugins that only know that one (Telescope) use these icons too.
    if vim.g.have_nerd_font then
      require('mini.icons').setup()
      MiniIcons.mock_nvim_web_devicons()
    end

    -- Better around/inside text objects, e.g. va) yinq ci'
    require('mini.ai').setup { n_lines = 500 }

    -- Add/delete/replace surroundings: saiw) sd' sr)'
    require('mini.surround').setup()

    -- Statusline, with the cursor location as LINE:COLUMN
    local statusline = require 'mini.statusline'
    statusline.setup { use_icons = vim.g.have_nerd_font }
    ---@diagnostic disable-next-line: duplicate-set-field
    statusline.section_location = function()
      return '%2l:%-2v'
    end
  end,
}
