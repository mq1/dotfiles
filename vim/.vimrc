vim9script

# load reasonable defaults
unlet! g:skip_defaults_vim
source $VIMRUNTIME/defaults.vim

# bootstrap vim-plug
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
set laststatus=2 noshowmode number relativenumber cursorline signcolumn=yes title # ui
set expandtab tabstop=4 softtabstop=4 shiftwidth=4 autoindent # indentation
set ignorecase smartcase hlsearch # search
set updatetime=300 # more responsive git-gutter
set hidden autoread # buffers and files
set splitright splitbelow # open splits in the right position
&clipboard = has('unnamedplus') ? 'unnamedplus' : 'unnamed'

# set up undofiles
mkdir(expand('~/.vim/undo'), 'p', 0o700)
set undofile undodir=~/.vim/undo

# set up swap directory
mkdir(expand('~/.vim/swap'), 'p', 0o700)
set directory=~/.vim/swap//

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

# built-in packages
packadd! nohlsearch # auto-clear search highlights after updatetime / InsertEnter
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

# plugin settings
g:gruvbox_material_better_performance = 1
silent! colorscheme gruvbox-material
g:lightline = { colorscheme: 'gruvbox_material' }
g:fuzzbox_mappings = 0

# autocommands
def SetGuides()
    &l:listchars = 'tab:│ ,trail:·,leadmultispace:│' .. repeat(' ', max([0, shiftwidth() - 1]))
    setlocal list
enddef

const lsp_opts = {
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

augroup vimrc
    autocmd!
    autocmd BufWinEnter * SetGuides()
    autocmd OptionSet shiftwidth,tabstop SetGuides()
    autocmd FocusGained,BufEnter,CursorHold,CursorHoldI * silent! checktime
    autocmd User LspSetup g:LspOptionsSet(lsp_opts)
    autocmd User LspSetup g:LspAddServer(lsp_servers)
augroup END

