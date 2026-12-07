return {
	{
		"lewis6991/gitsigns.nvim",
		event = { "BufReadPost", "BufNewFile" },
		opts = {
			-- Inline blame for the current line (replaces git-blame.nvim)
			current_line_blame = true,
			current_line_blame_opts = { delay = 1000 },
			current_line_blame_formatter = " -> <summary> • <author_time:%b %d %Y %H:%M> • <author>",
		},
		keys = {
			{ "]h", function() require("gitsigns").nav_hunk("next") end, desc = "Next hunk" },
			{ "[h", function() require("gitsigns").nav_hunk("prev") end, desc = "Previous hunk" },
			{ "<leader>hp", function() require("gitsigns").preview_hunk() end, desc = "Preview hunk" },
			{ "<leader>hr", function() require("gitsigns").reset_hunk() end, desc = "Reset hunk" },
			{
				"<leader>hb",
				function() require("gitsigns").toggle_current_line_blame() end,
				desc = "Toggle line blame",
			},
		},
	},

	{
		"kdheepak/lazygit.nvim",
		cmd = { "LazyGit", "LazyGitCurrentFile", "LazyGitLog" },
		dependencies = { "nvim-lua/plenary.nvim" },
		keys = { { "<leader>gg", "<cmd>LazyGit<cr>", desc = "LazyGit" } },
	},
}
