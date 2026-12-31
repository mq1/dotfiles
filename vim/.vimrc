set encoding=utf-8
filetype plugin indent on
syntax enable

" globals
let g:mapleader = ' '
let g:maplocalleader = ' '
let g:netrw_banner = 0

" set up minpac
let s:minpac_dir = expand('~/.vim/pack/minpac/opt/minpac')
if !isdirectory(s:minpac_dir)
    silent execute '!git clone https://github.com/k-takata/minpac.git ' . shellescape(s:minpac_dir)
endif

" built-in packages
packadd! comment
packadd! hlyank
packadd! matchit

" plugins
function! PackInit() abort
    packadd minpac

    call minpac#init()
    call minpac#add('k-takata/minpac', {'type': 'opt'})

    call minpac#add('sainnhe/gruvbox-material')
    call minpac#add('itchyny/lightline.vim')
    call minpac#add('vim-fuzzbox/fuzzbox.vim')
    call minpac#add('LunarWatcher/auto-pairs')
    call minpac#add('airblade/vim-gitgutter')
    call minpac#add('itchyny/vim-gitbranch')
endfunction

" minpac commands
command! PackUpdate source $MYVIMRC | call PackInit() | call minpac#update()
command! PackClean source $MYVIMRC | call PackInit() | call minpac#clean()
command! PackStatus packadd minpac | call minpac#status()

" colors & theme
set termguicolors background=dark
let g:gruvbox_material_better_performance = 1
silent! colorscheme gruvbox-material

" ui
set number relativenumber
set cursorline signcolumn=yes title
set laststatus=2 noshowmode showcmd
set list listchars=tab:│\ ,leadmultispace:│\ \ \ ,trail:·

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
set clipboard=unnamed,unnamedplus
set timeoutlen=500 ttimeout ttimeoutlen=10
set keyprotocol=
let &term = &term " prevent terminal keyprotocol sequences from clashing with <Esc>

" plugin settings
let g:fuzzbox_mappings = 0
let g:lightline = {
    \ 'colorscheme': 'gruvbox_material',
    \ 'active': {
        \ 'left': [ [ 'mode', 'paste' ], [ 'gitbranch', 'readonly', 'filename', 'modified' ] ]
    \ },
    \ 'component_function': {
        \ 'gitbranch': 'gitbranch#name'
    \ },
\ }

" keybindings
nnoremap <silent> <Esc> <Cmd>nohlsearch<CR>
nnoremap <Leader><Leader> <C-^>
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l
nnoremap - <Cmd>Explore<CR>
nnoremap <Leader>b <Cmd>FuzzyBuffers<CR>
nnoremap <Leader>f <Cmd>FuzzyFiles<CR>
nnoremap <Leader>g <Cmd>FuzzyGrep<CR>

