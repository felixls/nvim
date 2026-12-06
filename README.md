# nvim

My personal Neovim configuration, built on [LazyVim](https://github.com/LazyVim/LazyVim).

## Overview

- **Base**: LazyVim v8, managed with [lazy.nvim](https://github.com/folke/lazy.nvim)
- **Theme**: Catppuccin Mocha
- **Focus**: Go development, with Rust, TypeScript, Docker, and YAML support
- **Features**: LSP with completion and diagnostics, fuzzy finding, file explorer, git UI, testing with debug support, formatting and linting
- **AI**: LLM helpers are opt-in and configured via environment variables — no secrets in this repo

## Structure

```
init.lua               → entrypoint, bootstraps lazy.nvim
lua/config/
  lazy.lua             → lazy.nvim setup + LazyVim import
  options.lua          → vim options, enabled LSPs, clipboard
  keymaps.lua          → custom keymaps
  autocmds.lua         → autocmds and user commands
lua/plugins/           → one file per plugin/group
after/lsp/             → per-server LSP overrides
```

## Installation

1. Install [Neovim 0.11+](https://neovim.io/)
2. Clone this repo to `~/.config/nvim`
3. Open `nvim` — lazy.nvim will bootstrap and install the remaining plugins

Server binaries (LSP servers, formatters, linters) are installed on demand by Mason. Go features additionally expect `go`, `gotestsum`, and `delve` on your system.
