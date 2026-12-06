-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

local opt = vim.opt

opt.guicursor = 'n-c-sm:block-iCursor-blinkwait300-blinkon200-blinkoff150,i-ci-ve:ver24,v-r-cr-o:hor20'
opt.relativenumber = true
opt.number = true

opt.tabstop = 2
opt.softtabstop = 2
opt.shiftwidth = 2
opt.smarttab = true
opt.expandtab = true
opt.smartindent = true
opt.autoindent = true
opt.wrap = true

opt.spelllang = 'en_us'
opt.spell = false
opt.spellsuggest = 'best'

opt.incsearch = true
opt.hlsearch = true
opt.inccommand = 'split'
opt.ignorecase = true
opt.smartcase = true

opt.swapfile = false
opt.backup = false
opt.undofile = true

opt.termguicolors = true
opt.background = 'dark'
opt.scrolloff = 0
opt.signcolumn = 'yes'
opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }
opt.cursorline = true

opt.backspace = { 'start', 'eol', 'indent' }

opt.splitright = true
opt.splitbelow = true

opt.hlsearch = true

vim.g.editorconfig = true
vim.g.lazyvim_picker = 'snacks'

-- check https://github.com/neovim/nvim-lspconfig/tree/master/lsp
vim.lsp.enable({
  'gopls',
  'lua_ls',
  'tailwindcss',
  'templ',
  'yamlls',
  'jsonls',
  'cssls',
  'clangd',
  'dockerls',
  'marksman',
  'rust-analyzer',
  'vtsls',
})

-- Sync clipboard between OS and Neovim via OSC 52 for SSH/remote sessions.
-- Sets up the clipboard provider BEFORE enabling unnamedplus so Neovim uses OSC 52.
local function set_osc52_clipboard()
  local osc52 = require('vim.ui.clipboard.osc52')

  vim.g.clipboard = {
    name = 'OSC 52',
    copy = {
      ['+'] = osc52.copy('+'),
      ['*'] = osc52.copy('*'),
    },
    paste = {
      ['+'] = osc52.paste('+'),
      ['*'] = osc52.paste('*'),
    },
  }
end

-- Check if the current session is a remote WezTerm session based on the WezTerm executable
local function check_wezterm_remote_clipboard(callback)
  local wezterm_executable = vim.uv.os_getenv('WEZTERM_EXECUTABLE')

  if wezterm_executable and wezterm_executable:find('wezterm-mux-server', 1, true) then
    callback(true) -- Remote WezTerm session found
  else
    callback(false) -- No remote WezTerm session
  end
end

-- Schedule after UiEnter to avoid delaying startup.
vim.schedule(function()
  -- Standard SSH session handling
  if vim.uv.os_getenv('SSH_CLIENT') ~= nil or vim.uv.os_getenv('SSH_TTY') ~= nil then
    set_osc52_clipboard()
  else
    check_wezterm_remote_clipboard(function(is_remote_wezterm)
      if is_remote_wezterm then
        set_osc52_clipboard()
      end
    end)
  end

  -- Enable unnamedplus AFTER the OSC 52 provider is configured
  opt.clipboard:append('unnamedplus')
end)

-- This function is to prevent me from accidentally editing vendor files
local function check_vendor_folder()
  -- Get the path of the current file
  local current_file_path = vim.fn.expand('%:p:h')

  -- Traverse up the directory tree to find the project root
  -- For simplicity, we'll consider the project root as the first directory that contains a known project file/directory
  local project_root = vim.fn.finddir('.git', current_file_path .. ';') -- Using .git as a marker for project root
  if project_root == '' then
    -- If .git is not found, try another marker or give up
    project_root = current_file_path
  else
    project_root = vim.fn.fnamemodify(project_root, ':h') -- Get the directory path
  end

  -- Check if vendor folder exists in the project root
  local vendor_path = project_root .. '/vendor'
  if vim.fn.isdirectory(vendor_path) == 1 then
    if current_file_path:match('/vendor/') then
      vim.notify('This is a vendored file, it is read-only.', vim.log.levels.WARN)
      vim.bo.modifiable = false -- Make the buffer readonly
    end
  end
end

vim.api.nvim_create_autocmd('BufRead', {
  pattern = '*',
  callback = check_vendor_folder,
})
