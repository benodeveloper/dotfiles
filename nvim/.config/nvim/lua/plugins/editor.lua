return {
	-- Fuzzy finder (files, grep, buffers, LSP symbols)
	{
		"ibhagwan/fzf-lua",
		cmd = "FzfLua",
		keys = {
			{ "<leader>/", "<cmd>FzfLua files<cr>", desc = "Find files" },
			{
				"<leader>a",
				function()
					require("fzf-lua").files({
						cmd = "rg --files --hidden --no-ignore --glob '!.git/*'",
						prompt = "All files> ",
					})
				end,
				desc = "Find all files (hidden + ignored)",
			},
			{
				"<leader>F",
				function()
					vim.ui.input(
						{ prompt = "Search in: ", default = vim.uv.cwd() .. "/", completion = "dir" },
						function(dir)
							if dir and dir ~= "" then require("fzf-lua").files({ cwd = dir }) end
						end
					)
				end,
				desc = "Find files in directory",
			},
			{ "<leader>,", "<cmd>FzfLua live_grep<cr>", desc = "Live grep" },
			{ "<leader>sw", "<cmd>FzfLua grep_cword<cr>", desc = "Grep word under cursor" },
			{ "<leader><leader>", "<cmd>FzfLua buffers<cr>", desc = "Buffers" },
			{ "<leader>sh", "<cmd>FzfLua helptags<cr>", desc = "Help" },
			{ "<leader>sr", "<cmd>FzfLua resume<cr>", desc = "Resume last search" },
			{ "<leader>sd", "<cmd>FzfLua diagnostics_document<cr>", desc = "Document diagnostics" },
			{ "<leader>cs", "<cmd>FzfLua lsp_document_symbols<cr>", desc = "Document symbols" },
			{ "<leader>cS", "<cmd>FzfLua lsp_live_workspace_symbols<cr>", desc = "Workspace symbols" },
		},
		opts = {
			winopts = { height = 0.5, width = 1, row = 1, border = "none" }, -- bottom panel, like the old fzf.vim layout
			files = { cmd = "rg --files --smart-case" },
		},
		config = function(_, opts)
			require("fzf-lua").setup(opts)
			require("fzf-lua").register_ui_select() -- use fzf-lua for vim.ui.select
		end,
		init = function()
			-- Register fzf-lua as vim.ui.select before it is loaded
			---@diagnostic disable-next-line: duplicate-set-field
			vim.ui.select = function(...)
				require("lazy").load({ plugins = { "fzf-lua" } })
				return vim.ui.select(...)
			end
		end,
	},

	-- File tree
	{
		"nvim-tree/nvim-tree.lua",
		cmd = { "NvimTreeToggle", "NvimTreeFindFileToggle", "NvimTreeOpen" },
		keys = { { "<leader>e", "<cmd>NvimTreeFindFileToggle<cr>", desc = "File tree" } },
		opts = {
			view = { signcolumn = "yes", cursorline = false, width = 30 },
			modified = { enable = true },
			renderer = {
				indent_width = 1,
				root_folder_label = ":t",
				icons = {
					show = { hidden = true },
					git_placement = "before",
					bookmarks_placement = "after",
					symlink_arrow = " -> ",
					glyphs = {
						folder = { arrow_closed = " ", arrow_open = " " },
						default = "󱓻",
						symlink = "󱓻",
						bookmark = "",
						modified = "",
						hidden = "󱙝",
						git = {
							unstaged = "×",
							staged = "",
							unmerged = "󰧾",
							untracked = "",
							renamed = "",
							deleted = "",
							ignored = "∅",
						},
					},
				},
			},
			filters = { git_ignored = false },
			hijack_cursor = true,
			sync_root_with_cwd = true,
		},
	},

	-- Jump anywhere
	{
		"folke/flash.nvim",
		opts = {},
		keys = {
			{ "s", mode = { "n", "x", "o" }, function() require("flash").jump() end, desc = "Flash" },
			{ "S", mode = { "n", "x", "o" }, function() require("flash").treesitter() end, desc = "Flash Treesitter" },
			{ "r", mode = "o", function() require("flash").remote() end, desc = "Remote Flash" },
			{
				"R",
				mode = { "o", "x" },
				function() require("flash").treesitter_search() end,
				desc = "Treesitter Search",
			},
			{ "<C-s>", mode = "c", function() require("flash").toggle() end, desc = "Toggle Flash Search" },
		},
	},

	-- Auto-close brackets and quotes
	{
		"windwp/nvim-autopairs",
		event = "InsertEnter",
		opts = { check_ts = true },
	},
}
