return {
  {
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      -- Setup nvim-treesitter
      require("nvim-treesitter").setup({
        install_dir = vim.fn.stdpath("data") .. "/site",
      })

      -- Install parsers and wait for them to finish
      local install = require("nvim-treesitter").setup({
        ensure_installed ={
          "lua",
          "vim",
          "vimdoc",
          "python",
          "javascript",
          "typescript",
          "html",
          "css",
          "java",
          "rust",
          "blade",
          "php",
          "xml",   -- For pom.xml
          "yaml",  -- For application.yml
        },
        -- Disable forced synchronous installs and background auto-installs
        sync_install = false,
        auto_install = false,

        -- Globally enable highlighting and indentation
        highlight = {
          enable = true,
        },
        indent = {
          enable = true,
        },
      })

      -- Wait for installation to complete (with 5 minute timeout)
      -- install:wait(300000)

      -- Now enable highlighting only AFTER parsers are installed
      vim.api.nvim_create_autocmd("FileType", {
        pattern = "blade",
        callback = function()
          -- Check if parser is available before starting
          if vim.treesitter.language.get_lang("blade") then
            vim.treesitter.start()
          end
        end,
      })

      -- Optional: Enable folding for blade files
      vim.api.nvim_create_autocmd("FileType", {
        pattern = "blade",
        callback = function()
          if vim.treesitter.language.get_lang("blade") then
            vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
            vim.wo[0][0].foldmethod = "expr"
          end
        end,
      })

      -- Optional: Enable indentation for blade files
      vim.api.nvim_create_autocmd("FileType", {
        pattern = "blade",
        callback = function()
          if vim.treesitter.language.get_lang("blade") then
            vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
          end
        end,
      })
    end,
  },
}
