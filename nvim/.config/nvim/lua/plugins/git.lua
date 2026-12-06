return {
	{
		"lewis6991/gitsigns.nvim",
		event = { "BufReadPost", "BufNewFile" },
		opts = { current_line_blame = false },
		keys = {
			{ "]h", function() require("gitsigns").nav_hunk("next") end, desc = "Next hunk" },
			{ "[h", function() require("gitsigns").nav_hunk("prev") end, desc = "Previous hunk" },
			{ "<leader>hp", function() require("gitsigns").preview_hunk() end, desc = "Preview hunk" },
			{ "<leader>hr", function() require("gitsigns").reset_hunk() end, desc = "Reset hunk" },
		},
	},

	{
		"f-person/git-blame.nvim",
		event = { "BufReadPost", "BufNewFile" },
		opts = {
			enabled = true,
			message_template = " -> <summary> • <date> • <author>",
			message_when_not_committed = " -> Not committed",
			date_format = "%b %d %Y %H:%M",
			delay = 1000,
		},
	},

	{
		"kdheepak/lazygit.nvim",
		cmd = { "LazyGit", "LazyGitCurrentFile", "LazyGitLog" },
		dependencies = { "nvim-lua/plenary.nvim" },
		keys = { { "<leader>gg", "<cmd>LazyGit<cr>", desc = "LazyGit" } },
	},
}
