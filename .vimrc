" Plugin manager setup
call plug#begin('~/.vim/plugged')

" ALE - Asynchronous Lint Engine for error detection
Plug 'dense-analysis/ale'

call plug#end()

" ALE Configuration
let g:ale_linters = {
\   'python': ['pyright', 'flake8'],
\}
let g:ale_lint_on_text_changed = 'always'
let g:ale_lint_on_insert_leave = 1
let g:ale_lint_on_enter = 1
let g:ale_sign_error = '✗'
let g:ale_sign_warning = '⚠'
let g:ale_echo_msg_format = '[%linter%] %s [%severity%]'
" Show errors in the status line
let g:ale_statusline_format = ['✗ %d', '⚠ %d', '✓ OK']

" Basic settings
syntax on
colorscheme desert
set number
set relativenumber
set cursorline
set showmatch
set encoding=utf-8

" Search settings
set incsearch
set hlsearch
set ignorecase
set smartcase

" Indentation settings
set autoindent
set smartindent
filetype indent on

" Python-specific settings
autocmd FileType python setlocal expandtab
autocmd FileType python setlocal tabstop=4
autocmd FileType python setlocal shiftwidth=4
autocmd FileType python setlocal softtabstop=4
autocmd FileType python setlocal textwidth=79
autocmd FileType python setlocal fileformat=unix

" Highlight trailing whitespace
autocmd FileType python highlight BadWhitespace ctermbg=red guibg=red
autocmd FileType python match BadWhitespace /\s\+$/

" Enable code folding
set foldmethod=indent
set foldlevel=99

" UTF-8 support
set encoding=utf-8

" Backspace behavior
set backspace=indent,eol,start

" Show command in status line
set showcmd

" Enable filetype plugins
filetype plugin on

" PEP 8 compliance indicators
set colorcolumn=80
highlight ColorColumn ctermbg=235 guibg=#2c2d27
