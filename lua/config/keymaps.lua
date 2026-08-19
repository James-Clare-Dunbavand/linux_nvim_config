-- [[ Basic Keymaps ]]
--  See `:help vim.keymap.set()`

-- Clear highlights on search when pressing <Esc> in normal mode
--  See `:help hlsearch`
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')

-- Write current file
vim.keymap.set('n', '<leader>w', '<cmd>write<CR>')
-- Write and quit
vim.keymap.set('n', '<leader>wq', '<cmd>wq<CR>')
vim.keymap.set('n', '<leader>nv', '<cmd>:e ~/.config/nvim/init.lua<CR>')
vim.keymap.set('n', '<leader>nk', '<cmd>:e ~/.config/nvim/lua/config/keymaps.lua<CR>')
vim.keymap.set('n', '<leader>ns', '<cmd>:e ~/.config/nvim/snippets/<CR>')
vim.keymap.set('n', '<A-h>', '<C-6>')

-- Diagnostic keymaps
vim.keymap.set('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Open diagnostic [Q]uickfix list' })

-- Exit terminal mode in the builtin terminal with a shortcut that is a bit easier
-- for people to discover. Otherwise, you normally need to press <C-\><C-n>, which
-- is not what someone will guess without a bit more experience.
--
-- NOTE: This won't work in all terminal emulators/tmux/etc. Try your own mapping
-- or just use <C-\><C-n> to exit terminal mode
vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

-- TIP: Disable arrow keys in normal mode
-- vim.keymap.set('n', '<left>', '<cmd>echo "Use h to move!!"<CR>')
-- vim.keymap.set('n', '<right>', '<cmd>echo "Use l to move!!"<CR>')
-- vim.keymap.set('n', '<up>', '<cmd>echo "Use k to move!!"<CR>')
-- vim.keymap.set('n', '<down>', '<cmd>echo "Use j to move!!"<CR>')
vim.keymap.set('n', '<leader>ne', vim.cmd.Ex)

vim.keymap.set('i', 'sne', '<Esc><cmd>nohlsearch<CR>')

vim.keymap.set({ 'i', 'c' }, '<C-h>', '<C-w>', { silent = true })
vim.keymap.set({ 'i', 'c' }, '<C-BS>', '<C-w>', { silent = true })
vim.keymap.set({ 'i', 'c' }, '<C-Del>', '<C-o>dw', { silent = true })
vim.keymap.set({ 'i', 'c' }, '<Del>t', '<Esc>', { silent = true })
vim.keymap.set({ 'i', 'c' }, '<Del>n', '<Esc>', { silent = true })
vim.keymap.set({ 'i', 'c' }, '<leader><CR>', '<Esc>', { silent = true })

vim.keymap.set({ 'n', 'v', 'o' }, 't', '/', { noremap = false, silent = false }) -- right
vim.keymap.set('s', 't', 't', { noremap = false, silent = false }) -- right
vim.keymap.set({ 'n', 'v', 'o' }, '/', 't', { noremap = false, silent = false }) -- right
vim.keymap.set('s', '/', '/', { noremap = false, silent = false }) -- right

-- neio movement layout + i/k/u custom logic
-- (recursive = true, i.e. noremap = false)
-- ------------------------------------------------------------

-- Normal / Visual / Operator-pending mode movement
vim.keymap.set({ 'n', 'v', 'o' }, 'n', 'h', { noremap = false, silent = true }) -- left
vim.keymap.set('s', 'n', 'n', { noremap = false, silent = false }) -- right
vim.keymap.set({ 'n', 'v', 'o' }, 'e', 'j', { noremap = false, silent = true }) -- down
vim.keymap.set('s', 'e', 'e', { noremap = false, silent = false }) -- right
vim.keymap.set({ 'n', 'v', 'o' }, 'i', 'k', { noremap = false, silent = true }) -- up
vim.keymap.set('s', 'i', 'i', { noremap = false, silent = false }) -- right
vim.keymap.set({ 'n', 'v', 'o' }, 'o', 'l', { noremap = false, silent = true }) -- right
vim.keymap.set('s', 'o', 'o', { noremap = false, silent = false }) -- right

-- Opposite direction (so both hjkl and neio work)
vim.keymap.set({ 'n', 'v', 'o' }, 'h', 'n', { noremap = false, silent = true })
vim.keymap.set('s', 'h', 'h', { noremap = false, silent = false }) -- right
vim.keymap.set({ 'n', 'v', 'o' }, 'j', 'e', { noremap = false, silent = true })
vim.keymap.set('s', 'j', 'j', { noremap = false, silent = false }) -- right
vim.keymap.set({ 'n', 'v', 'o' }, 'k', 'u', { noremap = false, silent = true }) -- undo
vim.keymap.set('s', 'k', 'k', { noremap = false, silent = false }) -- right
vim.keymap.set({ 'n', 'v', 'o' }, 'u', 'i', { noremap = false, silent = true }) -- insert mode
vim.keymap.set('s', 'u', 'u', { noremap = false, silent = false }) -- right
vim.keymap.set({ 'n', 'v', 'o' }, 'l', 'o', { noremap = false, silent = true })
vim.keymap.set('s', 'l', 'l', { noremap = false, silent = false }) -- right
vim.keymap.set({ 'n', 'v', 'o' }, 'o', 'l', { noremap = false, silent = true })
vim.keymap.set('s', 'o', 'o', { noremap = false, silent = false }) -- right
------------------------------------------------------------
-- Uppercase equivalents
------------------------------------------------------------
vim.keymap.set({ 'n', 'v', 'o' }, 'N', 'H', { noremap = false, silent = true })
vim.keymap.set('s', 'N', 'N', { noremap = false, silent = false }) -- right
vim.keymap.set({ 'n', 'v', 'o' }, 'E', 'J', { noremap = false, silent = true })
vim.keymap.set('s', 'E', 'E', { noremap = false, silent = false }) -- right
vim.keymap.set({ 'n', 'v', 'o' }, 'I', 'K', { noremap = false, silent = true })
vim.keymap.set('s', 'I', 'I', { noremap = false, silent = false }) -- right
vim.keymap.set({ 'n', 'v', 'o' }, 'O', 'L', { noremap = false, silent = true })
vim.keymap.set('s', 'O', 'O', { noremap = false, silent = false }) -- right

vim.keymap.set({ 'n', 'v', 'o' }, 'H', 'N', { noremap = false, silent = true })
vim.keymap.set('s', 'H', 'H', { noremap = false, silent = false }) -- right
vim.keymap.set({ 'n', 'v', 'o' }, 'J', 'E', { noremap = false, silent = true })
vim.keymap.set('s', 'J', 'J', { noremap = false, silent = false }) -- right
vim.keymap.set({ 'n', 'v', 'o' }, 'K', 'U', { noremap = false, silent = true })
vim.keymap.set('s', 'K', 'K', { noremap = false, silent = false }) -- right
vim.keymap.set({ 'n', 'v', 'o' }, 'U', 'I', { noremap = false, silent = true })
vim.keymap.set('s', 'U', 'U', { noremap = false, silent = false }) -- right
vim.keymap.set({ 'n', 'v', 'o' }, 'L', 'O', { noremap = false, silent = true })
vim.keymap.set('s', 'L', 'L', { noremap = false, silent = false }) -- right
vim.keymap.set({ 'n', 'v', 'o' }, 'O', 'L', { noremap = false, silent = true })
vim.keymap.set('s', 'O', 'O', { noremap = false, silent = false }) -- right

------------------------------------------------------------
-- Window navigation (<C-w> prefix)
------------------------------------------------------------
vim.keymap.set('n', '<leader>rn', '<C-w>h', { noremap = false, silent = true })
vim.keymap.set('n', '<leader>re', '<C-w>j', { noremap = false, silent = true })
vim.keymap.set('n', '<leader>ri', '<C-w>k', { noremap = false, silent = true })
vim.keymap.set('n', '<leader>ro', '<C-w>l', { noremap = false, silent = true })

-- vim.keymap.set('n', '<C-w>h', '<C-w>n', { noremap = false, silent = true })
-- vim.keymap.set('n', '<C-w>j', '<C-w>e', { noremap = false, silent = true })
-- vim.keymap.set('n', '<C-w>k', '<C-w>u', { noremap = false, silent = true })
-- vim.keymap.set('n', '<C-w>u', '<C-w>i', { noremap = false, silent = true })
-- vim.keymap.set('n', '<C-w>l', '<C-w>o', { noremap = false, silent = true })

------------------------------------------------------------
-- Window navigation (<C-w> prefix)
------------------------------------------------------------
vim.keymap.set('n', '<C-w>N', '<C-w>H', { noremap = false, silent = true })
vim.keymap.set('n', '<C-w>E', '<C-w>J', { noremap = false, silent = true })
vim.keymap.set('n', '<C-w>I', '<C-w>K', { noremap = false, silent = true })
vim.keymap.set('n', '<C-w>O', '<C-w>L', { noremap = false, silent = true })

vim.keymap.set('n', '<C-w>H', '<C-w>N', { noremap = false, silent = true })
vim.keymap.set('n', '<C-w>J', '<C-w>E', { noremap = false, silent = true })
vim.keymap.set('n', '<C-w>K', '<C-w>U', { noremap = false, silent = true })
vim.keymap.set('n', '<C-w>U', '<C-w>I', { noremap = false, silent = true })
vim.keymap.set('n', '<C-w>L', '<C-w>O', { noremap = false, silent = true })

------------------------------------------------------------
-- z-prefixed commands (scrolls, folds, etc.)
------------------------------------------------------------
vim.keymap.set('n', 'zn', 'zh', { noremap = false, silent = true })
vim.keymap.set('n', 'ze', 'zj', { noremap = false, silent = true })
vim.keymap.set('n', 'zi', 'zk', { noremap = false, silent = true })
vim.keymap.set('n', 'zo', 'zl', { noremap = false, silent = true })

vim.keymap.set('n', 'zh', 'zn', { noremap = false, silent = true })
vim.keymap.set('n', 'zj', 'ze', { noremap = false, silent = true })
vim.keymap.set('n', 'zk', 'zu', { noremap = false, silent = true })
vim.keymap.set('n', 'zu', 'zi', { noremap = false, silent = true })
vim.keymap.set('n', 'zl', 'zo', { noremap = false, silent = true })

------------------------------------------------------------
-- g-prefixed motions
------------------------------------------------------------
vim.keymap.set('n', 'gn', 'gh', { noremap = false, silent = true })
vim.keymap.set('n', 'ge', 'gj', { noremap = false, silent = true })
vim.keymap.set('n', 'gi', 'gk', { noremap = false, silent = true })
vim.keymap.set('n', 'go', 'gl', { noremap = false, silent = true })

vim.keymap.set('n', 'gh', 'gn', { noremap = false, silent = true })
vim.keymap.set('n', 'gj', 'ge', { noremap = false, silent = true })
vim.keymap.set('n', 'gk', 'gu', { noremap = false, silent = true })
vim.keymap.set('n', 'gu', 'gi', { noremap = false, silent = true })
vim.keymap.set('n', 'gl', 'go', { noremap = false, silent = true })

vim.keymap.set('n', 'h', 'nzzzv')
vim.keymap.set('n', 'H', 'Nzzzv')
vim.keymap.set({ 'n', 'v' }, 'dc', 'dd')
vim.keymap.set('n', 'N', '/')

-- Rebind move half page up and down
vim.keymap.set({ 'n', 'v' }, '<C-e>', '<C-d>zzzv')
vim.keymap.set({ 'n', 'v' }, '<C-u>', '<C-e>')
vim.keymap.set({ 'n', 'v' }, '<C-i>', '<C-u>zzzv')

-- Create an autocmd group for netrw-specific keybindings
vim.api.nvim_create_augroup('NetrwKeybindings', { clear = true })

-- Remap n to move down and p to move up in netrw
vim.api.nvim_create_autocmd('FileType', {
  pattern = 'netrw',
  group = 'NetrwKeybindings',
  callback = function()
    -- Set buffer-local keybindings
    --   vim.api.nvim_buf_set_keymap(0, "n", "n", "h", { noremap = true, silent = true })
    vim.api.nvim_buf_set_keymap(0, 'n', 'e', 'j', { noremap = true, silent = true })
    vim.api.nvim_buf_set_keymap(0, 'n', 'i', 'k', { noremap = true, silent = true })
    --    vim.api.nvim_buf_set_keymap(0, "n", "o", "l", { noremap = true, silent = true })

    -- Set buffer-local keybindings for left and right (file navigation)
    -- <C-h> to go up a directory (like h)
    vim.api.nvim_buf_set_keymap(0, 'n', 'n', '-', { noremap = false, silent = true })

    -- <C-l> to open a file or directory (like l)
    vim.api.nvim_buf_set_keymap(0, 'n', 'o', '<CR>', { noremap = false, silent = true })
  end,
})

--Create new file if it doesn't exist
-- vim.keymap.set('n', '<leader>gf', ':e <cfile><CR>', { noremap = true, silent = false })

vim.keymap.set('n', '<leader>gf', ':e %:p:h/<cfile><CR>', { noremap = true })

-- Keybinds to make split navigation easier.
--  Use CTRL+<hjkl> to switch between windows
--
--  See `:help wincmd` for a list of all window commands
vim.keymap.set('n', '<leader><C-n>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
vim.keymap.set('n', '<leader><C-o>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
vim.keymap.set('n', '<leader><C-e>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
vim.keymap.set('n', '<leader><C-i>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })

-- NOTE: Some terminals have colliding keymaps or are not able to send distinct keycodes
-- vim.keymap.set("n", "<C-S-n>", "<C-w>H", { desc = "Move window to the left" })
-- vim.keymap.set("n", "<C-S-o>", "<C-w>L", { desc = "Move window to the right" })
-- vim.keymap.set("n", "<C-S-e>", "<C-w>J", { desc = "Move window to the lower" })
-- vim.keymap.set("n", "<C-S-i>", "<C-w>K", { desc = "Move window to the upper" })
--
--
--
--
--
-- Creates the file if missing, then opens it
vim.keymap.set('n', '<leader>gf', function()
  local current_file_dir = vim.fn.expand '%:p:h'
  local word = vim.fn.expand '<cfile>'
  local new_file_path = current_file_dir .. '/' .. word

  if vim.fn.filereadable(new_file_path) == 0 then
    local dir = vim.fn.fnamemodify(new_file_path, ':h')
    vim.fn.mkdir(dir, 'p')
    io.open(new_file_path, 'w'):close()
    vim.notify('Created: ' .. new_file_path, vim.log.levels.INFO)
  end

  vim.cmd('edit ' .. vim.fn.fnameescape(new_file_path))
end, { desc = 'Create and open file under cursor' })
