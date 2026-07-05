let mapleader = " "        " Leader key (space) 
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

" Case-insensitive search unless uppercase used
set ignorecase
set smartcase

set nohlsearch              " Do not highlight search results after search
set incsearch               " Show matches as you type
syntax on                   " Enable syntax highlighting
set termguicolors           " Enable true color support
set signcolumn=yes          " Always show sign column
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
set undodir=~/.vim/undodir  " Directory for undo files (ensure this exists)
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
set modifiable              " Allow buffer modifications
set encoding=UTF-8          " Set file encoding

" GUI cursor shape settings
set guicursor=n-v-c:block,i-ci-ve:ver25,r-cr:hor20,o:hor50,a:blinkwait700-blinkoff400-blinkon250-Cursor/lCursor,sm:block-blinkwait175-blinkoff150-blinkon175


set foldmethod=indent       " Use indent-based folding
set foldtext=               " Empty fold text (use default)
set foldexpr=nvim_treesitter#foldexpr() " Use treesitter foldexpr (requires treesitter plugin)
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

" Plugin manager (vim-plug) start
call plug#begin('~/.local/share/nvim/plugged')
Plug 'junegunn/fzf'
Plug 'junegunn/fzf.vim'
Plug 'jiangmiao/auto-pairs'
Plug 'neovim/nvim-lspconfig'
Plug 'williamboman/mason.nvim'
Plug 'williamboman/mason-lspconfig.nvim'
Plug 'hrsh7th/nvim-cmp'
Plug 'hrsh7th/cmp-nvim-lsp'
Plug 'L3MON4D3/LuaSnip'
Plug 'rafamadriz/friendly-snippets'
Plug 'rebelot/kanagawa.nvim'
Plug 'nvim-tree/nvim-tree.lua' 
Plug 'nvim-tree/nvim-web-devicons'
Plug 'stevearc/conform.nvim'
Plug '3rd/image.nvim'
call plug#end()


" FZF layout
"let g:fzf_layout = { 'window': 'enew' }
let g:fzf_layout = { 'down': '50%' }
" Tell FZF to use ripgrep by default (respects .gitignore and skips hidden files)
let $FZF_DEFAULT_COMMAND = 'rg --files --smart-case'
" Custom FZF command to search EVERYTHING (includes hidden and ignored files)
command! -bang -nargs=? -complete=dir AllFiles
  \ call fzf#vim#files(<q-args>, {'source': 'rg --files --hidden --no-ignore --glob "!.git/*"'}, <bang>0)

" Netrw tweaks
let g:netrw_banner = 0
let g:netrw_liststyle = 3
let g:netrw_browse_split = 0
let g:netrw_altv = 1
let g:netrw_keepdir = 0
let g:netrw_localcopydircmd = 'cp -r'
let g:loaded_netrw = 1
let g:loaded_netrwPlugin = 1



" Mappings
nnoremap <leader><leader> :Buffers<CR>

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
" d → jump to previous diagnostic
nnoremap [d :lua vim.diagnostic.goto_prev()<CR>
" ]d → jump to next diagnostic
nnoremap ]d :lua vim.diagnostic.goto_next()<CR>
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
colorscheme kanagawa
highlight Normal guibg=NONE ctermbg=NONE
highlight NonText guibg=NONE ctermbg=NONE

" TODO: Move complex plugin/LSP/cmp config into lua/*.lua and require() them from init.vim for clarity and speed.
lua << EOF
require("nvim-tree").setup({
  sort = {
    sorter = "case_sensitive",
  },
  view = {
    width = 30,
  },
  renderer = {
    group_empty = true,
  },
  filters = {
    dotfiles = true,
  },
})
EOF

lua << EOF
require("mason").setup()
require("mason-lspconfig").setup {
    ensure_installed = { 
        "clangd",
        "ts_ls",
        "intelephense",
        -- "jdtls",
        -- "spring_boot"
    },
}

-- Get the capabilities from cmp to enable auto-imports
local capabilities = require('cmp_nvim_lsp').default_capabilities()

-- Configure and enable clangd
vim.lsp.config("clangd", {
    capabilities = capabilities,
})
vim.lsp.enable("clangd")

-- Configure and enable intelephense for PHP
vim.lsp.config("intelephense", {
    capabilities = capabilities,
})
vim.lsp.enable("intelephense")

-- Configure and enable ts_ls (TypeScript/React)
vim.lsp.config("ts_ls", {
    capabilities = capabilities,
    -- Note: In Neovim 0.11+, nvim-lspconfig already provides the default cmd, 
    -- filetypes, and root_dir for ts_ls automatically. You only need to define 
    -- them here if you want to override the defaults, but I've kept your custom 
    -- setup just in case you prefer it explicit!
    cmd = { 
        "typescript-language-server", 
        "--stdio"
    },
    filetypes = { 
        "javascript",
        "javascriptreact",
        "typescript",
        "typescriptreact"
    },
    root_dir = vim.fs.root(0, {
        "package.json",
        "tsconfig.json",
        ".git"
    }),
})
vim.lsp.enable("ts_ls")

-- Configure and enable Java (JDTLS)
vim.lsp.config("jdtls", {
    capabilities = capabilities,
    -- Use the system-wide jdtls command
    cmd = { "/home/linuxbrew/.linuxbrew/bin/jdtls" },
})
vim.lsp.enable("jdtls")

-- Configure and enable Spring Boot Tools
vim.lsp.config("spring_boot", {
    capabilities = capabilities,
    -- Point to the binary Mason downloaded
    cmd = { vim.fn.expand("~/.local/share/nvim/mason/bin/html-languageserver-javalang") },
    -- Alternatively, depending on the mason version, the entry script might be:
    -- cmd = { vim.fn.expand("~/.local/share/nvim/mason/bin/spring-boot-ls") },
    filetypes = { "java", "yaml", "properties" },
})
vim.lsp.enable("spring_boot")
EOF

lua <<EOF
  -- Set up nvim-cmp.
  local cmp = require'cmp'

  cmp.setup({
    snippet = {
      -- REQUIRED - you must specify a snippet engine
      expand = function(args)
        vim.fn["vsnip#anonymous"](args.body) -- For `vsnip` users.
        require('luasnip').lsp_expand(args.body) -- For `luasnip` users.
        -- require('snippy').expand_snippet(args.body) -- For `snippy` users.
        -- vim.fn["UltiSnips#Anon"](args.body) -- For `ultisnips` users.
        vim.snippet.expand(args.body) -- For native neovim snippets (Neovim v0.10+)

        -- For `mini.snippets` users:
        -- local insert = MiniSnippets.config.expand.insert or MiniSnippets.default_insert
        -- insert({ body = args.body }) -- Insert at cursor
        -- cmp.resubscribe({ "TextChangedI", "TextChangedP" })
        -- require("cmp.config").set_onetime({ sources = {} })
      end,
    },
    window = {
      completion = cmp.config.window.bordered(),
      documentation = cmp.config.window.bordered(),
    },
    mapping = cmp.mapping.preset.insert({
      ['<C-b>'] = cmp.mapping.scroll_docs(-4),
      ['<C-f>'] = cmp.mapping.scroll_docs(4),
      ['<C-Space>'] = cmp.mapping.complete(),
      ['<C-e>'] = cmp.mapping.abort(),
      ['<CR>'] = cmp.mapping.confirm({ select = true }), -- Accept currently selected item. Set `select` to `false` to only confirm explicitly selected items.
    }),
    sources = cmp.config.sources({
      { name = 'nvim_lsp' },
      { name = 'vsnip' }, -- For vsnip users.
      { name = 'luasnip' }, -- For luasnip users.
      -- { name = 'ultisnips' }, -- For ultisnips users.
      -- { name = 'snippy' }, -- For snippy users.
    }, {
      { name = 'buffer' },
    })
  })

  -- To use git you need to install the plugin petertriho/cmp-git and uncomment lines below
  -- Set configuration for specific filetype.
  --[[ cmp.setup.filetype('gitcommit', {
    sources = cmp.config.sources({
      { name = 'git' },
    }, {
      { name = 'buffer' },
    })
 })
 require("cmp_git").setup() ]]--

  -- Use buffer source for `/` and `?` (if you enabled `native_menu`, this won't work anymore).
  cmp.setup.cmdline({ '/', '?' }, {
    mapping = cmp.mapping.preset.cmdline(),
    sources = {
      { name = 'buffer' }
    }
  })

  -- Use cmdline & path source for ':' (if you enabled `native_menu`, this won't work anymore).
  cmp.setup.cmdline(':', {
    mapping = cmp.mapping.preset.cmdline(),
    sources = cmp.config.sources({
      { name = 'path' }
    }, {
      { name = 'cmdline' }
    }),
    matching = { disallow_symbol_nonprefix_matching = false }
  })

  -- Set up lspconfig.
  local capabilities = require('cmp_nvim_lsp').default_capabilities()
  -- Replace <YOUR_LSP_SERVER> with each lsp server you've enabled.
  --[[ vim.lsp.config('<YOUR_LSP_SERVER>', {
    capabilities = capabilities
  })
  vim.lsp.enable('<YOUR_LSP_SERVER>')]]--
EOF

lua << EOF
local cmp = require'cmp'
cmp.setup {
  snippet = {
    expand = function(args)
      require'luasnip'.lsp_expand(args.body)
    end,
  },
  sources = {
    { name = 'nvim_lsp' },
    { name = 'luasnip' },
  },
}
EOF

lua << EOF
require("conform").setup({
  -- Define the formatters for your languages
  formatters_by_ft = {
    javascript = { "prettier" },
    typescript = { "prettier" },
    javascriptreact = { "prettier" },
    typescriptreact = { "prettier" },
    c = { "clang-format" },
    cpp = { "clang-format" },
    php = { "pint" },
    java = { "google-java-format" },
  },
  
  -- OPTIONAL: Uncomment the lines below if you want Neovim to automatically format every time you save a file!
  -- format_on_save = {
  --   timeout_ms = 500,
  --   lsp_format = "fallback",
  -- },
})
EOF

lua << EOF
require("image").setup({
  backend = "ueberzug", -- kitty Change to "ueberzug" or "sixel" if you don't use Kitty/WezTerm
  integrations = {
    markdown = {
      enabled = true,
      clear_in_insert_mode = false,
      download_remote_images = true,
      only_render_image_at_cursor = false,
      filetypes = { "markdown", "vimwiki" }, -- Renders markdown images inline!
    },
    html = {
      enabled = false,
    },
    css = {
      enabled = false,
    },
  },
  max_width = nil,
  max_height = nil,
  max_width_window_percentage = nil,
  max_height_window_percentage = 50,
  window_overlap_clear_enabled = false, -- Toggles clearing images when windows overlap
  window_overlap_clear_ft_ignore = { "cmp_menu", "cmp_docs", "" },
})
EOF
