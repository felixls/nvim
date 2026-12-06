return {
  {
    'LazyVim/LazyVim',
    opts = {
      colorscheme = 'catppuccin-mocha',
    },
  },
  {
    'catppuccin/nvim',
    name = 'catppuccin',
    priority = 1000,
    opts = {
      auto_integrations = true,
      transparent_background = true,
      float = {
        transparent = true,
        solid = true,
      },
      lsp_styles = {
        inlay_hints = {
          background = false,
        },
      },
      custom_highlights = function()
        return {
          CursorLine = { bg = '#202020' },
        }
      end,
    },
  },
  {
    'ibhagwan/fzf-lua',
    opts = {
      fzf_colors = {
        ['bg'] = '-1',
      },
    },
  },
  {
    'nvim-neotest/neotest',
    dependencies = {
      'nvim-neotest/nvim-nio',
      'nvim-lua/plenary.nvim',
      'antoinemadec/FixCursorHold.nvim',
      {
        'nvim-treesitter/nvim-treesitter', -- Optional, but recommended
        branch = 'main', -- NOTE; not the master branch!
        build = function()
          vim.cmd(':TSUpdate go')
        end,
      },
      {
        'fredrikaverpil/neotest-golang',
        version = '*', -- Optional, but recommended; track releases
        build = function()
          vim.system({ 'go', 'install', 'gotest.tools/gotestsum@latest' }):wait() -- Optional, but recommended
        end,
      },
    },
    config = function()
      local config = {
        runner = 'gotestsum', -- Optional, but recommended
        dap_go_enabled = true,
        go_test_args = { '-v', '-race', '-count=1', 'p=1', '-tags=unit,it,integration,integration_test' },
        go_list_args = { '-tags=unit,it,integration' },
        dap_go_opts = {
          delve = {
            build_flags = { '-tags=unit,it,integration,integration_test' },
          },
        },
      }
      require('neotest').setup({
        adapters = {
          require('neotest-golang')(config),
        },
      })
    end,
  },
}
