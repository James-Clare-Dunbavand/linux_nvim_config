return {
  'ThePrimeagen/harpoon',
  branch = 'harpoon2',
  dependencies = { 'nvim-lua/plenary.nvim' },
  keys = {
    { '<leader>a' },
    { '<A-u>' },
    { '<A-n>' },
    { '<A-e>' },
    { '<A-i>' },
    { '<A-o>' },
    { '<A-S-P>' },
    { '<A-S-N>' },
  },
  config = function()
    require('plugins.config.harpoon').setup()
  end,
}
