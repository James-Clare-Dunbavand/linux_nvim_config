return { -- You can easily change to a different colorscheme.
  -- Change the name of the colorscheme plugin below, and then
  -- change the command in the config to whatever the name of that colorscheme is.
  --
  -- If you want to see what colorschemes are already installed, you can use `:Telescope colorscheme`.
  -- 'folke/tokyonight.nvim',
  'rose-pine/neovim',
  priority = 1000, -- Make sure to load this before all the other start plugins.
  config = function()
    ---@diagnostic disable-next-line: missing-fields
    -- require('tokyonight').setup {
    require('rose-pine').setup {
      styles = {
        comments = { italic = false }, -- Disable italics in comments
      },
      variant = { 'moon' },
      palette = {
        moon = {
          foam = '#74C7D6',
          rose = '#ea9a97',
        },
      },
    }

    -- Load the colorscheme here.
    -- Like many other themes, this one has different styles, and you could load
    -- any other, such as 'tokyonight-storm', 'tokyonight-moon', or 'tokyonight-day'.
    -- vim.cmd.colorscheme 'tokyonight-night'
    vim.cmd.colorscheme 'rose-pine-moon'

    vim.api.nvim_set_hl(0, 'Normal', { bg = 'none' })

    vim.api.nvim_set_hl(0, 'NormalFloat', { bg = 'none' })
    vim.api.nvim_set_hl(0, 'FloatBorder', { bg = 'none', fg = '#ea9a97' })

    vim.api.nvim_set_hl(0, 'NormalNC', { bg = 'none' })
    vim.api.nvim_set_hl(0, 'NeoTreeNormal', { bg = 'none' })
    vim.api.nvim_set_hl(0, 'NeoTreeNormalNC', { bg = 'none' })
    vim.api.nvim_set_hl(0, 'WinSeparator', { fg = '#ea9a97', bg = 'NONE' })

    vim.api.nvim_set_hl(0, 'IblScope', { fg = '#907aa9' })
    -- Make folded lines transparent
    vim.api.nvim_set_hl(0, 'Folded', { bg = 'none' })

    -- Optional: also remove background from fold column
    vim.api.nvim_set_hl(0, 'FoldColumn', { bg = 'none' })
    -- vim.api.nvim_set_hl(0, 'IblScope', { fg = '#AD93CC' })
    -- Remove background from CursorLine everywhere
    -- vim.api.nvim_set_hl(0, 'CursorLine', { bg = 'none', underline = true, bold = true, italic = true }) -- terminal
  end,
}
