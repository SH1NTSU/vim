" ==============================================================================
" VIM-PLUG Plugin Manager
" ==============================================================================
if empty(glob('~/.vim/autoload/plug.vim'))
  silent !curl -fLo ~/.vim/autoload/plug.vim --create-dirs
    \ https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
  autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
endif

call plug#begin('~/.vim/plugged')

" File navigation (Ctrl+P replacement)
Plug 'ctrlpvim/ctrlp.vim'
" Syntax highlighting
Plug 'sheerun/vim-polyglot'

" LSP Support (coc.nvim for Vim)
Plug 'neoclide/coc.nvim', {'branch': 'release'}

call plug#end()

" ==============================================================================
" BASIC SETTINGS
" ==============================================================================
syntax enable
filetype plugin indent on

" Load custom nightblossom color scheme
try
  colorscheme nightblossom
  set background=dark
catch /^Vim\%((\a\+)\)\=:E185/
  " Fallback to built-in scheme if nightblossom not found
  colorscheme habamax
  set background=dark
endtry

" No backup files
set nobackup
set nowritebackup
set noswapfile

" Line numbers
set number
set relativenumber

" Indentation
set tabstop=4
set shiftwidth=4
set expandtab
set smartindent

" Search
set ignorecase
set smartcase
set incsearch
set hlsearch

set nocursorline
set laststatus=0
set scrolloff=8
set showtabline=0

" ==============================================================================
" KEY MAPPINGS
" ==============================================================================
let mapleader = " "

" File navigation with CtrlP
let g:ctrlp_map = '<c-p>'
let g:ctrlp_cmd = 'CtrlP'
nnoremap <leader>f :CtrlP<CR>
nnoremap <leader>b :CtrlPBuffer<CR>

" Clear search highlights
nnoremap <leader>h :nohlsearch<CR>

" Quick save and quit
nnoremap <leader>w :w<CR>
nnoremap <leader>q :q<CR>

" Window navigation
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l

" ==============================================================================
" FIXED CLIPBOARD MAPPINGS
" ==============================================================================
" Ensure leader mappings work properly
nnoremap <silent> <leader>y "+y
vnoremap <silent> <leader>y "+y
nnoremap <silent> <leader>Y "+Y

" Paste mappings that work
nnoremap <silent> <leader>p "+p
vnoremap <silent> <leader>p "+p
nnoremap <silent> <leader>P "+P

" Delete to clipboard
nnoremap <silent> <leader>d "+d
vnoremap <silent> <leader>d "+d

" ==============================================================================
" FIX CTRL+SHIFT+V PASTE REFORMATTING
" ==============================================================================
" Toggle paste mode with F2
set pastetoggle=<F2>

" Smart paste mapping that handles reformatting
nnoremap <silent> <C-S-v> :set paste<CR>m`o<Esc>"+p:set nopaste<CR>``
inoremap <silent> <C-S-v> <Esc>:set paste<CR>"+p:set nopaste<CR>a

" Alternative: simple paste command
command! Paste :set paste | normal! "+p | set nopaste

" ==============================================================================
" CLIPBOARD SETTINGS
" ==============================================================================
" Use system clipboard by default for all operations
set clipboard=unnamedplus

" Ensure proper clipboard support in NixOS
if executable('wl-copy')
  " Wayland clipboard support
  set clipboard=unnamedplus
elseif executable('xclip')
  " X11 clipboard support
  set clipboard=unnamedplus
endif

" ==============================================================================
" COC.NVIM CONFIGURATION (LSP CLIENT ONLY)
" ==============================================================================
" Some servers have issues with backup files
set nobackup
set nowritebackup

" Better display for messages
set cmdheight=2
set updatetime=300
set shortmess+=c

" Always show the signcolumn for errors
set signcolumn=yes

" Disable coc extensions since we have system-wide LSP servers
let g:coc_global_extensions = []

" Tab completion
inoremap <silent><expr> <TAB>
      \ pumvisible() ? "\<C-n>" :
      \ <SID>check_back_space() ? "\<TAB>" :
      \ coc#refresh()
inoremap <expr><S-TAB> pumvisible() ? "\<C-p>" : "\<C-h>"

function! s:check_back_space() abort
  let col = col('.') - 1
  return !col || getline('.')[col - 1]  =~# '\s'
endfunction

" Use <c-space> to trigger completion
inoremap <silent><expr> <c-space> coc#refresh()

" Use <cr> to confirm completion
inoremap <expr> <cr> pumvisible() ? "\<C-y>" : "\<C-g>u\<CR>"

" Goto definitions
nmap <silent> gd <Plug>(coc-definition)
nmap <silent> gy <Plug>(coc-type-definition)
nmap <silent> gi <Plug>(coc-implementation)
nmap <silent> gr <Plug>(coc-references)

" Show documentation
nnoremap <silent> K :call <SID>show_documentation()<CR>

function! s:show_documentation()
  if (index(['vim','help'], &filetype) >= 0)
    execute 'h '.expand('<cword>')
  else
    call CocAction('doHover')
  endif
endfunction

" ==============================================================================
" ERROR HIGHLIGHTING (SIMPLIFIED)
" ==============================================================================
" Make error signs visible
highlight CocErrorSign ctermfg=red ctermbg=black
highlight CocWarningSign ctermfg=yellow ctermbg=black

" Underline errors
highlight CocErrorHighlight cterm=underline
highlight CocWarningHighlight cterm=underline

" Show diagnostics on cursor hold
autocmd CursorHold * silent call CocActionAsync('diagnosticInfo')

" Navigate between errors
nmap <silent> [e <Plug>(coc-diagnostic-prev-error)
nmap <silent> ]e <Plug>(coc-diagnostic-next-error)

" Show error under cursor
nnoremap <silent> <leader>e :call CocAction('diagnosticInfo')<CR>

" ==============================================================================
" LANGUAGE-SPECIFIC SETTINGS
" ==============================================================================
autocmd FileType python setlocal shiftwidth=4 tabstop=4 expandtab
autocmd FileType javascript,typescript setlocal shiftwidth=2 tabstop=2 expandtab
autocmd FileType go setlocal shiftwidth=4 tabstop=4 noexpandtab
autocmd FileType rust setlocal shiftwidth=4 tabstop=4 expandtab

" Go specific settings
autocmd FileType go setlocal nolist
autocmd FileType go setlocal noexpandtab

" ==============================================================================
" MISC SETTINGS
" ==============================================================================
set mouse=a
set hidden

" ==============================================================================
" AUTOCMDS
" ==============================================================================
" Return to last edit position when opening files
autocmd BufReadPost * if line("'\"") > 1 && line("'\"") <= line("$") | exe "normal! g'\"" | endif

" Configure ctrlp after plugins load
autocmd VimEnter * if exists('g:loaded_ctrlp')
  \ | let g:ctrlp_working_path_mode = 'ra'
  \ | let g:ctrlp_custom_ignore = {
  \     'dir':  '\v[\/]\.(git|hg|svn)$',
  \     'file': '\v\.(exe|so|dll|pyc)$',
  \   }
  \ | let g:ctrlp_user_command = ['.git', 'cd %s && git ls-files -co --exclude-standard']
  \ | endif

" ==============================================================================
" COC CONFIGURATION FILE CONTENT
" ==============================================================================
" Create ~/.vim/coc-settings.json with your LSP configuration
function! s:setup_coc_config() abort
  let l:coc_config = {
        \ 'languageserver': {
        \   'gopls': {
        \     'command': 'gopls',
        \     'filetypes': ['go'],
        \     'rootPatterns': ['go.mod', '.git/']
        \   },
        \   'pyright': {
        \     'command': 'pyright-langserver',
        \     'args': ['--stdio'],
        \     'filetypes': ['python'],
        \     'rootPatterns': ['pyproject.toml', 'setup.py', 'requirements.txt']
        \   },
        \   'rust-analyzer': {
        \     'command': 'rust-analyzer',
        \     'filetypes': ['rust'],
        \     'rootPatterns': ['Cargo.toml']
        \   },
        \   'tsserver': {
        \     'command': 'typescript-language-server',
        \     'args': ['--stdio'],
        \     'filetypes': ['javascript', 'typescript'],
        \     'rootPatterns': ['package.json', 'tsconfig.json']
        \   }
        \ },
        \ 'diagnostic.enable': v:true,
        \ 'diagnostic.errorSign': '✗',
        \ 'diagnostic.warningSign': '⚠',
        \ 'diagnostic.infoSign': 'ℹ',
        \ 'diagnostic.hintSign': '💡',
        \ 'diagnostic.refreshAfterSave': v:true
        \ }
  
  " Write the configuration to coc-settings.json
  let l:config_dir = expand('~/.vim')
  if !isdirectory(l:config_dir)
    call mkdir(l:config_dir, 'p')
  endif
  
  let l:config_file = l:config_dir . '/coc-settings.json'
  call writefile([json_encode(l:coc_config)], l:config_file)
endfunction

" Create coc config on VimEnter if it doesn't exist
autocmd VimEnter * if !filereadable(expand('~/.vim/coc-settings.json')) | call s:setup_coc_config() | endif

" ==============================================================================
" TROUBLESHOOTING
" ==============================================================================
" If LSP doesn't work, check:
" 1. Make sure language servers are in PATH: which gopls pyright-langserver etc.
" 2. Restart coc.nvim with :CocRestart
" 3. Check coc.nvim status with :CocInfo
" 4. Check LSP logs with :CocCommand workspace.showOutput
