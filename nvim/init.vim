" Neovim configuration. The legacy Vim configuration is intentionally kept
" separate so other machines can migrate independently.

call plug#begin(stdpath('data') . '/plugged')
Plug 'ntpeters/vim-better-whitespace'
Plug 'wincent/command-t', { 'branch': 'release', 'do': 'distrobox enter dev -- make' }
Plug 'iloginow/vim-stylus'
Plug 'mustache/vim-mustache-handlebars'
call plug#end()

let mapleader=","

" %% will insert the current file's directory
cnoremap %% <C-R>=expand('%:h').'/'<cr>

" ,, will switch between two files
nnoremap <leader><leader> <c-^>

" ,l will toggle `set list` (show invisibles)
nnoremap <leader>l :set list!<cr>

" ,t opens Command-T's file finder.
nnoremap <leader>t <Plug>(CommandT)

" Left/right arrow keys move lines or selections around.
nnoremap <Left> <<
nnoremap <Right> >>
vnoremap <Left> <gv
vnoremap <Right> >gv

" Up/down arrow keys move among visible lines instead of actual lines.
nnoremap <silent> <Up> gk
nnoremap <silent> <Down> gj
inoremap <silent> <Up> <C-o>gk
inoremap <silent> <Down> <C-o>gj

set background=dark
set expandtab
set tabstop=4
set shiftwidth=4

" Always show the status bar.
set laststatus=2
set showmatch
set incsearch
set ignorecase smartcase
set cursorline
set cmdheight=2

set number
set numberwidth=5
set showtabline=2
set shell=bash
set scrolloff=3
set colorcolumn=80,120
set backspace=indent,eol,start
set wildmode=longest,list
set wildmenu

set winwidth=84
set winheight=5
set winminheight=5
set winheight=999

set statusline=%<%f\ (%{&ft})\ %-4(%m%)%=%-19(%3l,%02c%03V%)
highlight User1 term=inverse,bold cterm=inverse,bold ctermfg=red

" CoffeeScript: indent with 2 spaces.
autocmd BufNewFile,BufReadPost *.coffee,Cakefile setlocal shiftwidth=2 tabstop=2 expandtab

" docker-compose.yml: indent with 2 spaces.
autocmd BufNewFile,BufReadPost docker-compose.yml setlocal shiftwidth=2 tabstop=2 expandtab

" THPL files use Perl syntax and filetype behavior.
autocmd BufNewFile,BufReadPost *.thpl setfiletype perl

set wildignore+=.git,node_modules

lua << EOF
local commandt_ok, commandt = pcall(require, 'wincent.commandt')
if commandt_ok then
  commandt.setup({
    match_listing = {
      icons = false,
    },
    scanners = {
      fd = { max_files = 40000 },
      file = { max_files = 40000 },
      find = { max_files = 40000 },
      git = { max_files = 40000 },
      rg = { max_files = 40000 },
    },
  })
end
EOF

" :ScratchBuffer makes the current buffer disposable.
command! ScratchBuffer setlocal buftype=nofile bufhidden=hide noswapfile
