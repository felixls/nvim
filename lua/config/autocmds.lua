-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

vim.api.nvim_create_autocmd('FileType', {
  pattern = { 'http' },
  callback = function(event)
    vim.bo[event.buf].buflisted = false
    vim.keymap.set('n', '<C-e>', '<Plug>RestNvim', { buffer = event.buf, silent = true, desc = 'Execute REST call' })
  end,
})

vim.api.nvim_create_autocmd('BufWritePost', {
  pattern = '*.templ',
  callback = function()
    local bufnr = vim.api.nvim_get_current_buf()
    local filename = vim.api.nvim_buf_get_name(bufnr)
    local cmd = 'templ'
    local opts = {
      args = { 'fmt', filename },
    }

    vim.cmd(string.format('silent !%s %s', cmd, table.concat(opts.args or {}, ' ')))
  end,
})

-- Command to toggle inline diagnostics
vim.api.nvim_create_user_command('DiagnosticsToggleVirtualText', function()
  local current_value = vim.diagnostic.config().virtual_text
  if current_value then
    vim.diagnostic.config({ virtual_text = false })
  else
    vim.diagnostic.config({ virtual_text = true })
  end
end, {})

-- Command to toggle diagnostics
vim.api.nvim_create_user_command('DiagnosticsToggle', function()
  local current_value = vim.diagnostic.is_enabled()
  if current_value then
    vim.diagnostic.enable(false)
  else
    vim.diagnostic.enable()
  end
end, {})
