return {
  "goolord/alpha-nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  lazy = false,
  priority = 999,  -- Load before most plugins but after colorscheme
  config = function()
    local alpha = require("alpha")
    local dashboard = require("alpha.themes.dashboard")

    dashboard.section.header.val = {
        [[       ___                            ]],
        [[      /\_ \           __    __  __    ]],
        [[ ____ \//\ \      __ /\_\  /\_\/\_\   ]],
        [[/\_ ,`\ \ \ \   /'__`\/\ \ \/\ \/\ \  ]],
        [[\/_/  /_ \_\ \_/\  __/\ \ \ \ \ \ \ \ ]],
        [[  /\____\/\____\ \____\\ \_\_\ \ \ \_\]],
        [[  \/____/\/____/\/____/ \/_/\ \_\ \/_/]],
        [[                           \ \____/   ]],
        [[                            \/___/    ]],
    }

    dashboard.section.buttons.val = {
      dashboard.button("e", "  New file", ":ene <BAR> startinsert <CR>"),
      dashboard.button("f", "󰈞  Find file", ":Telescope find_files<CR>"),
      dashboard.button("g", "󰊄  Live grep", ":Telescope live_grep<CR>"),
      dashboard.button("c", "  Configuration", ":e $MYVIMRC <CR>"),
      dashboard.button("u", "󰚰  Update plugins", ":Lazy sync<CR>"),
      dashboard.button("q", "󰅚  Quit", ":qa<CR>"),
    }

    -- Configure to handle directory arguments
    dashboard.config.opts.noautocmd = false

    alpha.setup(dashboard.config)

    vim.api.nvim_create_autocmd("User", {
      pattern = "LazyVimStarted",
      callback = function()
        local stats = require("lazy").stats()
        local ms = (math.floor(stats.startuptime * 100 + 0.5) / 100)
        dashboard.section.footer.val = "⚡ Neovim loaded in " .. ms .. "ms"
        pcall(vim.cmd.AlphaRedraw)
      end,
    })

    -- Disable folding and statuscolumn on the dashboard for a clean look
    -- vim.api.nvim_create_autocmd("FileType", {
    --   pattern = "alpha",
    --   callback = function()
    --     vim.opt_local.laststatus = 0
    --     vim.opt_local.showtabline = 0
    --   end,
    -- })

    -- Re-enable statusline and tabline when leaving dashboard
    -- vim.api.nvim_create_autocmd("BufUnload", {
    --   buffer = 0,
    --   callback = function()
    --     vim.opt.laststatus = 3
    --     vim.opt.showtabline = 2
    --   end,
    -- })

    -- Handle directory opening
    vim.api.nvim_create_autocmd("VimEnter", {
      callback = function()
        if vim.fn.argc() == 0 or (vim.fn.argc() == 1 and vim.fn.isdirectory(vim.fn.argv(0)) == 1) then
          vim.cmd("Alpha")
        end
      end,
    })
  end,
}

