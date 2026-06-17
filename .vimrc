" Minimal Vim configuration for everyday editing.
" Loaded from ~/.vimrc by install.sh.

scriptencoding utf-8
set encoding=utf-8

" Interface
set number
set ruler
set showcmd
set showmode
set laststatus=2
set scrolloff=5
set sidescrolloff=8
set wildmenu
set wildmode=longest:full,full
set cursorline
set colorcolumn=100
set signcolumn=yes

" Search
set incsearch
set hlsearch
set ignorecase
set smartcase

" Editing
set backspace=indent,eol,start
set history=500
set undofile
set undodir=~/.vim/undo//
set backupdir=~/.vim/backup//
set directory=~/.vim/swap//
set autoread
set hidden

" Indentation
set autoindent
set smartindent
set expandtab
set shiftwidth=4
set softtabstop=4
set tabstop=4
set shiftround
set breakindent

" Wrapping
set wrap
set linebreak
set textwidth=100
set formatoptions+=j

" Files
filetype plugin indent on
syntax enable
set fileformats=unix,dos
set fileencoding=utf-8

" Whitespace visibility
set list
set listchars=tab:>-,trail:-,extends:>,precedes:<

" Mappings
let mapleader = ","
nnoremap <leader>w :write<CR>
nnoremap <leader>q :quit<CR>
nnoremap <leader>h :nohlsearch<CR>
nnoremap <leader>n :set number!<CR>
nnoremap <leader>r :set relativenumber!<CR>

" Keep visual selection when indenting.
vnoremap < <gv
vnoremap > >gv

" Split navigation
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l

" Create missing undo, backup, and swap directories.
for s:dir in ['~/.vim/undo', '~/.vim/backup', '~/.vim/swap']
  if !isdirectory(expand(s:dir))
    call mkdir(expand(s:dir), 'p', 0700)
  endif
endfor
