-- return {
--   -- [[ Basic Autocommands ]]
--   --  See `:help lua-guide-autocommands`
--
--   -- Highlight when yanking (copying) text
--   --  Try it with `yap` in normal mode
--   --  See `:help vim.hl.on_yank()`
vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking (copying) text',
  group = vim.api.nvim_create_augroup('kickstart-highlight-yank', { clear = true }),
  callback = function()
    vim.hl.on_yank()
  end,
})

local Floaterm = {
  buf = nil,
  win = nil,
  mode = 'float',
}

local function ensure_terminal()
  if Floaterm.buf and vim.api.nvim_buf_is_valid(Floaterm.buf) then
    return
  end
  Floaterm.buf = vim.api.nvim_create_buf(false, true)
  vim.api.nvim_buf_call(Floaterm.buf, function()
    vim.cmd.terminal()
  end)
  vim.bo[Floaterm.buf].bufhidden = 'hide'
  vim.bo[Floaterm.buf].filetype = 'floaterminal'
end

-- Returns the first non-terminal window and its saved view
local function save_edit_view()
  for _, win in ipairs(vim.api.nvim_list_wins()) do
    if vim.api.nvim_win_get_buf(win) ~= Floaterm.buf then
      local view = vim.api.nvim_win_call(win, vim.fn.winsaveview)
      return win, view
    end
  end
end

local function restore_edit_view(win, view)
  if win and vim.api.nvim_win_is_valid(win) and view then
    vim.api.nvim_win_call(win, function()
      vim.fn.winrestview(view)
    end)
  end
end

local function open_float()
  ensure_terminal()
  local ui = vim.api.nvim_list_uis()[1]
  local width = math.floor(ui.width * 0.6)
  local height = math.floor(ui.height * 0.6)
  local hOffset = math.floor(ui.height * 0.16)
  local row = math.floor((ui.height - height - hOffset) / 2)
  local col = math.floor((ui.width - width) / 2)
  Floaterm.win = vim.api.nvim_open_win(Floaterm.buf, true, {
    relative = 'editor',
    width = width,
    height = height,
    row = row,
    col = col,
    style = 'minimal',
    border = 'rounded',
  })
  Floaterm.mode = 'float'
  vim.cmd 'startinsert'
end

local function open_split()
  ensure_terminal()
  vim.cmd 'botright split'
  Floaterm.win = vim.api.nvim_get_current_win()
  local height = math.floor(vim.o.lines * 0.12)
  vim.api.nvim_win_set_height(Floaterm.win, height)
  vim.api.nvim_win_set_buf(Floaterm.win, Floaterm.buf)
  Floaterm.mode = 'split'
  vim.cmd 'startinsert'
  vim.cmd 'wincmd k'
end

local function toggle_position()
  if not (Floaterm.win and vim.api.nvim_win_is_valid(Floaterm.win)) then
    local edit_win, view = save_edit_view()
    open_float()
    restore_edit_view(edit_win, view)
    return
  end

  local edit_win, view = save_edit_view()
  vim.api.nvim_win_hide(Floaterm.win)

  if Floaterm.mode == 'float' then
    open_split()
  else
    open_float()
  end

  restore_edit_view(edit_win, view)
end

vim.api.nvim_create_user_command('Floaterminal', toggle_position, {})
vim.keymap.set({ 'n', 't' }, '<leader>ts', toggle_position)
vim.keymap.set({ 'n', 't' }, '<leader>tr', function()
  toggle_position()
  toggle_position()
  vim.defer_fn(function()
    local esc = vim.api.nvim_replace_termcodes('<C-\\><C-n>', true, false, true)
    vim.api.nvim_feedkeys(esc, 'n', false)
  end, 10)
end)

-- Where views are stored
vim.o.viewdir = vim.fn.stdpath 'state' .. '/view//'
vim.o.viewoptions = 'folds,cursor'

-- Auto-save and load folds
vim.api.nvim_create_autocmd('BufWinLeave', {
  pattern = '*.*',
  command = 'mkview',
})

vim.api.nvim_create_autocmd('BufWinEnter', {
  pattern = '*.*',
  command = 'silent! loadview',
})
