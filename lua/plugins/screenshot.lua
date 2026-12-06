return {
  'michaelrommel/nvim-silicon',
  lazy = true,
  cmd = 'Silicon',
  config = function()
    require('nvim-silicon').setup({
      font = 'JetBrainsMono Nerd Font=35',
      --font = "VictorMono Nerd Font=35;Noto Color Emoji=34",
      theme = 'gruvbox-dark',
      background = '#726',
      shadow_blur_radius = 40,
      to_clipboard = true,
      no_window_controls = false,
      no_line_number = false,
      window_title = function()
        return vim.fn.fnamemodify(vim.api.nvim_buf_get_name(vim.api.nvim_get_current_buf()), ':t')
      end,
    })
  end,
}
