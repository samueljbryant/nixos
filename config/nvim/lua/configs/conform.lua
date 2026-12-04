local options = {
  formatters_by_ft = {
    lua = { "stylua" },
    css = { "prettier" },
    html = { "prettier" },
    javascript = { "prettier" },
    javascriptreact = { "prettier" },
    typescript = { "prettier" },
    typescriptreact = { "prettier" },
    python = { "ruff_format" },
    c = { "clang_format" },
    rust = { "rustfmt", lsp_format = "fallback" },
    go = { "goimports", "gofmt" },
    cs = { "csharpier" },
    ada = { "gnatformat" },
    roc = { "roc" },
  },

  formatters = {
    -- conform's built-in roc formatter uses `roc format --stdin --stdout`,
    -- which this Roc build doesn't have; it's `roc fmt --stdin` (writes stdout).
    roc = {
      command = "roc",
      args = { "fmt", "--stdin" },
      stdin = true,
    },
    -- Installed via alire (`alr install gnatformat`); see templates/ada.
    gnatformat = {
      command = "gnatformat",
      args = { "$FILENAME" },
      stdin = false,
    },
  },

  -- lspconfig("ruff", {})

  format_on_save = {
    -- These options will be passed to conform.format()
    timeout_ms = 500,
    lsp_fallback = true,
  },
}

return options
