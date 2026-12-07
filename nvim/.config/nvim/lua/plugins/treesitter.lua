-- Parsers for the daily stack. Missing ones are installed in the background
-- (needs the tree-sitter CLI and a C compiler). Highlighting is started per
-- buffer in config/autocmds.lua.
-- stylua: ignore
local parsers = {
	-- Neovim / docs
	"lua", "vim", "vimdoc", "query", "markdown", "markdown_inline", "regex", "bash",
	-- Web: TypeScript, React, Next.js
	"javascript", "typescript", "tsx", "html", "css", "scss", "json", "jsdoc",
	-- Laravel
	"php", "php_only", "phpdoc", "blade",
	-- Spring Boot
	"java", "properties", "xml", "groovy",
	-- Rust / Python
	"rust", "toml", "python",
	-- Misc
	"yaml", "sql", "dockerfile", "gitcommit", "diff", "c", "cpp", "dart",
}

return {
	{
		"nvim-treesitter/nvim-treesitter",
		branch = "main",
		lazy = false, -- the main branch does not support lazy loading
		build = ":TSUpdate",
		config = function()
			local ts = require("nvim-treesitter")
			local installed = ts.get_installed()
			local missing = vim.tbl_filter(function(p) return not vim.tbl_contains(installed, p) end, parsers)
			if #missing > 0 then ts.install(missing) end
		end,
	},
}
