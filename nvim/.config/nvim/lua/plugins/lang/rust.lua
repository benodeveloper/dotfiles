-- Rust: rustaceanvim configures rust-analyzer (from rustup) on its own when a
-- Rust file is opened; it is lazy by design, so it must not be lazy-loaded.
return {
	{
		"mrcjkb/rustaceanvim",
		version = "^9",
		lazy = false,
		init = function()
			vim.g.rustaceanvim = {
				server = {
					default_settings = {
						["rust-analyzer"] = {
							check = { command = "clippy" },
							cargo = { allFeatures = true },
						},
					},
				},
			}
		end,
	},

	-- Crate versions, features and docs inside Cargo.toml
	{
		"saecki/crates.nvim",
		event = { "BufRead Cargo.toml" },
		opts = {
			lsp = { enabled = true, actions = true, completion = true, hover = true },
		},
	},
}
