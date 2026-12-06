-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

local map = vim.keymap.set
local opts = { noremap = true, silent = true }

-- Quit
map('n', '<M-q>', '<cmd>qa<cr>', { desc = 'Quit all' })

-- Find on files
map('n', '<M-f>', function()
  Snacks.picker.grep({ args = { '-i' }, hidden = true, ignored = false, follow = true, need_search = false })
end, opts)

-- Find on symbols
map('n', '<M-t>', function()
  Snacks.picker.lsp_workspace_symbols({ filter = LazyVim.config.kind_filter })
end, opts)

-- Find on buffers
map('n', '<M-b>', function()
  Snacks.picker.buffers()
end, opts)

-- Navigation
map('n', '<Tab>', '<cmd>bnext<cr>', { desc = 'Next tab' })
map('n', '<S-Tab>', '<cmd>bprevious<cr>', { desc = 'Previous tab' })
map('v', 'J', ":m '>+1<CR>gv-gv", opts)
map('v', 'K', ":m '<-2<CR>gv-gv", opts)
Snacks.toggle.zen():map('<M-z>')

-- Do not change clipboard content on delete one character
map({ 'n', 'v', 'x' }, 'x', '"_x', opts)
map({ 'n', 'v', 'x' }, 'X', '"_X', opts)
map({ 'n', 'v', 'x' }, '<Del>', '"_x', { noremap = true })

-- Clear search by pressing <Esc> in normal mode
map('n', '<Esc>', '<cmd>nohlsearch<CR>')

-- Close buffer
map('n', '<M-w>', function()
  Snacks.bufdelete()
end, { desc = 'Close buffer' })

-- Select all
map('n', '<C-a>', 'gg<S-v>G', { desc = 'Select all' })

-- Copy whole file to clipboard
map('n', '<C-c>', ':%y+<CR>', opts)

-- Resize window
map('n', '<C-left>', '<C-w>>', opts)
map('n', '<C-right>', '<C-w><', opts)
map('n', '<C-<up>', '<C-w>+', opts)
map('n', '<C-down>', '<C-w>-', opts)

-- Create new buffer
map('n', '<leader>bn', '<cmd>enew<CR>', { desc = 'New buffer' })

-- Take screenshots
map({ 'n', 'v' }, '<leader>bs', ':Silicon<CR>', { desc = 'Screenshot' })

-- Git
map('n', '<leader>go', '<cmd>GitBlameOpenFileURL<CR>', { desc = 'Open blame URL' })
map('n', '<leader>gu', '<cmd>GitBlameOpenCommitURL<CR>', { desc = 'Open commit URL' })
map('n', '<M-g>', function()
  Snacks.lazygit({ cwd = LazyVim.root.git() })
end, opts)

-- Keybinding to toggle inline diagnostics (ii)
map('n', '<Leader>ii', ':lua vim.cmd("DiagnosticsToggleVirtualText")<CR>', opts)

-- Keybinding to toggle diagnostics (id)
map('n', '<Leader>id', ':lua vim.cmd("DiagnosticsToggle")<CR>', opts)

-- Disable arrow keys. Vim motion learning mode.
-- map({ 'n', 'v', 'i' }, '<left>', '<nop>', opts)
-- map({ 'n', 'v', 'i' }, '<right>', '<nop>', opts)
-- map({ 'n', 'v', 'i' }, '<up>', '<nop>', opts)
-- map({ 'n', 'v', 'i' }, '<down>', '<nop>', opts)
-- map({ 'n', 'v', 'i' }, '<pageup>', '<nop>', opts)
-- map({ 'n', 'v', 'i' }, '<pagedown>', '<nop>', opts)

-- Lazydocker
map('n', '<M-l>', '<cmd>Lazydocker<CR>', opts)

-- Toggle a boolean value
-- map('n', '<leader>t', ':lua ToggleBoolean()<CR>', { desc = 'Toggle boolean', noremap = true })
-- function ToggleBoolean()
--   local word = vim.fn.expand('<cword>')
--   local replacement = word == 'true' and 'false' or (word == 'false' and 'true' or nil)
--
--   if replacement then
--     vim.cmd([[normal ciw]] .. replacement)
--     -- Adjust cursor position if needed, or simply let 'ciw' handle it
--   end
-- end

-- Format buffer
map('n', '<leader>bf', ':lua vim.lsp.buf.format()<CR>', { desc = 'Format buffer' })

-- Commenting
local line_rhs = function()
  return require('vim._comment').operator() .. '_'
end
map({ 'n', 'v' }, '<C-/>', line_rhs, { expr = true, desc = 'Toggle comment line' })

-- Mouse clipboard
map('v', '<LeftRelease>', '"+y<Esc>', opts)
map('v', '<2-LeftRelease>', '"+y<Esc>', opts)

local test = function()
  require('neotest').run.run({
    suite = false,
    cwd = LazyVim.root(),
    extra_args = {
      go_test_args = {
        '-tags=unit,it,integration,integration_test',
      },
    },
  })
  vim.schedule(function()
    require('neotest').summary.open()
  end)
end
local testdebug = function()
  require('neotest').run.run({
    suite = false,
    cwd = LazyVim.root(),
    strategy = 'dap',
    extra_args = {
      go_test_args = {
        '-tags=unit,it,integration,integration_test',
      },
    },
  })
  vim.schedule(function()
    require('neotest').summary.open()
  end)
end

local testsuite = function()
  require('neotest').run.run({
    suite = true,
    cwd = LazyVim.root(),
    extra_args = {
      go_test_args = {
        '-tags=unit,it,integration,integration_test',
      },
    },
  }) -- strategy = 'dap'
  vim.schedule(function()
    require('neotest').summary.open()
  end)
end
local teststop = function()
  require('neotest').run.stop()
end
local testconsole = function()
  require('neotest').output_panel.toggle()
end
local testfile = function()
  require('neotest').run.run({
    vim.fn.expand('%'),
    suite = false,
    extra_args = {
      go_test_args = {
        '-tags=unit,it,integration,integration_test',
      },
    },
  })
  vim.schedule(function()
    require('neotest').summary.open()
  end)
end
local testall = function()
  require('neotest').run.run({
    LazyVim.root(),
    suite = false,
    extra_args = {
      go_test_args = {
        '-tags=unit,it,integration,integration_test',
      },
    },
  })
  vim.schedule(function()
    require('neotest').summary.open()
  end)
end
local testsummary = function()
  require('neotest').summary.open()
end

map('n', '<leader>tp', testconsole, { desc = 'Toggle Test Output Panel' })
map('n', '<leader>tt', test, { desc = 'Run test' })
map('n', '<leader>td', testdebug, { desc = 'Run debug test' })
map('n', '<leader>tT', testall, { desc = 'Run all tests' })
map('n', '<leader>ts', testsuite, { desc = 'Run test suite' })
map('n', '<leader>tS', teststop, { desc = 'Stop test' })
map('n', '<leader>tf', testfile, { desc = 'Run file test' })
map('n', '<leader>tm', testsummary, { desc = 'Open test summary' })
