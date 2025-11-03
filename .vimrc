"------------------------------------
" Modern Vim Configuration
" Optimized for Python and Kubernetes YAML
" Updated: 2025
"------------------------------------

"*** Plugin Management with vim-plug ***
" Auto-install vim-plug if not present
if empty(glob('~/.vim/autoload/plug.vim'))
  silent !curl -fLo ~/.vim/autoload/plug.vim --create-dirs
    \ https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
  autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
endif

call plug#begin('~/.vim/plugged')

" File Navigation & Search
Plug 'preservim/nerdtree'                " File explorer tree
Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'junegunn/fzf.vim'                  " Fuzzy finder
Plug 'preservim/nerdcommenter'           " Easy commenting

" Git Integration
Plug 'tpope/vim-fugitive'                " Git commands
Plug 'airblade/vim-gitgutter'            " Git diff in gutter

" Python Development
Plug 'vim-python/python-syntax'          " Enhanced Python syntax
Plug 'davidhalter/jedi-vim'              " Python autocompletion
Plug 'dense-analysis/ale'                " Async linting engine
Plug 'Vimjas/vim-python-pep8-indent'     " PEP8 indentation
Plug 'nvie/vim-flake8'                   " Flake8 integration

" YAML & Kubernetes
Plug 'stephpy/vim-yaml'                  " YAML syntax
Plug 'pedrohdz/vim-yaml-folds'           " YAML folding
Plug 'andrewstuart/vim-kubernetes'       " Kubernetes snippets

" Visual & UI Enhancements
Plug 'vim-airline/vim-airline'           " Status bar
Plug 'vim-airline/vim-airline-themes'    " Status bar themes
Plug 'Yggdroot/indentLine'               " Show indent lines
Plug 'morhetz/gruvbox'                   " Modern color scheme

" Code Completion & Snippets
Plug 'ervandew/supertab'                 " Tab completion
Plug 'honza/vim-snippets'                " Snippet collection

" Utilities
Plug 'tpope/vim-surround'                " Surround text objects
Plug 'jiangmiao/auto-pairs'              " Auto close brackets
Plug 'ntpeters/vim-better-whitespace'    " Highlight trailing whitespace

call plug#end()

"*** Basic Settings ***
set nocompatible              " Disable Vi compatibility
filetype plugin indent on     " Enable filetype detection
syntax enable                 " Enable syntax highlighting

" Color scheme
set background=dark
colorscheme gruvbox

" UI Configuration
set number                    " Show line numbers
set relativenumber            " Show relative line numbers
set cursorline                " Highlight current line
set showmatch                 " Show matching brackets
set ruler                     " Show cursor position
set showcmd                   " Show command in status line
set wildmenu                  " Enhanced command completion
set wildmode=longest:full,full
set laststatus=2              " Always show status line

" Search Settings
set incsearch                 " Incremental search
set hlsearch                  " Highlight search results
set ignorecase                " Case insensitive search
set smartcase                 " Case sensitive if uppercase present

" Indentation & Formatting
set autoindent                " Auto indent
set smartindent               " Smart indent
set tabstop=4                 " Tab width
set shiftwidth=4              " Indent width
set softtabstop=4             " Soft tab width
set expandtab                 " Use spaces instead of tabs
set textwidth=88              " Max line length (PEP8: 88)
set colorcolumn=88            " Visual line at column 88

" File Handling
set encoding=utf-8            " UTF-8 encoding
set fileencoding=utf-8        " File encoding
set autoread                  " Auto reload changed files
set hidden                    " Allow hidden buffers
set backup                    " Enable backups
set backupdir=~/.vim/backup// " Backup directory
set directory=~/.vim/swap//   " Swap file directory
set undofile                  " Persistent undo
set undodir=~/.vim/undo//     " Undo directory

" Performance
set lazyredraw                " Don't redraw during macros
set ttyfast                   " Fast terminal connection
set updatetime=300            " Faster updates

" Splits
set splitbelow                " Open horizontal splits below
set splitright                " Open vertical splits to the right

" Mouse Support
set mouse=a                   " Enable mouse in all modes

"*** Plugin Configurations ***

" NERDTree Configuration
let NERDTreeShowHidden=1      " Show hidden files
let NERDTreeIgnore=['\.pyc$', '\.pyo$', '__pycache__', '\.git$']
let NERDTreeWinSize=35        " Window width

" Auto-open NERDTree if vim opens a directory
autocmd StdinReadPre * let s:std_in=1
autocmd VimEnter * if argc() == 1 && isdirectory(argv()[0]) && !exists("s:std_in") | exe 'NERDTree' argv()[0] | wincmd p | ene | exe 'cd '.argv()[0] | endif

" Close vim if NERDTree is the only window remaining
autocmd BufEnter * if winnr('$') == 1 && exists('b:NERDTree') && b:NERDTree.isTabTree() | quit | endif

" FZF Configuration
let g:fzf_layout = { 'down': '~40%' }
let g:fzf_colors = {
  \ 'fg':      ['fg', 'Normal'],
  \ 'bg':      ['bg', 'Normal'],
  \ 'hl':      ['fg', 'Comment'],
  \ }

" ALE (Linting) Configuration
let g:ale_linters = {
  \ 'python': ['flake8', 'pylint', 'mypy'],
  \ 'yaml': ['yamllint'],
  \ }
let g:ale_fixers = {
  \ 'python': ['black', 'isort'],
  \ 'yaml': ['prettier'],
  \ }
let g:ale_fix_on_save = 0     " Don't auto-fix on save (set to 1 to enable)
let g:ale_sign_error = '✗'
let g:ale_sign_warning = '⚠'

" Python-specific settings
let g:python_highlight_all = 1
let g:jedi#auto_initialization = 1
let g:jedi#completions_enabled = 1
let g:jedi#popup_on_dot = 1
let g:jedi#show_call_signatures = "2"

" YAML settings
autocmd FileType yaml setlocal ts=2 sts=2 sw=2 expandtab
autocmd FileType yaml setlocal indentkeys-=<:>

" Airline configuration
let g:airline#extensions#tabline#enabled = 1
let g:airline_powerline_fonts = 1
let g:airline_theme='gruvbox'

" IndentLine configuration
let g:indentLine_char = '┊'
let g:indentLine_color_term = 239

"*** Key Mappings ***
let mapleader = ","           " Set leader key to comma

" NERDTree toggle
nnoremap <leader>n :NERDTreeToggle<CR>
nnoremap <leader>f :NERDTreeFind<CR>

" FZF shortcuts
nnoremap <leader>p :Files<CR>
nnoremap <leader>b :Buffers<CR>
nnoremap <leader>g :Rg<CR>
nnoremap <leader>l :Lines<CR>

" Split navigation
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l

" Buffer navigation
nnoremap <leader>[ :bprevious<CR>
nnoremap <leader>] :bnext<CR>
nnoremap <leader>d :bdelete<CR>

" Clear search highlighting
nnoremap <leader><space> :nohlsearch<CR>

" Quick save
nnoremap <leader>w :w<CR>

" Python shortcuts
autocmd FileType python nnoremap <buffer> <leader>r :!python3 %<CR>
autocmd FileType python nnoremap <buffer> <F5> :!python3 %<CR>

" YAML validation (requires yamllint)
autocmd FileType yaml nnoremap <buffer> <leader>y :!yamllint %<CR>

" Kubernetes shortcuts
autocmd FileType yaml nnoremap <buffer> <leader>k :!kubectl apply -f %<CR>
autocmd FileType yaml nnoremap <buffer> <leader>kd :!kubectl delete -f %<CR>

" Toggle ALE
nnoremap <leader>at :ALEToggle<CR>
nnoremap <leader>af :ALEFix<CR>

" Git shortcuts (fugitive)
nnoremap <leader>gs :Git status<CR>
nnoremap <leader>gc :Git commit<CR>
nnoremap <leader>gp :Git push<CR>
nnoremap <leader>gl :Git log<CR>

"*** Auto Commands ***

" Remove trailing whitespace on save
autocmd BufWritePre * StripWhitespace

" Return to last edit position when opening files
autocmd BufReadPost *
  \ if line("'\"") > 0 && line("'\"") <= line("$") |
  \   exe "normal! g`\"" |
  \ endif

" Create necessary directories if they don't exist
if !isdirectory($HOME."/.vim/backup")
    call mkdir($HOME."/.vim/backup", "p", 0700)
endif
if !isdirectory($HOME."/.vim/swap")
    call mkdir($HOME."/.vim/swap", "p", 0700)
endif
if !isdirectory($HOME."/.vim/undo")
    call mkdir($HOME."/.vim/undo", "p", 0700)
endif

"*** Python Virtual Environment Support ***
" Detect and use Python virtual environment
if has('python3')
  let g:python3_host_prog = exepath('python3')
endif

" Auto-detect virtualenv
let g:virtualenv_directory = $HOME . '/.virtualenvs'

"*** Status Line (if airline is not loaded) ***
if !exists('g:loaded_airline')
  set statusline=%f         " File path
  set statusline+=%m        " Modified flag
  set statusline+=%=        " Right align
  set statusline+=%y        " File type
  set statusline+=\ %l:%c   " Line:Column
  set statusline+=\ %p%%    " Percentage
endif

"*** Final Notes ***
" To install plugins, run: :PlugInstall
" To update plugins, run: :PlugUpdate
" To clean plugins, run: :PlugClean
"
" Required external tools (install via package manager):
" - fzf: fuzzy finder
" - ripgrep (rg): better search
" - yamllint: YAML linting
" - python3-pip: Python package manager
"
" Python tools (install via pip):
" - flake8: Python linter
" - pylint: Python linter
" - mypy: Python type checker
" - black: Python formatter
" - isort: Import sorter
" - jedi: Python autocompletion
