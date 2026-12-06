return {
  'akinsho/bufferline.nvim',
  enabled = false,
  event = 'VeryLazy',
  dependencies = { 'nvim-tree/nvim-web-devicons' },
  version = '*',
  keys = {
    { '<Tab>', '<Cmd>BufferLineCycleNext<CR>', desc = 'Next tab' },
    { '<S-Tab>', '<Cmd>BufferLineCyclePrev<CR>', desc = 'Prev tab' },
  },
  opts = {
    options = {
      indicator = {
        style = 'underline',
      },
      mode = 'buffers',
      show_buffer_close_icons = false,
      show_close_icon = false,
    },
  },
}
