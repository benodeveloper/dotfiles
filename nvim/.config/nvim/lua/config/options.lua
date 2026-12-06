local opt = vim.opt

-- UI
opt.number = true
opt.relativenumber = true
opt.cursorline = true
opt.wrap = false
opt.scrolloff = 10
opt.sidescrolloff = 8
opt.signcolumn = "yes:1"
opt.colorcolumn = "100"
opt.showmatch = true
opt.matchtime = 2
opt.cmdheight = 1
opt.pumheight = 10
opt.pumblend = 10
opt.winblend = 0
opt.termguicolors = true
opt.conceallevel = 0
opt.fillchars = { eob = " ", fold = " ", foldopen = "", foldsep = " ", foldclose = "" }
opt.guicursor = "n-v-c:block,i-ci-ve:ver25,r-cr:hor20,o:hor50,"
	.. "a:blinkwait700-blinkoff400-blinkon250-Cursor/lCursor,sm:block-blinkwait175-blinkoff150-blinkon175"

-- Indentation
opt.expandtab = true
opt.shiftwidth = 2
opt.tabstop = 2
opt.softtabstop = 2
opt.smartindent = true

-- Search
opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = false
opt.incsearch = true
opt.grepprg = "rg --vimgrep"

-- Files
opt.swapfile = false
opt.backup = false
opt.writebackup = false
opt.undofile = true -- stored in stdpath("state")/undo
opt.autoread = true
opt.path:append("**")

-- Behaviour
opt.mouse = "a"
opt.clipboard = "unnamedplus"
opt.completeopt = { "menuone", "noinsert", "noselect" }
opt.updatetime = 300
opt.timeoutlen = 500
opt.ttimeoutlen = 0
opt.splitbelow = true
opt.splitright = true
opt.spelllang = "en"
opt.diffopt:append("linematch:60")

-- Folding (indent based: cheap, works without treesitter and in big files)
opt.foldmethod = "indent"
opt.foldtext = ""
opt.foldlevel = 99

-- Performance on large / long-line files
opt.synmaxcol = 300
opt.redrawtime = 1500
opt.maxmempattern = 20000

-- Disable netrw (nvim-tree replaces it) and unused remote-plugin providers
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
vim.g.loaded_python3_provider = 0
vim.g.loaded_ruby_provider = 0
vim.g.loaded_perl_provider = 0
vim.g.loaded_node_provider = 0

-- Make Mason-installed tools available without loading Mason at startup
local mason_bin = vim.fn.stdpath("data") .. "/mason/bin"
if not vim.env.PATH:find(mason_bin, 1, true) then
	vim.env.PATH = mason_bin .. ":" .. vim.env.PATH
end
