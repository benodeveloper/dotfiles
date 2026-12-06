local parsers = { "lua", "vim", "javascript", "typescript", "tsx", "java", "c", "cpp", "php", "dart" }

-- Install missing parsers (no-op when already installed; needs tree-sitter CLI)
require("nvim-treesitter").install(parsers)

-- nvim-treesitter (main branch) no longer enables highlighting itself
vim.api.nvim_create_autocmd("FileType", {
	group = vim.api.nvim_create_augroup("TreesitterStart", { clear = true }),
	callback = function(args)
		pcall(vim.treesitter.start, args.buf)
	end,
})
