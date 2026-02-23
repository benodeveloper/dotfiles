return {
  {
    "rebelot/kanagawa.nvim",
    name = "kanagawa",
    priority = 1000,
    config = function()
      vim.cmd([[colorscheme kanagawa]])
    end
  },
  -- main color scheme
  -- {
  --   "wincent/base16-nvim",
  --   lazy = false, -- load at start
  --   priority = 1000, -- load first
  --   config = function()
  --     vim.cmd([[colorscheme atelier-dune]])
  --     vim.o.background = 'dark'
  --     vim.cmd([[hi Normal ctermbg=NONE]])
  --     -- Less visible window separator
  --     vim.api.nvim_set_hl(0, "WinSeparator", { fg = 1250067 })
  --     -- Make comments more prominent -- they are important.
  --     local bools = vim.api.nvim_get_hl(0, { name = 'Boolean' })
  --     vim.api.nvim_set_hl(0, 'Comment', bools)
  --     -- Make it clearly visible which argument we're at.
  --     local marked = vim.api.nvim_get_hl(0, { name = 'PMenu' })
  --     vim.api.nvim_set_hl(0, 'LspSignatureActiveParameter', { fg = marked.fg, bg = marked.bg, ctermfg = marked.ctermfg, ctermbg = marked.ctermbg, bold = true })
  --   end
  -- },
  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require("lualine").setup({
        options = {
          theme = "kanagawa",
          component_separators = { left = "", right = "" },
          section_separators = { left = "", right = "" },
          globalstatus = true, -- Keep one single statusline at the bottom
        },
        sections = {
          lualine_a = { "mode" },
          lualine_b = { "branch", "diff", "diagnostics" },
          lualine_c = { { "filename", path = 1 } }, -- path = 1 shows relative path
          lualine_x = { "encoding", "fileformat", "filetype" },
          lualine_y = { "progress" },
          lualine_z = { "location" },
        },
      })
    end,
  }
}
