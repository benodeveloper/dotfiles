local opt = vim.opt

-- Basic settings
opt.number = true                              -- Line numbers
opt.relativenumber = true                      -- Relative line numbers
opt.cursorline = true                          -- Highlight current line
opt.wrap = false                               -- Don't wrap lines
opt.scrolloff = 10                             -- Keep 10 lines above/below cursor 
opt.sidescrolloff = 8                          -- Keep 8 columns left/right of cursor

-- Indentation
opt.tabstop = 2                                -- Tab width
opt.shiftwidth = 2                             -- Indent width
opt.softtabstop = 2                            -- Soft tab stop
opt.expandtab = true                           -- Use spaces instead of tabs
opt.smartindent = true                         -- Smart auto-indenting
opt.autoindent = true                          -- Copy indent from current line

-- Search settings
opt.ignorecase = true                          -- Case insensitive search
opt.smartcase = true                           -- Case sensitive if uppercase in search
opt.hlsearch = false                           -- Don't highlight search results 
opt.incsearch = true                           -- Show matches as you type

-- Visual settings
opt.termguicolors = true                       -- Enable 24-bit colors
opt.signcolumn = "yes"                         -- Always show sign column
opt.colorcolumn = "100"                        -- Show column at 100 characters
opt.showmatch = true                           -- Highlight matching brackets
opt.matchtime = 2                              -- How long to show matching bracket
opt.cmdheight = 1                              -- Command line height
opt.completeopt = "menuone,noinsert,noselect"  -- Completion options // \\AWARE
opt.showmode = false                           -- Don't show mode in command line 
opt.pumheight = 10                             -- Popup menu height 
opt.pumblend = 10                              -- Popup menu transparency 
opt.winblend = 0                               -- Floating window transparency 
opt.conceallevel = 0                           -- Hide * markup for bold and italic, but not markers with substitutions
opt.concealcursor = ""                         -- Don't hide cursor line markup 
opt.lazyredraw = true                          -- Don't redraw during macros
opt.synmaxcol = 300                            -- Syntax highlighting limit 

-- File handling
opt.backup = false                             -- Don't create backup files
opt.writebackup = false                        -- Don't create backup before writing
opt.swapfile = false                           -- Don't create swap files
opt.undofile = true                            -- Persistent undo
opt.undodir = vim.fn.expand("~/.vim/undodir")  -- Undo directory
opt.updatetime = 300                           -- Faster completion
opt.timeoutlen = 500                           -- Key timeout duration
opt.ttimeoutlen = 0                            -- Key code timeout
opt.autoread = true                            -- Auto reload files changed outside vim
opt.autowrite = false                          -- Don't auto save

opt.fillchars = {
  foldopen = "",
  foldclose = "",
  fold = " ",
  foldsep = " ",
  diff = "╱",
  eob = " ",
}

-- Behavior settings
opt.hidden = true                              -- Allow hidden buffers // AWARE
opt.errorbells = false                         -- No error bells
opt.backspace = "indent,eol,start"             -- Better backspace behavior
opt.autochdir = false                          -- Don't auto change directory
opt.path:append("**")                          -- include subdirectories in search
opt.selection = "inclusive"                    -- Selection behavior
opt.mouse = "a"                                -- Enable mouse support
opt.clipboard = vim.env.SSH_CONNECTION and "" or "unnamedplus" -- Sync with system clipboard
opt.modifiable = true                          -- Allow buffer modifications
opt.encoding = "UTF-8"                         -- Set encoding

-- Cursor settings
opt.guicursor = "n-v-c:block,i-ci-ve:ver25,r-cr:hor20,o:hor50,a:blinkwait700-blinkoff400-blinkon250-Cursor/lCursor,sm:block-blinkwait175-blinkoff150-blinkon175" -- AWARE

-- Folding settings
opt.foldmethod = "indent"                     
opt.foldtext = ""
opt.foldexpr = "nvim_treesitter#foldexpr()"    -- Use treesitter for folding
opt.foldlevel = 99                             -- Start with all folds open
opt.grepprg = "rg --vimgrep"
opt.ignorecase = true                          -- Ignore case

-- Split behavior
opt.splitbelow = true                          -- Horizontal splits go below
opt.splitright = true                          -- Vertical splits go right

-- Performance improvements
opt.redrawtime = 10000
opt.maxmempattern = 20000

opt.spelllang = { "en" }

-- Better diff options
vim.opt.diffopt:append("linematch:60")

-- Tab display settings
opt.showtabline = 2  -- Always show tabline (0=never, 1=when multiple tabs, 2=always)
opt.tabline = ''     -- Use default tabline (empty string uses built-in)


-- disable netrw
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
-- Hide the command line when not in use
opt.cmdheight = 0

vim.api.nvim_create_autocmd("LspProgress", {
  callback = function()
    vim.cmd("redrawstatus")
  end,
})
