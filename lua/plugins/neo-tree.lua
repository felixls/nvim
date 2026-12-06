return {
  {
    'MunifTanjim/nui.nvim',
    version = 'v0.3.0', -- SS: There is bug on 0.4.0, do not touch this
  },
  {
    'nvim-neo-tree/neo-tree.nvim',
    branch = 'v3.x',
    dependencies = {
      'nvim-lua/plenary.nvim',
      'nvim-tree/nvim-web-devicons', -- optional, but recommended
      'MunifTanjim/nui.nvim',
      'folke/twilight.nvim',
    },
    event = 'VeryLazy',
    keys = {
      { '<leader>fE', false },
      { '<leader>E', false },
      {
        '<leader>e',
        function()
          local reveal_file = vim.fn.expand('%:p')
          if reveal_file == '' then
            reveal_file = vim.fn.getcwd()
          else
            local f = io.open(reveal_file, 'r')
            if f then
              f.close(f)
            else
              reveal_file = vim.fn.getcwd()
            end
          end
          require('neo-tree.command').execute({
            toggle = true,
            reveal_file = reveal_file, -- path to file or folder to reveal
            reveal_force_cwd = true, -- change cwd without asking if needed
          })
        end,
        desc = 'Explorer NeoTree',
      },
      { '<leader>fe', '<leader>e', desc = 'Explorer NeoTree', remap = true },
      { '<M-e>', '<leader>e', desc = 'Explorer NeoTree', remap = true },
      { '<M-b>', '<leader>be', desc = 'Explore by buffer', remap = true },
      { '<M-S-e>', '<leader>ge', desc = 'Git Explorer', remap = true },
    },
    opts = {
      -- for more options use `:h neo-tree`
      enable_git_status = true,
      enable_diagnostics = true,
      window = {
        position = 'float',
        mappings = {
          ['l'] = 'open',
          ['h'] = 'close_node',
          ['P'] = {
            'toggle_preview',
            config = {
              use_float = true,
              use_snacks_image = true,
              use_image_nvim = true,
            },
          },
        },
      },
      filesystem = {
        filtered_items = {
          visible = true,
        },
      },
    },
  },
}
