-- Floating terminal (<C-s>, :Floaterminal) and <leader>r to run the current file in it

local state = {
  buf = -1,
  win = -1,
  job = nil, -- channel id of the shell running in the terminal buffer
  insert_mode = true, -- whether the terminal was left in terminal mode
}

-- True while the shell in the floating terminal is still running
-- (it is gone after `exit`, or when the buffer was deleted).
local function terminal_alive()
  return state.job ~= nil and vim.api.nvim_buf_is_valid(state.buf) and vim.fn.jobwait({ state.job }, 0)[1] == -1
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
  if not terminal_alive() then
    -- Throw away the buffer of an exited shell ("[Process exited]")
    if vim.api.nvim_buf_is_valid(state.buf) then
      vim.api.nvim_buf_delete(state.buf, { force = true })
    end
    state.buf = vim.api.nvim_create_buf(false, true)
    state.win = open_floating_window(state.buf)
    vim.cmd.terminal() -- turns the empty scratch buffer into the terminal
    state.job = vim.bo[state.buf].channel
  else
    state.win = open_floating_window(state.buf)
  end
  -- A terminal window opens in normal mode; enter terminal mode if that is how it was left
  if state.insert_mode then
    vim.cmd.startinsert()
  end
end

local function hide_terminal()
  -- Remember the mode so it is restored the next time the terminal is shown
  state.insert_mode = vim.api.nvim_get_current_win() == state.win and vim.fn.mode() == 't'
  vim.api.nvim_win_hide(state.win)
end

local function toggle_terminal()
  if vim.api.nvim_win_is_valid(state.win) then
    hide_terminal()
  else
    open_terminal()
  end
end

-- Send a command line to the floating terminal, show it in normal mode and follow the output.
local function run_in_terminal(cmd)
  if not vim.api.nvim_win_is_valid(state.win) then
    state.insert_mode = false
    open_terminal()
  else
    vim.api.nvim_set_current_win(state.win)
    vim.cmd.stopinsert()
  end
  vim.fn.chansend(state.job, cmd .. '\r')
  -- In normal mode the terminal keeps scrolling with new output while the cursor is on the last line
  vim.cmd 'normal! G'
  state.insert_mode = false
end

vim.api.nvim_create_user_command('Floaterminal', toggle_terminal, {})
vim.keymap.set({ 'n', 't' }, '<C-s>', toggle_terminal, { desc = 'Toggle floating terminal' })

-- <leader>r: save and run the current file in the floating terminal.
-- Only mapped for filetypes listed here; the file's absolute path is quoted for the shell,
-- so spaces in names and a changed working directory don't matter.
local runners = {
  python = 'python',
  sh = 'bash', -- Neovim gives shell scripts filetype 'sh', also with a bash shebang
  bash = 'bash',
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
