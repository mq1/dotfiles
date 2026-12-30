vim9script

# load reasonable defaults
unlet! g:skip_defaults_vim
source $VIMRUNTIME/defaults.vim

# set up plugin manager
const plug_file = expand('~/.vim/autoload/plug.vim')
if !filereadable(plug_file)
    system('curl -fLo ' .. shellescape(plug_file) .. ' --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim')
    autocmd VimEnter * ++once PlugInstall --sync | source $MYVIMRC
endif

# globals
g:mapleader = ' '
g:loaded_netrw = 1
g:loaded_netrwPlugin = 1

# options
set termguicolors background=dark # colors
set laststatus=2 number relativenumber cursorline signcolumn=yes title # ui
set expandtab tabstop=4 softtabstop=4 shiftwidth=4 autoindent # indentation
set ignorecase smartcase hlsearch # search
set updatetime=300 # more responsive git-gutter
set hidden # switch buffers without saving
set splitright splitbelow # open splits in the right position

# indent guides
def SetGuides()
    &l:listchars = 'tab:│ ,trail:·,leadmultispace:│' .. repeat(' ', shiftwidth() - 1)
    setlocal list
enddef
augroup IndentGuides
    autocmd!
    autocmd BufWinEnter * SetGuides()
    autocmd OptionSet shiftwidth,tabstop SetGuides()
augroup END

# reload files automatically
set autoread updatetime=1000
augroup AutoReload
    autocmd!
    autocmd FocusGained,BufEnter,CursorHold,CursorHoldI * silent! checktime
augroup END

# sync to system clipboard
if has('unnamedplus')
    set clipboard=unnamedplus
else
    set clipboard=unnamed
endif

# persistent undo
const undo_dir = expand('~/.vim/undo')
mkdir(undo_dir, 'p', 0o700)
&undodir = undo_dir
set undofile

# swapfile
const swap_dir = expand('~/.vim/swap')
mkdir(swap_dir, 'p', 0o700)
&directory = swap_dir .. '//'

# keybindings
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

# built-in plugins
packadd! nohlsearch # automatically clear search highlights
packadd! comment # gc / gcc to toggle comments
packadd! hlyank # briefly highlight yanked text
packadd! matchit # smarter % jumping
packadd! editorconfig

# plugins
plug#begin()
    Plug 'sainnhe/gruvbox-material'
    Plug 'itchyny/lightline.vim'
    Plug 'lambdalisue/vim-nerdfont'
    Plug 'vim-fuzzbox/fuzzbox.vim'
    Plug 'habamax/vim-dir'
    Plug 'voldikss/vim-floaterm'
    Plug 'yegappan/lsp'
    Plug 'LunarWatcher/auto-pairs'
    Plug 'airblade/vim-gitgutter'
plug#end()

# colorscheme
g:gruvbox_material_better_performance = 1
silent! colorscheme gruvbox-material

# statusline
g:lightline = { colorscheme: 'gruvbox_material' }
set noshowmode

# fuzzy finder
g:fuzzbox_mappings = 0

# lsp
var lsp_opts = {
    autoHighlightDiags: true,
    showInlayHints: true,
    showDiagWithVirtualText: true,
    diagVirtualTextAlign: 'after',
    autoPopulateDiags: true,
    completionMatcher: 'fuzzy',
    incrementalSync: true,
}

var lsp_servers = [
    {
        name: 'rust_glancer',
        filetype: ['rust'],
        path: exepath('rust-glancer'),
        args: ['lsp'],
        syncInit: true,
        initializationOptions: {
            diagnostics: {
                onStartup: true,
                onSave: true,
                command: 'check',
                cargoArguments: ['--workspace'],
            }
        }
    },
]

augroup LspConfig
    autocmd!
    autocmd User LspSetup g:LspOptionsSet(lsp_opts)
    autocmd User LspSetup g:LspAddServer(lsp_servers)
augroup END
