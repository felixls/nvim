return {
  {
    "stevearc/conform.nvim",
    optional = true,
    opts = {
      formatters_by_ft = {
        json = { "prettierd" },
        jsonc = { "prettierd" },
      },
      formatters = {
        prettierd = {
          args = { "--stdin-filepath", "$FILENAME" },
        },
      },
    },
  },
}