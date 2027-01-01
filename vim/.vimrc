set encoding=utf-8
filetype plugin indent on
syntax enable

" globals
let g:mapleader = ' '
let g:maplocalleader = ' '
let g:netrw_banner = 0

" built-in packages
silent! packadd! comment
silent! packadd! hlyank
silent! packadd! matchit
silent! packadd! editorconfig

" colors & theme
set termguicolors background=dark
colorscheme retrobox
hi Normal ctermbg=NONE guibg=NONE

" ui
set number relativenumber
set cursorline signcolumn=yes title
set laststatus=2 showcmd
set belloff=all
set list listchars=tab:»\ ,trail:·,nbsp:␣

" editing & indentation
set expandtab tabstop=4 softtabstop=4 shiftwidth=4 autoindent
set backspace=indent,eol,start
set wrap linebreak
set scrolloff=8 sidescrolloff=8 smoothscroll

" search
set ignorecase smartcase incsearch hlsearch

" buffers, files & undo
set noswapfile hidden autoread
set updatetime=300
let s:undo_dir = expand('~/.vim/undo')
if !isdirectory(s:undo_dir)
    call mkdir(s:undo_dir, 'p', 0700)
endif
let &undodir = s:undo_dir
set undofile

" input & splits
set splitright splitbelow
set mouse=a
set clipboard^=unnamed,unnamedplus
set timeoutlen=500 ttimeout ttimeoutlen=10

" prevent terminal keyprotocol sequences from clashing with <Esc>
set keyprotocol=
let &term = &term

" keybindings
nnoremap <silent> <Esc> <Cmd>nohlsearch<CR>
nnoremap <Leader><Leader> <C-^>
nnoremap - <Cmd>Explore<CR>
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l

