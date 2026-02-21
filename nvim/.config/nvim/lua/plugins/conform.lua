return {
  "stevearc/conform.nvim",
  event = { "BufWritePre" }, -- Load on save
  cmd = { "ConformInfo" },   -- Load when checking status
  opts = {
    formatters_by_ft = {
      -- Use rustfmt for Rust files
      rust = { "rustfmt" },
      typescript = { "eslint_d", "prettier" },
      javascript = { "eslint_d", "prettier" },
      typescriptreact = { "eslint_d", "prettier" },
      javascriptreact = { "eslint_d", "prettier" },
      java = { "google-java-format" },
    },
    -- This is the "Magic" part that replaces your manual autocommands
    format_on_save = function(bufnr)
      if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then
        return
      end
      return { timeout_ms = 500, lsp_format = "fallback" }
    end,
  },
}
