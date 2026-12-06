return {
  {
    'nvim-lspconfig',
    opts = {
      inlay_hints = { enabled = false },
      staticcheck = false,
      diagnostics = {
        virtual_lines = {
          current_line = false,
        },
        virtual_text = false,
        severity_sort = true,
      },
      servers = {
        gopls = {
          settings = {
            gopls = {
              buildFlags = { '-tags=unit,it,integration' },
            },
          },
        },
      },
    },
  },
}
