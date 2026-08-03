require("nvim-tree").setup({
	view = {
		signcolumn = "yes",
		cursorline = false,
	},
	modified = {
		enable = true,
	},
	renderer = {
		indent_width = 3,
		icons = {
			show = {
				hidden = true,
			},
			git_placement = "before",
			bookmarks_placement = "after",
			symlink_arrow = " -> ",
			glyphs = {
				folder = {
					arrow_closed = " ",
					arrow_open = " ",
				},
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
	filters = {
		git_ignored = false,
	},
	hijack_cursor = true,
	sync_root_with_cwd = true,
})
