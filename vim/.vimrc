set nocompatible
filetype plugin indent on
syntax enable

" globals
let mapleader = ' '
let maplocalleader = ' '

" built-in packages
packadd! comment
packadd! hlyank
packadd! matchit
packadd! editorconfig

" bootstrap vim-plug
if empty(glob('~/.vim/autoload/plug.vim'))
    silent !curl -fLo ~/.vim/autoload/plug.vim --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
    autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
endif

" plugins
call plug#begin()
    Plug 'sainnhe/gruvbox-material'
    Plug 'itchyny/lightline.vim'
    Plug 'lambdalisue/vim-nerdfont'
    Plug 'vim-fuzzbox/fuzzbox.vim'
    Plug 'habamax/vim-dir'
    Plug 'voldikss/vim-floaterm'
    Plug 'yegappan/lsp'
    Plug 'LunarWatcher/auto-pairs'
    Plug 'airblade/vim-gitgutter'
    Plug 'Yggdroot/indentLine'
call plug#end()

" options
set encoding=utf-8
set keyprotocol=
let &term = &term " fix for nohlsearch
set termguicolors background=dark " colors
set number relativenumber " hybrid line numbers
set laststatus=2 noshowmode showcmd " statusline and cmdline
set cursorline signcolumn=yes title " ui
set expandtab tabstop=4 softtabstop=4 shiftwidth=4 autoindent " indentation
set ignorecase smartcase incsearch hlsearch " search
set updatetime=250 " faster gitgutter & LSP diagnostics
set noswapfile hidden autoread " buffers and files
set splitright splitbelow " open splits in the right position
set mouse=a " enable mouse
set clipboard^=unnamed,unnamedplus " sync with system clipboard
set backspace=indent,eol,start " normal backspace behavior
set timeoutlen=500 " leader key timeout
set ttimeout ttimeoutlen=10 " eliminate Esc delay in terminal
set scrolloff=8 sidescrolloff=8 " context lines around cursor
set smoothscroll " smooth screen-line scrolling

" set up undofiles
call mkdir(expand('~/.vim/undo'), 'p', 0700)
set undofile undodir=~/.vim/undo

" keybindings
nnoremap <silent> <Esc> <Cmd>nohlsearch<CR>
nnoremap <Leader><Leader> <C-^>
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l
nnoremap - <Cmd>Dir<CR>
nnoremap <Leader>b <Cmd>FuzzyBuffers<CR>
nnoremap <Leader>f <Cmd>FuzzyFiles<CR>
nnoremap <Leader>g <Cmd>FuzzyGrep<CR>
nnoremap <Leader>d <Cmd>FuzzyLoclist<CR>
nnoremap <Leader>t <Cmd>FloatermToggle<CR>
tnoremap <Esc><Esc> <C-\><C-n>
nnoremap grn <Cmd>LspRename<CR>
nnoremap gd <Cmd>LspGotoDefinition<CR>

" plugin settings
let g:gruvbox_material_better_performance = 1
silent! colorscheme gruvbox-material
let g:lightline = { 'colorscheme': 'gruvbox_material' }
let g:fuzzbox_mappings = 0
let g:indentLine_char = '│'

" autocommands
augroup vimrc
    autocmd!

    " trigger reload on file change
    autocmd FocusGained,BufEnter,CursorHold,CursorHoldI * silent! checktime

    autocmd User LspSetup call LspOptionsSet(#{
        \ autoHighlightDiags: v:true,
        \ showInlayHints: v:true,
        \ showDiagWithVirtualText: v:true,
        \ diagVirtualTextAlign: 'after',
        \ autoPopulateDiags: v:true,
        \ completionMatcher: 'fuzzy',
        \ incrementalSync: v:true,
    \ })

    autocmd User LspSetup call LspAddServer([
        \ #{
            \ name: 'rust_glancer',
            \ filetype: ['rust'],
            \ path: exepath('rust-glancer'),
            \ args: ['lsp'],
            \ syncInit: v:true,
            \ initializationOptions: #{
                \ diagnostics: #{
                    \ onStartup: v:true,
                    \ onSave: v:true,
                    \ command: 'check',
                    \ cargoArguments: ['--workspace'],
                \ }
            \ }
        \ }
    \ ])
augroup END
