local web = { "prettierd", "prettier", stop_after_first = true }

return {
	{
		"stevearc/conform.nvim",
		cmd = "ConformInfo",
		keys = {
			{
				"<leader>f",
				function()
					require("conform").format({ async = true, lsp_format = "fallback" })
				end,
				mode = { "n", "x" },
				desc = "Format",
			},
		},
		opts = {
			formatters_by_ft = {
				lua = { "stylua" },
				javascript = web,
				typescript = web,
				javascriptreact = web,
				typescriptreact = web,
				json = web,
				jsonc = web,
				css = web,
				scss = web,
				html = web,
				markdown = web,
				yaml = web,
				toml = { "taplo" },
				php = { "pint" },
				blade = { "blade-formatter" },
				java = { "google-java-format" },
				rust = { "rustfmt" },
				python = { "ruff_organize_imports", "ruff_format" },
				c = { "clang-format" },
				cpp = { "clang-format" },
				sh = { "shfmt" },
				bash = { "shfmt" },
			},
			-- Uncomment to format automatically on save:
			-- format_on_save = { timeout_ms = 500, lsp_format = "fallback" },
		},
	},
}
