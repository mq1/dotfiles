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
set encoding=utf-8
set termguicolors background=dark # colors
set laststatus=2 number relativenumber cursorline signcolumn=yes showcmd title # ui
set clipboard=unnamed,unnamedplus # sync to system clipboard
set expandtab tabstop=4 softtabstop=4 shiftwidth=4 autoindent # indentation
set ignorecase smartcase incsearch hlsearch # search
set completeopt=menuone,noselect,popup,fuzzy # completion
set wildoptions=pum,fuzzy # command completion
set updatetime=300 # more rensponsive git-gutter
set hidden # switch buffers without saving
set autoread # reload files automatically
set splitright splitbelow # open splits in the right position

# persistent undo
const undo_dir = expand('~/.vim/undo')
mkdir(undo_dir, 'p', 0o700)
&undodir = undo_dir
set undofile noswapfile

# keybindings
nnoremap <Leader><Leader> <C-^>
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l
nnoremap - :Dir<CR>
nnoremap <Leader>b :FuzzyBuffers<CR>
nnoremap <Leader>f :FuzzyFiles<CR>
nnoremap <Leader>g :FuzzyGrep<CR>
nnoremap <Leader>d :FuzzyLoclist<CR>
nnoremap <Leader>t :FloatermToggle<CR>
nnoremap grn :LspRename<CR>
nnoremap gd :LspGotoDefinition<CR>

# built-in plugins
packadd! comment # gc / gcc to toggle comments
packadd! hlyank # briefly highlight yanked text
packadd! matchit # smarter % jumping

# plugins
plug#begin()
    Plug 'sainnhe/gruvbox-material'
    Plug 'itchyny/lightline.vim'
    Plug 'lambdalisue/vim-nerdfont'
    Plug 'vim-fuzzbox/fuzzbox.vim'
    Plug 'Yggdroot/indentLine'
    Plug 'habamax/vim-dir'
    Plug 'voldikss/vim-floaterm'
    Plug 'yegappan/lsp'
    Plug 'LunarWatcher/auto-pairs'
    Plug 'airblade/vim-gitgutter'
plug#end()

# colorscheme
g:gruvbox_material_better_performance = 1
colorscheme gruvbox-material

# statusline
g:lightline = { colorscheme: 'gruvbox_material' }
set noshowmode

# fuzzy finder
g:fuzzbox_mappings = 0

# lsp
var lsp_opts = {
    showInlayHints: true,
    showDiagWithVirtualText: true,
    diagVirtualTextAlign: 'after',
    autoPopulateDiags: true,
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
