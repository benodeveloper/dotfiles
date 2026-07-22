-- require("nvim-treesitter").setup({
--   ensure_installed = { "lua", "vim", "javascript", "typescript", "java", "c", "cpp", "php" },
--   highlight = { enable = true },
-- })

require('nvim-treesitter').install {
  "lua",
  "vim",
  "javascript",
  "typescript",
  "java",
  "c",
  "cpp",
  "php"
}
