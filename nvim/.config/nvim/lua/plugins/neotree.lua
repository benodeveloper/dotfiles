return {
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
      "nvim-tree/nvim-web-devicons",
    },
    lazy = false, -- neo-tree will lazily load itself
    config = function()
      require("neo-tree").setup({
        filesystem = {
          filtered_items = {
            hide_dotfiles = false, -- Show dotfiles
            hide_gitignored = true, -- Hide files ignored by git
            hide_by_name = {
              ".DS_Store",
              "thumbs.db",
              "node_modules",
            },
            never_show = { -- Even if "show hidden" is on, these stay hidden
              ".git",
            },
          },
        },
        window = {
          mappings = {
            -- Map 'l' to the "open" command
            ["l"] = "open",
            -- Map 'h' to close a node or go up a directory
            ["h"] = "close_node",
          },
        },
      })
    end,
  }
}
