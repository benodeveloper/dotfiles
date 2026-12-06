return {
	{
		"saghen/blink.cmp",
		version = "1.*", -- release tags ship a prebuilt fuzzy matcher
		event = { "InsertEnter", "CmdlineEnter" },
		dependencies = { "rafamadriz/friendly-snippets" },
		opts = {
			keymap = {
				preset = "enter", -- <CR> accepts, <C-Space> opens, <C-e> closes
				["<C-b>"] = { "scroll_documentation_up", "fallback" },
				["<C-f>"] = { "scroll_documentation_down", "fallback" },
			},
			completion = {
				menu = { border = "rounded" },
				documentation = { auto_show = true, auto_show_delay_ms = 200, window = { border = "rounded" } },
			},
			signature = { enabled = true, window = { border = "rounded" } },
			sources = {
				default = { "lsp", "path", "snippets", "buffer" },
			},
			fuzzy = { implementation = "prefer_rust_with_warning" },
		},
	},
}
