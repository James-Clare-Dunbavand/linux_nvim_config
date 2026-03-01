require('toggleterm').setup {
  size = function(term)
    if term.direction == 'horizontal' then
      return math.floor(vim.o.lines * 0.2)
    elseif term.direction == 'float' then
      return math.floor(vim.o.lines * 0.8)
    end
  end,
  direction = 'float',
  float_opts = {
    border = 'rounded',
    width = function()
      return vim.o.columns -- FULL WIDTH (important!)
    end,
    height = function()
      return math.floor(vim.o.lines * 0.8)
    end,
    col = 0,
    row = function()
      return math.floor((vim.o.lines - math.floor(vim.o.lines * 0.8)) / 2)
    end,
  },
}

local Terminal = require('toggleterm.terminal').Terminal

local floaterm = Terminal:new {
  direction = 'float',
  hidden = true,
}

local function toggle_floaterm()
  if not floaterm:is_open() then
    floaterm:open()
    return
  end

  -- Toggle direction
  if floaterm.direction == 'float' then
    floaterm:close()
    floaterm.direction = 'horizontal'
    floaterm:open()
  else
    floaterm:close()
    floaterm.direction = 'float'
    floaterm:open()
  end
end

vim.keymap.set({ 'n', 't' }, '<leader>tt', toggle_floaterm, { desc = 'Toggle Floaterm' })
