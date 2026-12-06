let mapleader = " "         " Leader key (space) 
let maplocalleader = "\\"
set number                  " Show absolute line numbers
set relativenumber          " Show relative line numbers for quick motions
set cursorline              " Highlight the current line
set nowrap                  " Do not wrap long lines
set scrolloff=10            " Keep 10 context lines above/below cursor
set sidescrolloff=8         " Keep 8 columns left/right of cursor
set expandtab               " Use spaces instead of tabs
set autoindent              " Copy indent from current line
set shiftwidth=2            " Indent width for >> and <<
set tabstop=2               " How many spaces a tab counts for
set softtabstop=2           " Soft tab stops while editing
set smartindent             " Smart auto-indenting for C-like languages
set fillchars=eob:\ ,fold:\ ,foldopen:,foldsep:\ ,foldclose:  " Hide ~ on empty lines at end of buffer


" Case-insensitive search unless uppercase used
set ignorecase
set smartcase

set nohlsearch              " Do not highlight search results after search
set incsearch               " Show matches as you type
syntax on                   " Enable syntax highlighting
set termguicolors           " Enable true color support
set signcolumn=yes:1        " Ensure sign column doesn't show ~ placeholders
set colorcolumn=100         " Mark column at 100 chars
set showmatch               " Highlight matching brackets
set matchtime=2             " How long to show matching bracket (tenths of a second)
set cmdheight=1             " Reserve one line for messages
set completeopt=menuone,noinsert,noselect " Completion menu behavior
set noshowmode              " Do not show mode (statusline plugin will)
set pumheight=10            " Popup menu max height
set pumblend=10             " Popup transparency
set winblend=0              " Floating window transparency
set conceallevel=0          " Do not conceal text by default
set concealcursor=          " Do not conceal cursor line markup
set lazyredraw              " Do not redraw while executing macros for speed
set synmaxcol=300           " Limit syntax highlight column
set nobackup                " Do not create backup files
set nowritebackup           " Do not create writebackup
set noswapfile              " Do not use swap files
set undofile                " Enable persistent undo
let &undodir = stdpath('state') . '/undo'
if !isdirectory(&undodir) | call mkdir(&undodir, 'p') | endif
set updatetime=300          " Faster completion and CursorHold events
set timeoutlen=500          " Key timeout length (ms) 
set ttimeoutlen=0           " Key code timeout length
set autoread                " Auto reload files changed outside nvim
set noautowrite             " Do not auto write files
set hidden                  " Allow hidden buffers (keep buffers loaded)
set noerrorbells            " Disable error bells
set backspace=indent,eol,start " Better backspace behavior
set noautochdir             " Do not auto change working directory
set path+=**                " Include subdirectories in file searches
set selection=inclusive     " Inclusive selection behavior
set mouse=a                 " Enable mouse in all modes
set clipboard=unnamedplus   " Use system clipboard
set encoding=UTF-8          " Set file encoding

" GUI cursor shape settings
set guicursor=n-v-c:block,i-ci-ve:ver25,r-cr:hor20,o:hor50,a:blinkwait700-blinkoff400-blinkon250-Cursor/lCursor,sm:block-blinkwait175-blinkoff150-blinkon175


set foldmethod=indent       " Use indent-based folding
set foldtext=               " Empty fold text (use default)
set foldlevel=99            " Start with folds open
set grepprg=rg\ --vimgrep   " Use ripgrep for :grep
set splitbelow              " Horizontal splits go below
set splitright              " Vertical splits go right
set redrawtime=10000        " Increase redraw time for complex file
set maxmempattern=20000     " Increase max mem pattern for regex
set spelllang=en            " Spell language
set diffopt+=linematch:60   " Improve diff algorithm

" LSP progress redraw (User event from LSP plugins)
augroup LspProgressRedraw
  autocmd!
  autocmd User LspProgress redrawstatus
augroup END

" Plugin manager (vim-plug): install it automatically on first start
let s:plug_path = stdpath('data') . '/site/autoload/plug.vim'
if empty(glob(s:plug_path))
  silent execute '!curl -fLo ' . shellescape(s:plug_path) . ' --create-dirs '
        \ . 'https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'
  autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
endif

call plug#begin(stdpath('data') . '/plugged')
Plug 'junegunn/fzf'
Plug 'junegunn/fzf.vim'
Plug 'jiangmiao/auto-pairs'
Plug 'neovim/nvim-lspconfig'
Plug 'williamboman/mason.nvim'
Plug 'williamboman/mason-lspconfig.nvim'
Plug 'hrsh7th/nvim-cmp'
Plug 'hrsh7th/cmp-nvim-lsp'
Plug 'hrsh7th/cmp-buffer'
Plug 'hrsh7th/cmp-path'
Plug 'hrsh7th/cmp-cmdline'
Plug 'L3MON4D3/LuaSnip'
Plug 'rafamadriz/friendly-snippets'
Plug 'rebelot/kanagawa.nvim'
Plug 'nvim-tree/nvim-tree.lua' 
Plug 'nvim-tree/nvim-web-devicons'
Plug 'stevearc/conform.nvim'
Plug '3rd/image.nvim'
Plug 'mfussenegger/nvim-jdtls'
Plug 'kdheepak/lazygit.nvim'
Plug 'folke/flash.nvim'
Plug 'f-person/git-blame.nvim'
Plug 'lewis6991/gitsigns.nvim'
Plug 'folke/todo-comments.nvim'
Plug 'nvim-treesitter/nvim-treesitter', {'do': ':TSUpdate'}
Plug 'WhoIsSethDaniel/mason-tool-installer.nvim'
Plug 'dart-lang/dart-vim-plugin'
Plug 'nvim-lua/plenary.nvim'
Plug 'stevearc/dressing.nvim'
Plug 'nvim-flutter/flutter-tools.nvim'
Plug 'olimorris/onedarkpro.nvim'
Plug 'ibhagwan/fzf-lua'
call plug#end()

" Delete current buffer (keep window layout)
nnoremap <silent> <leader>bd :bdelete<CR>

" Delete current buffer but keep the split (open previous buffer)
nnoremap <silent> <leader>q :bp\|bd #<CR>

" Force delete (even if modified)
nnoremap <silent> <leader>bD :bdelete!<CR>

" Next / previous buffer
nnoremap <silent> <Tab> :bnext<CR>
nnoremap <silent> <S-Tab> :bprevious<CR>

" Close all buffers except current
nnoremap <silent> <leader>bo :%bd\|e#\|bd #<CR>

" Wipeout buffer (completely remove, not just unload)
nnoremap <silent> <leader>bw :bwipeout<CR>


" FZF layout
"let g:fzf_layout = { 'window': 'enew' }
let g:fzf_layout = { 'down': '50%' }
" Tell FZF to use ripgrep by default (respects .gitignore and skips hidden files)
let $FZF_DEFAULT_COMMAND = 'rg --files --smart-case'
" Custom FZF command to search EVERYTHING (includes hidden and ignored files)
command! -bang -nargs=? -complete=dir AllFiles
  \ call fzf#vim#files(<q-args>, {'source': 'rg --files --hidden --no-ignore --glob ''!.git/*'''}, <bang>0)

" FZF buffer deletion: press Ctrl-D in :Buffers to delete
autocmd FileType fzf tnoremap <buffer> <C-d> <C-\><C-n>:bd #<CR>

" Disable netrw
let g:loaded_netrw = 1
let g:loaded_netrwPlugin = 1

" Tap Tab twice to create a new empty scratch buffer
nnoremap <leader><Tab><Tab> :enew<CR>
" Mappings
nnoremap <leader><leader> :Buffers<CR>

" JDT: Update Config
nnoremap <silent> <leader>jc :JdtUpdateConfig<CR>

" JDT: Wipe Data and Restart
nnoremap <silent> <leader>jw :JdtWipeDataAndRestart<CR>

" JDT: View Bytecode
nnoremap <silent> <leader>je :JdtBytecode<CR>

" setup mapping to call :LazyGit
nnoremap <silent> <leader>gg :LazyGit<CR>

nnoremap <silent> <leader>cs :FzfLua lsp_document_symbols<CR>
nnoremap <silent> <leader>cS :FzfLua lsp_workspace_symbols<CR>

" Clean search (ignores hidden/.gitignore)
nnoremap <leader>/ :Files<CR>

" Deep search (includes hidden/.gitignore) - Map to <leader>a for "All"
nnoremap <leader>a :AllFiles<CR>

" Search outside the project
nnoremap <leader>F :Files <C-r>=getcwd()<CR>/

nnoremap <leader>, :Rg<CR>
nnoremap <leader>e :NvimTreeFindFileToggle<CR>
" Map <leader>| to open a vertical split (use <Bar> to represent literal |)
" Normal mode: open a vertical split
nnoremap <silent> <leader><Bar> :vsplit<CR>

" Terminal mode: leave terminal mode, open a vertical split
tnoremap <silent> <leader><Bar> <C-\><C-n>:vsplit<CR>

" Map <leader>- to open a horizontal split
" Normal mode: open a horizontal split
nnoremap <silent> <leader>- :split<CR>

" Terminal mode: leave terminal mode, open a horizontal split
tnoremap <silent> <leader>- <C-\><C-n>:split<CR>

" Show diagnostics with <leader>d
nnoremap <leader>d :lua vim.diagnostic.open_float()<CR>
" [d → jump to previous diagnostic
nnoremap <silent> [d :lua vim.diagnostic.jump({ count = -1, float = true })<CR>
" ]d → jump to next diagnostic
nnoremap <silent> ]d :lua vim.diagnostic.jump({ count = 1, float = true })<CR>
" Use Ctrl + hjkl for window navigation
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l


" gd → Go to Definition
nnoremap <silent> gd :lua vim.lsp.buf.definition()<CR>

" gD → Go to Declaration (useful in C/C++)
nnoremap <silent> gD :lua vim.lsp.buf.declaration()<CR>

" gr → Go to References (shows where this function/variable is used)
nnoremap <silent> gr :lua vim.lsp.buf.references()<CR>

" K → Hover documentation (press Shift+k to see types/docs)
nnoremap <silent> K :lua vim.lsp.buf.hover()<CR>

" <leader>ca → Code Actions (use this to manually trigger an auto-import!)
nnoremap <silent> <leader>ca :lua vim.lsp.buf.code_action()<CR>

" Format the current file
nnoremap <silent> <leader>f :lua require("conform").format({ async = true, lsp_format = "fallback" })<CR>



" Colorscheme and transparency
" colorscheme kanagawa
silent! colorscheme onedark
"highlight Normal guibg=NONE ctermbg=NONE
"highlight NonText guibg=NONE ctermbg=NONE

" colorscheme Iosvkem
" colorscheme apprentice

"highlight Normal guibg=NONE ctermbg=NONE
"highlight NormalNC guibg=NONE ctermbg=NONE
"highlight NonText guibg=NONE ctermbg=NONE
"highlight SignColumn guibg=NONE ctermbg=NONE
"highlight EndOfBuffer guibg=NONE ctermbg=NONE
"highlight LineNr guibg=NONE ctermbg=NONE
"highlight CursorLineNr guibg=NONE ctermbg=NONE
"highlight FoldColumn guibg=NONE ctermbg=NONE
"highlight Folded guibg=NONE ctermbg=NONE
"highlight StatusLine guibg=NONE ctermbg=NONE
"highlight StatusLineNC guibg=NONE ctermbg=NONE
"highlight TabLine guibg=NONE ctermbg=NONE
"highlight TabLineFill guibg=NONE ctermbg=NONE
"highlight TabLineSel guibg=NONE ctermbg=NONE
"highlight VertSplit guibg=NONE ctermbg=NONE
"highlight WinSeparator guibg=NONE ctermbg=NONE
"
"" Floating windows / popups
"highlight NormalFloat guibg=NONE ctermbg=NONE
"highlight FloatBorder guibg=NONE ctermbg=NONE
"
"" Completion menu
"highlight Pmenu guibg=NONE ctermbg=NONE
"highlight PmenuSel guibg=NONE ctermbg=NONE
"highlight PmenuSbar guibg=NONE ctermbg=NONE
"highlight PmenuThumb guibg=NONE ctermbg=NONE
"
"" Messages / command area
"highlight MsgArea guibg=NONE ctermbg=NONE
"highlight MsgSeparator guibg=NONE ctermbg=NONE
"
"" Search / selection
"highlight Visual guibg=NONE ctermbg=NONE
"highlight Search guibg=NONE ctermbg=NONE
"highlight IncSearch guibg=NONE ctermbg=NONE
"
"" Diff
"highlight DiffAdd guibg=NONE ctermbg=NONE
"highlight DiffChange guibg=NONE ctermbg=NONE
"highlight DiffDelete guibg=NONE ctermbg=NONE
"highlight DiffText guibg=NONE ctermbg=NONE


lua require('plugins')
