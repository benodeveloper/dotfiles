
require("conform").setup({
  -- Define the formatters for your languages
  formatters_by_ft = {
    lua = { "stylua" },
    javascript = { "prettier" },
    typescript = { "prettier" },
    javascriptreact = { "prettier" },
    typescriptreact = { "prettier" },
    c = { "clang-format" },
    cpp = { "clang-format" },
    php = { "pint" },
    java = { "google-java-format" },
  },
  
  cmd = { "ConformInfo" },
  -- OPTIONAL: Uncomment the lines below if you want Neovim to automatically format every time you save a file!
  -- format_on_save = {
  --   timeout_ms = 500,
  --   lsp_format = "fallback",
  -- },
})
