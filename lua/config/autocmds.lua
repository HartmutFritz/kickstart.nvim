-- Autocommands. Each has its own augroup (cleared on re-source, so nothing is duplicated).

local function augroup(name)
  return vim.api.nvim_create_augroup('custom-' .. name, { clear = true })
end
local autocmd = vim.api.nvim_create_autocmd

-- Briefly highlight yanked text
autocmd('TextYankPost', {
  group = augroup 'highlight-yank',
  callback = function()
    vim.hl.on_yank()
  end,
})

-- When opening a file, jump to the last known cursor position.
--  (Not for commit messages and rebase lists, which should start at the top.)
autocmd('BufReadPost', {
  group = augroup 'restore-cursor',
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

-- Per-filetype window options: no line wrap for code, no line numbers for markdown.
--  'wrap' and 'number' belong to the window, not the buffer, so they are set again
--  every time a file is shown in a window (BufWinEnter). Otherwise a markdown file
--  would leave its window without numbers for the next file opened in it, and a
--  Python file would leave it without wrapping.
--  Only real files (buftype '') are touched, so popups like LSP hover (which are
--  markdown too), Telescope, Oil and terminals keep their own settings.
local nowrap_filetypes = { python = true, lua = true, c = true }
autocmd({ 'FileType', 'BufWinEnter' }, {
  group = augroup 'filetype-window-options',
  callback = function(args)
    local buf = args.buf
    if vim.bo[buf].buftype ~= '' or vim.api.nvim_get_current_buf() ~= buf then
      return
    end
    local ft = vim.bo[buf].filetype
    vim.wo.wrap = not nowrap_filetypes[ft]
    vim.wo.number = ft ~= 'markdown'
  end,
})

-- Markdown: save when leaving insert mode (only that buffer, only if it changed)
local markdown_autosave = augroup 'markdown-autosave'
autocmd('FileType', {
  group = markdown_autosave,
  pattern = 'markdown',
  callback = function(args)
    if vim.bo[args.buf].buftype ~= '' then
      return -- e.g. LSP hover popups
    end
    vim.api.nvim_clear_autocmds { group = markdown_autosave, event = 'InsertLeave', buffer = args.buf }
    autocmd('InsertLeave', {
      group = markdown_autosave,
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

-- Python: <leader>i appends `# type: ignore`
autocmd('FileType', {
  group = augroup 'python-maps',
  pattern = 'python',
  callback = function(args)
    vim.keymap.set('n', '<leader>i', 'A # type: ignore<Esc>', { buffer = args.buf, desc = 'Add # type: ignore' })
  end,
})
