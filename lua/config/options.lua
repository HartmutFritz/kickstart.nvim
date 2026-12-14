-- Editor options. See `:help option-list`

vim.opt.number = true
vim.opt.mouse = 'a'
vim.opt.showmode = false -- the mode is already shown in the statusline
vim.opt.showcmd = false -- no pending keystrokes in the bottom right corner

-- Share the clipboard with the OS. Scheduled because it can slow down startup.
vim.schedule(function()
  vim.opt.clipboard = 'unnamedplus'
end)

-- Wrapped lines: break at word boundaries and keep the indentation of the 'parent' line
vim.opt.linebreak = true
vim.opt.breakindent = true

-- Indentation (vim-sleuth adjusts this per file)
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

-- Files: persistent undo (in ~/.local/state/nvim/undo), no swap or backup files
vim.opt.undofile = true
vim.opt.swapfile = false
vim.opt.backup = false

-- Search: case-insensitive unless the pattern contains \C or a capital letter
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.inccommand = 'split' -- preview :substitute live

vim.opt.signcolumn = 'yes'
vim.opt.updatetime = 250
vim.opt.timeoutlen = 300 -- wait for mapped key sequences
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.cursorline = false
vim.opt.scrolloff = 10

-- Whitespace characters, shown with `:set list`
vim.opt.list = false
vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }

-- fish for :terminal and :!, if installed (falls back to Neovim's default otherwise)
if vim.fn.executable 'fish' == 1 then
  vim.o.shell = vim.fn.exepath 'fish'
end
