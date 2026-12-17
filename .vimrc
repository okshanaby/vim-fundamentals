" Scrolling and line numbers
set scrolloff=12
set number
set relativenumber

" Tabs and indentation
set tabstop=4 softtabstop=4
set shiftwidth=4
set expandtab
set smartindent

" Every yank, delete, paste goes to the system clipboard
set clipboard=unnamedplus

" Plugins
call plug#begin('~/.vim/plugged')

" List your plugins here
Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'junegunn/fzf.vim'
Plug 'sainnhe/everforest'

Plug '~/Projects/plugin/my-first-vim-plugin'

call plug#end()

" Setting color scheme (must come after plug#end)
" Important!!
if has('termguicolors')
  set termguicolors
endif

" Detect Noctalia's dark/light state via gsettings
let s:sys_theme = system('gsettings get org.gnome.desktop.interface color-scheme')
if s:sys_theme =~# 'prefer-light'
  set background=light
else
    set background=dark
endif

" Set contrast.
" This configuration option should be placed before `colorscheme everforest`.
" Available values: 'hard', 'medium'(default), 'soft'
let g:everforest_background = 'soft'

" For better performance
let g:everforest_better_performance = 1

colorscheme everforest

" Custom Keybindings
let mapleader = " "

" Opening vertcal file explore
nnoremap <leader>pv :Vex<CR>

" Saving changes
nnoremap <leader>w :w<CR>

" Quiting buffer/exiting vim
nnoremap <leader>q :q<CR>
" nnoremap <leader>qq :q!<CR>

" Opening fuzzy find
nnoremap <leader>f :Files<CR>
nnoremap <leader>gf :GFiles<CR>

" Escaping to normal mode on insert mode
" inoremap <leader>e <esc>
" vnoremap <leader>e <esc>

" Reloading source/vim config
nnoremap <Leader><CR> :so ~/.vimrc<CR>

" Closing all opened window buffers
nnoremap <leader>o <C-w>o

" Navigating throw windows
nnoremap <leader>l <C-w>l
nnoremap <leader>h <C-w>h
nnoremap <leader>j <C-w>j
nnoremap <leader>k <C-w>k

" I don't know if I love these remaps yet.  I am considering doing
nnoremap <C-k> :cnext<CR>
nnoremap <C-j> :cprev<CR>
nnoremap <C-E> :copen<CR>

" Grep search
nnoremap <leader>s :grep 

" Move the selected/highlighted line up/down
vnoremap J :m '>+1<CR>gv=gv
vnoremap K :m '<-2<CR>gv=gv



