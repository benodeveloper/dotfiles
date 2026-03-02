return {
  "nvim-tree/nvim-tree.lua",
  dependencies = 'nvim-tree/nvim-web-devicons',
  config = function() 
    require("nvim-tree").setup({
      view = {
        width = 30,
      },
      -- To prevent name collisions
      reload_on_bufenter = true,
      renderer = {
        group_empty = true,
      },
      filters = {
        dotfiles = false,
        custom = { "target", ".settings", ".project", ".classpath" },
      },
      hijack_directories = {
        enable = false,
        auto_open = false,
      },
      update_focused_file = {
        enable = true,      
        update_root = true,
        ignore_list = {}, 
      },

      on_attach = function(bufnr)
        local api = require "nvim-tree.api"

        local function opts(desc)
          return { desc = "nvim-tree: " .. desc, buffer = bufnr, noremap = true, silent = true, nowait = true }
        end

        -- default mappings
        api.map.on_attach.default(bufnr)

        -- custom mappings
        vim.keymap.set("n", "l", api.node.open.preview, opts("Open Preview"))
        vim.keymap.set("n", "h", api.node.navigate.parent_close, opts("Close Directory"))
        vim.keymap.set("n", "?",     api.tree.toggle_help, opts("Help"))
      end

    })
  end
}
