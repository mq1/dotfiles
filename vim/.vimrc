vim9script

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
set mouse=a
set termguicolors
set number
set relativenumber
set expandtab
set tabstop=4
set shiftwidth=4
set cursorline
set signcolumn=yes
set ignorecase
set smartcase
set noswapfile
set scrolloff=8
set title
set clipboard=unnamed
set background=dark

# enable persistent undo
const undo_dir = expand('~/.vim/undo')
if !isdirectory(undo_dir)
    mkdir(undo_dir, 'p', 0o700)
endif
&undodir = undo_dir
set undofile

# keybindings
nnoremap <silent> <Leader><Leader> <C-^>
nnoremap <silent> - :Dir<CR>
nnoremap <silent> <Leader>b :FuzzyBuffers<CR>
nnoremap <silent> <Leader>f :FuzzyFiles<CR>
nnoremap <silent> <Leader>g :FuzzyGrep<CR>
nnoremap <silent> <Leader>d :FuzzyLoclist<CR>
nnoremap <silent> <Leader>t :FloatermToggle<CR>
nnoremap <silent> grn :LspRename<CR>
nnoremap <silent> gd :LspGotoDefinition<CR>

packadd matchit # better % jumping
packadd comment # gc / gcc commenting

# plugins
plug#begin()
    Plug 'tpope/vim-sensible'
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
