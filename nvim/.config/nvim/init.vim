" Indentation
set expandtab      " convert tabs to spaces
set shiftwidth=4   " number of spaces to use for each indent
set tabstop=4      " how many spaces a tab counts for
set smartindent    " auto-indent new lines
set number         " show absolute line numbers
set relativenumber " show relative numbers (optional but very useful)
set nowrap

syntax on
set termguicolors
colorscheme default
highlight Normal guibg=NONE ctermbg=NONE
highlight NonText guibg=NONE ctermbg=NONE

set clipboard=unnamedplus


call plug#begin('~/.local/share/nvim/plugged')

Plug 'junegunn/fzf'
Plug 'junegunn/fzf.vim'
Plug 'jiangmiao/auto-pairs'
Plug 'neovim/nvim-lspconfig'       " Core LSP client configs
Plug 'williamboman/mason.nvim'     " LSP/DAP/linter installer
Plug 'williamboman/mason-lspconfig.nvim' " Bridge between mason and lspconfig
Plug 'hrsh7th/nvim-cmp'            " Autocompletion engine
Plug 'hrsh7th/cmp-nvim-lsp'        " LSP source for nvim-cmp
Plug 'L3MON4D3/LuaSnip'            " Snippet engine
Plug 'rafamadriz/friendly-snippets' " Prebuilt snippets


call plug#end()

lua << EOF
require("mason").setup()
require("mason-lspconfig").setup {
    ensure_installed = { "clangd" },
}

vim.lsp.config("clangd", {})
EOF

