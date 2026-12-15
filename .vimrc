" Scrolling and line numbers
set scrolloff=12
set number
set relativenumber

" Tabs and indentation
set tabstop=4 softtabstop=4
set shiftwidth=4
set expandtab
set smartindent

" Setting color scheme
colorscheme desert

" Custom Keybindings
let mapleader = " "

nnoremap <leader>pv :Vex<CR>
nnoremap <leader>s :w<CR>
nnoremap <leader>q :q<CR>
nnoremap <Leader><CR> :so ~/.vimrc<CR>
