return {
  {
    'sindrets/diffview.nvim',
    event = 'BufRead',
  },
  {
    'f-person/git-blame.nvim',
    event = 'BufRead',
    opts = {
      message_when_not_committed = '',
      delay = 250,
      -- virtual_text_column = 80,
    },
  },
}
