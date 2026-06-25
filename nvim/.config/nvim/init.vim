" Indentation
set expandtab      " convert tabs to spaces
set shiftwidth=4   " number of spaces to use for each indent
set tabstop=4      " how many spaces a tab counts for
set smartindent    " auto-indent new lines
set number         " show absolute line numbers
set relativenumber " show relative numbers (optional but very useful)
set nowrap


call plug#begin('~/.local/share/nvim/plugged')

Plug 'jiangmiao/auto-pairs'
call plug#end()
