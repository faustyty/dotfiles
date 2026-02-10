" ============================================
" Minimal Neovim Config
" ============================================

" Basic Settings
set number relativenumber       " Line numbers
set mouse=a                     " Enable mouse
set clipboard=unnamedplus       " System clipboard
set expandtab                   " Spaces instead of tabs
set tabstop=2 shiftwidth=2      " 2 space indentation
set ignorecase smartcase        " Smart search
set splitright splitbelow       " Split directions
set termguicolors              " True color support
syntax on

" Plugin Manager - vim-plug
call plug#begin('~/.local/share/nvim/plugged')

" Essential plugins only
Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'junegunn/fzf.vim'
Plug 'tpope/vim-fugitive'       " Git integration
Plug 'tpope/vim-commentary'     " Easy commenting (gcc)
Plug 'airblade/vim-gitgutter'   " Git diff in gutter

call plug#end()

" Leader key
let mapleader = " "

" Key Mappings
nnoremap <leader>f :Files<CR>
nnoremap <leader>g :Rg<CR>
nnoremap <leader>b :Buffers<CR>
nnoremap <leader>w :w<CR>
nnoremap <leader>q :q<CR>

" Split navigation
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l
