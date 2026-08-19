-- debug.lua
--
-- Shows how to use the DAP plugin to debug your code.
--
-- Primarily focused on configuring the debugger for Go, but can
-- be extended to other languages as well. That's why it's called
-- kickstart.nvim and not kitchen-sink.nvim ;)

return {
  -- NOTE: Yes, you can install new plugins here!
  'mfussenegger/nvim-dap',
  -- NOTE: And you can specify dependencies as well
  dependencies = {
    -- Creates a beautiful debugger UI
    'rcarriga/nvim-dap-ui',

    -- Required dependency for nvim-dap-ui
    'nvim-neotest/nvim-nio',

    -- Installs the debug adapters for you
    'mason-org/mason.nvim',
    'jay-babu/mason-nvim-dap.nvim',

    -- Add your own debuggers here
    'leoluz/nvim-dap-go',
    'theHamsta/nvim-dap-virtual-text',
    'nvim-neotest/neotest',
    'nvim-neotest/neotest-jest', -- or vitest adapter if needed
    'nvim-lua/plenary.nvim',
    'antoinemadec/FixCursorHold.nvim',
  },
  keys = {
    -- Basic debugging keymaps, feel free to change to your liking!
    {
      '<F5>',
      function()
        require('dap').continue()
      end,
      desc = 'Debug: Start/Continue',
    },
    {
      '<F1>',
      function()
        require('dap').step_into()
      end,
      desc = 'Debug: Step Into',
    },
    {
      '<F2>',
      function()
        require('dap').step_over()
      end,
      desc = 'Debug: Step Over',
    },
    {
      '<F3>',
      function()
        require('dap').step_out()
      end,
      desc = 'Debug: Step Out',
    },
    {
      '<leader>b',
      function()
        require('dap').toggle_breakpoint()
      end,
      desc = 'Debug: Toggle Breakpoint',
    },
    {
      '<leader>B',
      function()
        require('dap').set_breakpoint(vim.fn.input 'Breakpoint condition: ')
      end,
      desc = 'Debug: Set Breakpoint',
    },
    -- Toggle to see last session result. Without this, you can't see session output in case of unhandled exception.
    {
      '<F7>',
      function()
        require('dapui').toggle()
      end,
      desc = 'Debug: See last session result.',
    },

    {
      '<leader>da',
      function()
        require('dap').run(require('dap').configurations.javascript[2])
      end,
      desc = 'Debug: Attach (Node)',
    },
    {
      '<leader>dt',
      function()
        local dap = require 'dap'
        if dap.session() then
          dap.terminate()
        else
          dap.continue()
        end
      end,
      desc = 'Debug: Toggle Debugger',
    },
    {
      '<leader>du',
      function()
        local dapui = require 'dapui'
        dapui.close()
        dapui.open { reset = true }
      end,
      desc = 'Debug: Reset UI layout',
    },
    {
      '<leader>dh',
      function()
        require('dap.ui.widgets').hover()
      end,
      desc = 'Debug: Hover Variables',
    },
    {
      '<leader>dl',
      function()
        require('dap').run_last()
      end,
      desc = 'Debug: Run Last',
    },
    {
      '<leader>drp',
      function()
        require('dap').repl.toggle()
      end,
      desc = 'Debug: Toggle REPL',
    },

    {
      '<leader>ds',
      function()
        local widgets = require 'dap.ui.widgets'
        if _G.__dap_sidebar and _G.__dap_sidebar.win and vim.api.nvim_win_is_valid(_G.__dap_sidebar.win) then
          _G.__dap_sidebar.close()
          _G.__dap_sidebar = nil
        else
          _G.__dap_sidebar = widgets.sidebar(widgets.scopes)
          _G.__dap_sidebar.open()
        end
      end,
      desc = 'Debug: Toggle Scopes Sidebar',
    },
    {
      '<leader>dv',
      function()
        require('nvim-dap-virtual-text').toggle()
      end,
      desc = 'Debug: Toggle Virtual Text',
    },

    {
      '<leader>dw',
      function()
        require('dap.ui.widgets').expression()
      end,
      desc = 'Debug: Add Watch Expression',
    },
    {
      '<leader>dW',
      function()
        local widgets = require 'dap.ui.widgets'
        widgets.sidebar(widgets.frames).open() -- optional helper
      end,
      desc = 'Debug: Open Frames',
    },
    -- ▶️ Run nearest test
    {
      '<leader>tt',
      function()
        require('neotest').run.run()
      end,
      desc = 'Test: Run nearest',
    },

    -- 🐞 Debug nearest test (DAP integration)
    {
      '<leader>td',
      function()
        require('neotest').run.run { strategy = 'dap' }
      end,
      desc = 'Test: Debug nearest',
    },

    -- ▶️ Run current file
    {
      '<leader>tf',
      function()
        require('neotest').run.run(vim.fn.expand '%')
      end,
      desc = 'Test: Run file',
    },

    -- 🐞 Debug current file
    {
      '<leader>tF',
      function()
        require('neotest').run.run {
          vim.fn.expand '%',
          strategy = 'dap',
        }
      end,
      desc = 'Test: Debug file',
    },

    -- 📊 Test summary panel
    {
      '<leader>tm',
      function()
        require('neotest').summary.toggle()
      end,
      desc = 'Test: Toggle summary',
    },

    -- 📄 Output panel
    {
      '<leader>to',
      function()
        require('neotest').output.open { enter = true }
      end,
      desc = 'Test: Show output',
    },

    -- 🔁 Re-run last test
    {
      '<leader>tl',
      function()
        require('neotest').run.run_last()
      end,
      desc = 'Test: Run last',
    },

    -- ❌ Stop test
    {
      '<leader>tS',
      function()
        require('neotest').run.stop()
      end,
      desc = 'Test: Stop',
    },
  },
  config = function()
    local dap = require 'dap'
    local dapui = require 'dapui'

    require('mason-nvim-dap').setup {
      -- Makes a best effort to setup the various debuggers with
      -- reasonable debug configurations
      automatic_installation = true,

      -- You can provide additional configuration to the handlers,
      -- see mason-nvim-dap README for more information
      handlers = {},

      -- You'll need to check that you have the required things installed
      -- online, please don't ask me how to install them :)
      ensure_installed = {
        -- Update this to ensure that you have the debuggers for the langs you want
        'delve',
        'js-debug-adapter',
      },
    }

    dap.adapters['pwa-node'] = {
      type = 'server',
      host = 'localhost',
      port = '${port}',
      executable = {
        command = 'node',
        args = {
          vim.fn.stdpath 'data' .. '/mason/packages/js-debug-adapter/js-debug/src/dapDebugServer.js',
          '${port}',
        },
      },
    }

    for _, language in ipairs { 'javascript', 'typescript' } do
      dap.configurations[language] = {
        {
          type = 'pwa-node',
          request = 'launch',
          name = 'Launch file',
          program = '${file}',
          cwd = vim.fn.getcwd(),
        },
        {
          type = 'pwa-node',
          request = 'attach',
          name = 'Attach',
          processId = require('dap.utils').pick_process,
          cwd = vim.fn.getcwd(),
        },
      }
    end -- Dap UI setup

    vim.fn.sign_define('DapBreakpoint', {
      text = '⚪',
      texthl = 'DapBreakpointSymbol',
      linehl = 'DapBreakpoint',
      numhl = 'DapBreakpoint',
    })

    vim.fn.sign_define('DapStopped', {
      text = '🔴',
      texthl = 'yellow',
      linehl = 'DapBreakpoint',
      numhl = 'DapBreakpoint',
    })
    vim.fn.sign_define('DapBreakpointRejected', {
      text = '⭕',
      texthl = 'DapStoppedSymbol',
      linehl = 'DapBreakpoint',
      numhl = 'DapBreakpoint',
    })

    -- For more information, see |:help nvim-dap-ui|
    dapui.setup {
      -- Set icons to characters that are more likely to work in every terminal.
      --    Feel free to remove or use ones that you like more! :)
      --    Don't feel like these are good choices.
      icons = { expanded = '▾', collapsed = '▸', current_frame = '*' },
      controls = {
        icons = {
          pause = '⏸',
          play = '▶',
          step_into = '⏎',
          step_over = '⏭',
          step_out = '⏮',
          step_back = 'b',
          run_last = '▶▶',
          terminate = '⏹',
          disconnect = '⏏',
        },
      },
      expand_lines = true,
      -- controls = { enabled = false }, -- no extra play/step buttons
      floating = { border = 'rounded' },

      -- Set dapui window
      render = {
        max_type_length = 60,
        max_value_lines = 200,
      },

      layouts = {
        {
          elements = {
            { id = 'scopes', size = 1.0 }, -- 100% of this panel is scopes
          },
          size = 15, -- height in lines (adjust to taste)
          position = 'bottom', -- "left", "right", "top", "bottom"
        },
      },
      mappings = {
        edit = 'j',
        open = 'l',
        expand = { '<CR>', '<2-LeftMouse>' },
      },
    }

    local neotest = require 'neotest'

    neotest.setup {
      adapters = {
        require 'neotest-jest' {
          jestCommand = 'npm test --',
          jestConfigFile = 'jest.config.js', -- optional
          env = { CI = true },
          cwd = function()
            return vim.fn.getcwd()
          end,
        },
      },
      quickfix = {
        open = false,
      },
      output = {
        open_on_run = false,
      },
    }
    vim.fn.sign_define('NeotestPassed', { text = '✓' })
    vim.fn.sign_define('NeotestFailed', { text = '✗' })
    vim.fn.sign_define('NeotestRunning', { text = '…' })

    require('nvim-dap-virtual-text').setup {
      enabled = true,
      enabled_commands = true,

      highlight_changed_variables = true,
      highlight_new_as_changed = false,

      show_stop_reason = true,

      commented = false, -- shows inline without comment prefix

      only_first_definition = true,
      all_references = false,

      virt_text_pos = 'eol', -- end of line (best default)
      -- alternatives: 'inline', 'overlay', 'right_align'

      all_frames = false,

      virt_lines = false, -- keep this false unless you want multiline blocks

      -- virt_lines = true,
      -- virt_text_pos = 'inline', -- required combo
    }

    -- Change breakpoint icons
    -- vim.api.nvim_set_hl(0, 'DapBreak', { fg = '#e51400' })
    -- vim.api.nvim_set_hl(0, 'DapStop', { fg = '#ffcc00' })
    -- local breakpoint_icons = vim.g.have_nerd_font
    --     and { Breakpoint = '', BreakpointCondition = '', BreakpointRejected = '', LogPoint = '', Stopped = '' }
    --   or { Breakpoint = '●', BreakpointCondition = '⊜', BreakpointRejected = '⊘', LogPoint = '◆', Stopped = '⭔' }
    -- for type, icon in pairs(breakpoint_icons) do
    --   local tp = 'Dap' .. type
    --   local hl = (type == 'Stopped') and 'DapStop' or 'DapBreak'
    --   vim.fn.sign_define(tp, { text = icon, texthl = hl, numhl = hl })
    -- end

    dap.listeners.after.event_initialized['dapui_config'] = dapui.open
    dap.listeners.before.event_terminated['dapui_config'] = dapui.close
    dap.listeners.before.event_exited['dapui_config'] = dapui.close
    dap.listeners.before.event_terminated['dap_sidebar'] = function()
      if _G.__dap_sidebar then
        _G.__dap_sidebar.close()
        _G.__dap_sidebar = nil
      end
    end

    -- Install golang specific config
    require('dap-go').setup {
      delve = {
        -- On Windows delve must be run attached or it crashes.
        -- See https://github.com/leoluz/nvim-dap-go/blob/main/README.md#configuring
        detached = vim.fn.has 'win32' == 0,
      },
    }
  end,
}
