return {
  'numToStr/Navigator.nvim',
  config = function()
    require('Navigator').setup()
  end,
  keys = {
    { '<M-left>', '<CMD>NavigatorLeft<CR>', mode = { 'n', 't' } },
    { '<M-right>', '<CMD>NavigatorRight<CR>', mode = { 'n', 't' } },
    { '<M-up>', '<CMD>NavigatorUp<CR>', mode = { 'n', 't' } },
    { '<M-down>', '<CMD>NavigatorDown<CR>', mode = { 'n', 't' } },
  },
}
