local options = {
  formatters_by_ft = {
    lua = { "stylua" },
    python = { "ruff_organize_imports", "ruff_format" },
    rust = { "rustfmt" },
    go = { "goimports" },
    toml = { "taplo" },
    javascript = { "prettier" },
    javascriptreact = { "prettier" },
    typescript = { "prettier" },
    typescriptreact = { "prettier" },
    json = { "prettier" },
    jsonc = { "prettier" },
    yaml = { "prettier" },
    sql = { "sql_formatter" },
    sh = { "shfmt" },
    bash = { "shfmt" },
    -- css = { "prettier" },
    -- html = { "prettier" },
  },

  formatters = {
    -- The default dialect rejects Postgres syntax such as a::int.
    sql_formatter = { prepend_args = { "-l", "postgresql" } },
  },

  -- format_on_save = {
  --   -- These options will be passed to conform.format()
  --   timeout_ms = 500,
  --   lsp_fallback = true,
  -- },
}

return options
