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

" bootstrap vim-plug
let s:plug_path = expand('~/.vim/autoload/plug.vim')
if !filereadable(s:plug_path)
    silent execute '!curl -fLo ' . shellescape(s:plug_path) . ' --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'
    autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
endif

" plugins
call plug#begin()
    Plug 'sainnhe/gruvbox-material'
    Plug 'itchyny/lightline.vim'
    Plug 'vim-fuzzbox/fuzzbox.vim'
    Plug 'LunarWatcher/auto-pairs'
    Plug 'airblade/vim-gitgutter'
    Plug 'yegappan/lsp'
call plug#end()

" colors & theme
set termguicolors background=dark
let g:gruvbox_material_better_performance = 1
silent! colorscheme gruvbox-material
let g:lightline = { 'colorscheme': 'gruvbox_material' }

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
nnoremap <Leader>t <Cmd>botright terminal<CR>
tnoremap <Esc><Esc> <C-\><C-n>
nnoremap grn <Cmd>LspRename<CR>
nnoremap gd <Cmd>LspGotoDefinition<CR>

" autocommands
augroup vimrc
    autocmd!

    " reload externally modified files
    autocmd FocusGained,BufEnter,CursorHold * if getcmdwintype() == '' | silent! checktime | endif

    " lsp
    autocmd User LspSetup call LspOptionsSet(#{
        \ ignoreMissingServer: v:true,
        \ semanticHighlight: v:true,
        \ showInlayHints: v:true,
        \ showDiagWithVirtualText: v:true,
        \ diagVirtualTextAlign: 'after',
        \ autoPopulateDiags: v:true,
        \ completionMatcher: 'fuzzy',
    \ })

    autocmd User LspSetup call LspAddServer([
        \ #{
            \ name: 'rust_analyzer',
            \ filetype: ['rust'],
            \ path: 'rust-analyzer',
            \ syncInit: v:true,
        \ },
        \ #{
            \ name: 'slint-lsp',
            \ filetype: ['slint'],
            \ path: 'slint-lsp',
        \ }
    \ ])

    autocmd BufWritePre *.rs,*.slint silent! LspFormat
augroup END
