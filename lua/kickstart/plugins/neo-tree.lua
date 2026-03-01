-- Neo-tree is a Neovim plugin to browse the file system
-- https://github.com/nvim-neo-tree/neo-tree.nvim

return {
  'nvim-neo-tree/neo-tree.nvim',
  version = '*',
  dependencies = {
    'nvim-lua/plenary.nvim',
    'nvim-tree/nvim-web-devicons', -- not strictly required, but recommended
    'MunifTanjim/nui.nvim',
  },
  lazy = false,
  keys = {
    { '\\', ':Neotree reveal<CR>', desc = 'NeoTree reveal', silent = true },
  },
  opts = {

    event_handlers = {
      {
        event = 'file_opened',
        handler = function()
          require('neo-tree.command').execute { action = 'close' }
        end,
        id = 'optional unique id, only meaningful if you want to unsubscribe later',
      },
    },
    filesystem = {
      window = {
        mappings = {
          ['\\'] = 'close_window',
          ['n'] = 'close_node',
          ['o'] = 'open',
          ['e'] = function()
            vim.cmd 'normal! j'
          end,

          ['i'] = function()
            vim.cmd 'normal! k'
          end,
          ['h'] = 'noop',
          ['j'] = 'toggle_auto_expand_width',
          ['k'] = 'show_file_details',
          ['l'] = 'noop',

          ['l?'] = 'show_help',

          ['lc'] = 'order_by_created',
          ['ld'] = 'order_by_diagnostics',
          ['lg'] = 'order_by_git_status',
          ['lm'] = 'order_by_modified',
          ['ln'] = 'order_by_name',
          ['ls'] = 'order_by_size',
          ['lt'] = 'order_by_type',

          ['oc'] = 'noop',
          ['od'] = 'noop',
          ['og'] = 'noop',
          ['om'] = 'noop',
          ['on'] = 'noop',
          ['os'] = 'noop',
          ['ot'] = 'noop',
        },
      },
    },
  },
}
