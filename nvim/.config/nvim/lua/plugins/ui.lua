return {
	-- Colorscheme (loaded first)
	{
		"olimorris/onedarkpro.nvim",
		lazy = false,
		priority = 1000,
		config = function()
			vim.cmd.colorscheme("onedark")
		end,
	},

	-- Large-file guard: files over 1.5 MB (or with very long lines, e.g. minified JS/JSON) get the
	-- "bigfile" filetype: no treesitter, LSP, matchparen or folding, so they open instantly.
	{
		"folke/snacks.nvim",
		lazy = false,
		priority = 1000,
		opts = {
			bigfile = { enabled = true, size = 1.5 * 1024 * 1024, line_length = 1000 },
		},
	},

	{ "nvim-tree/nvim-web-devicons" },

	{
		"folke/todo-comments.nvim",
		event = { "BufReadPost", "BufNewFile" },
		dependencies = { "nvim-lua/plenary.nvim" },
		opts = {
			signs = true,
			keywords = {
				TODO = { icon = " ", color = "info" },
				FIXME = { icon = " ", color = "error" },
				HACK = { icon = " ", color = "warning" },
				WARN = { icon = " ", color = "warning" },
				NOTE = { icon = "󰋼 ", color = "hint" },
				PERF = { icon = " ", color = "default" },
			},
			colors = {
				error = { "DiagnosticError", "ErrorMsg", "#DC2626" },
				warning = { "DiagnosticWarn", "WarningMsg", "#FBBF24" },
				info = { "DiagnosticInfo", "#2563EB" },
				hint = { "DiagnosticHint", "#10B981" },
				default = { "Identifier", "#7C3AED" },
			},
		},
		keys = {
			{ "<leader>st", "<cmd>TodoFzfLua<cr>", desc = "Search TODOs" },
		},
	},
}
