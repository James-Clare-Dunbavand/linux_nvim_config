-- return {
--   {
--     'seblyng/roslyn.nvim',
--     ft = 'cs',
--
--     opts = {
--       cmd = {
--         'nc',
--         '172.19.48.1',
--         '56777',
--       },
--     },
--   },
-- }
--
-- return {
--   {
--     'seblyng/roslyn.nvim',
--     ft = 'cs',
--
--     opts = {
--       broad_search = true,
--       lock_target = true,
--     },
--   },
-- }

-- return {
--   {
--     'seblyng/roslyn.nvim',
--     ft = { 'cs', 'razor' },
--     opts = {
--       filewatching = 'auto',
--       broad_search = true,
--       lock_target = false,
--     },
--   },
--
--   {
--     'neovim/nvim-lspconfig',
--     config = function()
--       vim.lsp.config('roslyn', {
--         cmd = {
--           vim.fn.expand '~/.local/bin/roslyn-tcp',
--         },
--
--         capabilities = require('blink.cmp').get_lsp_capabilities(),
--
--         settings = {
--           ['csharp|inlay_hints'] = {
--             csharp_enable_inlay_hints_for_implicit_object_creation = true,
--             csharp_enable_inlay_hints_for_implicit_variable_types = true,
--             csharp_enable_inlay_hints_for_lambda_parameter_types = true,
--           },
--
--           ['csharp|background_analysis'] = {
--             dotnet_compiler_diagnostics_scope = 'fullSolution',
--             dotnet_analyzer_diagnostics_scope = 'fullSolution',
--           },
--         },
--       })
--     end,
--   },
-- }

return {
  {
    'seblyng/roslyn.nvim',
    ft = { 'cs', 'razor' },
    opts = {
      filewatching = 'auto',
      broad_search = true,
      lock_target = false,
    },
  },

  {
    'neovim/nvim-lspconfig',
    config = function()
      vim.lsp.config('roslyn', {
        cmd = vim.lsp.rpc.connect('172.19.48.1', 56777),

        capabilities = require('blink.cmp').get_lsp_capabilities(),

        settings = {
          ['csharp|inlay_hints'] = {
            csharp_enable_inlay_hints_for_implicit_object_creation = true,
            csharp_enable_inlay_hints_for_implicit_variable_types = true,
            csharp_enable_inlay_hints_for_lambda_parameter_types = true,
          },

          ['csharp|background_analysis'] = {
            dotnet_compiler_diagnostics_scope = 'fullSolution',
            dotnet_analyzer_diagnostics_scope = 'fullSolution',
          },
        },
      })
    end,
  },
}
