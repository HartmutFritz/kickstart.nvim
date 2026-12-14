-- Global keymaps. Plugin keymaps are in their spec in lua/plugins/,
-- LSP keymaps in lua/plugins/lsp.lua, <leader>r and <C-s> in lua/config/terminal.lua.
--
-- Leader prefixes in use: <leader>s (search), <leader>x (diagnostics/extras),
-- <leader>l (LaTeX), <leader>g (git, only with plugins/extras/gitsigns).
-- <leader>w, <leader>q, <leader>t, <leader>d and <leader>c are single-key maps:
-- don't add longer maps that start with them, or they will wait for 'timeoutlen'.

local map = vim.keymap.set

-- Save / quit
map('n', '<leader>w', '<cmd>w<CR>', { desc = 'Save' })
map('n', '<leader>q', '<cmd>wq<CR>', { desc = 'Save and quit' })
map('n', '<leader>t', '<cmd>q!<CR>', { desc = 'Quit without saving' })

-- Clear search highlights
map('n', '<Esc>', '<cmd>nohlsearch<CR>')

-- Highlight all occurrences of the word under the cursor
map('n', '<leader>h', function()
  vim.fn.setreg('/', '\\<' .. vim.fn.expand '<cword>' .. '\\>')
  vim.opt.hlsearch = true
end, { desc = 'Highlight word under cursor' })

map('n', '<leader>xl', vim.diagnostic.setloclist, { desc = 'Open diagnostic [L]ocation list' })

-- Exit terminal mode (the default is <C-\><C-n>)
map('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

-- Movement
-- Move by screen line through wrapped text, but by real line when given a count (e.g. `5j`),
-- so counts and relative line numbers stay correct.
map({ 'n', 'x' }, 'j', "v:count == 0 ? 'gj' : 'j'", { expr = true, desc = 'Down (wrap-aware)' })
map({ 'n', 'x' }, 'k', "v:count == 0 ? 'gk' : 'k'", { expr = true, desc = 'Up (wrap-aware)' })
map({ 'n', 'x', 'o' }, 'H', '_', { desc = 'Start of line' })
map({ 'n', 'x', 'o' }, 'L', '$', { desc = 'End of line' })
-- Keep the cursor centred
map('n', '<C-d>', '<C-d>zz')
map('n', '<C-u>', '<C-u>zz')
map('n', 'n', 'nzzzv')
map('n', 'N', 'Nzzzv')

-- Editing
-- NOTE: visual-mode maps use 'x', not 'v': 'v' also covers select mode, where
-- these letters must stay typeable (snippet placeholders).
map('x', 'J', ":m '>+1<CR>gv=gv", { desc = 'Move selection down' })
map('x', 'K', ":m '<-2<CR>gv=gv", { desc = 'Move selection up' })
map('n', '<leader>c', 'gcc', { remap = true, desc = 'Toggle comment' })
map('x', '<leader>c', 'gc', { remap = true, desc = 'Toggle comment' })
map('n', '<C-S-a>', 'ggVG', { silent = true, desc = 'Select all' })
map('x', '<C-S-a>', '<Esc>ggVG', { silent = true, desc = 'Select all' })
map('i', '<C-S-a>', '<Esc>ggVG', { silent = true, desc = 'Select all' })

-- Registers: keep the clipboard for real yanks
map('x', '<leader>p', [["_dP]], { desc = 'Paste without overwriting the register' })
map({ 'n', 'x' }, '<leader>d', [["_d]], { desc = 'Delete without overwriting the register' })
map({ 'n', 'x' }, 'c', '"_c')
map({ 'n', 'x' }, 'C', '"_C')
map({ 'n', 'x' }, 'x', '"_x')

-- Tools
map('n', '<leader>e', '<cmd>Oil<CR>', { desc = 'File [E]xplorer (Oil)' })
-- Undo tree (built into Neovim 0.12)
vim.cmd.packadd 'nvim.undotree'
map('n', '<leader>u', '<cmd>Undotree<CR>', { desc = 'Toggle [U]ndo tree' })
