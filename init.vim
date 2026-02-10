" ============================================
" Minimal Neovim Config - Eye-Friendly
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

"nvim ~/Coding_Env/dotfiles/init.vim Plugin Manager - vim-plug
call plug#begin('~/.local/share/nvim/plugged')

" Essential plugins
Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'junegunn/fzf.vim'
Plug 'tpope/vim-fugitive'       " Git integration
Plug 'tpope/vim-commentary'     " Easy commenting (gcc)
Plug 'airblade/vim-gitgutter'   " Git diff in gutter

" Eye-friendly dark theme
Plug 'sainnhe/everforest'
call plug#end()

" Forest green and marine blue theme
set background=dark
let g:everforest_background = 'hard'
let g:everforest_better_performance = 1
let g:everforest_enable_italic = 0
colorscheme everforest
" Pastel green and blue highlights
highlight Comment guifg=#A8CC8C
highlight String guifg=#B8D99B
highlight Function guifg=#7FB4D4
highlight Keyword guifg=#8CB4E3
highlight Identifier guifg=#9DD6A8
highlight Type guifg=#7FB4D4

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
