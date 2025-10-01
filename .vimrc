" Plugins will be downloaded under the specified directory.
call plug#begin('~/.vim/plugged')

" Declare the list of plugins.
Plug 'tpope/vim-sensible'
Plug 'junegunn/seoul256.vim'
Plug 'neoclide/coc.nvim', {'branch': 'release'}
Plug 'pangloss/vim-javascript'
Plug 'mxw/vim-jsx'
Plug 'Valloric/MatchTagAlways'
Plug 'prettier/vim-prettier', { 'do': 'yarn install' }
Plug 'w0rp/ale'
Plug 'preservim/nerdtree'
Plug 'flazz/vim-colorschemes'
Plug 'gko/vim-coloresque'
Plug 'tpope/vim-surround'
Plug 'leafgarland/typescript-vim'
Plug 'maxmellon/vim-jsx-pretty'
Plug 'tomlion/vim-solidity'
Plug 'kristijanhusak/vim-js-file-import', {'do': 'npm install'}
Plug 'vim-airline/vim-airline'
Plug 'ctrlpvim/ctrlp.vim'
Plug 'jelera/vim-javascript-syntax'
Plug 'hashivim/vim-terraform'
Plug 'ekalinin/dockerfile.vim'
Plug 'yegappan/grep'

" ES2015 code snippets (Optional)
Plug 'epilande/vim-es2015-snippets'

Plug 'wfleming/vim-codeclimate'

" Track the engine.
Plug 'SirVer/ultisnips'
Plug 'mlaursen/vim-react-snippets'

" Snippets are separated from the engine. Add this if you want them:
Plug 'honza/vim-snippets'

" Trigger configuration. You need to change this to something other than <tab> if you use one of the following:
" - https://github.com/Valloric/YouCompleteMe
" - https://github.com/nvim-lua/completion-nvim
let g:UltiSnipsExpandTrigger="c-<Enter>"

" If you want :UltiSnipsEdit to split your window.
let g:UltiSnipsEditSplit="vertical"

Plug 'styled-components/vim-styled-components', { 'branch': 'main' }

let g:jsx_ext_required = 0
let g:mta_filetypes = {
	\ 'javascript.jsx': 1,
	\}
let g:ale_fixers = {
 \ 'javascript': ['eslint']
 \ }

let g:ale_sign_error = '❌'
let g:ale_sign_warning = '⚠️'

" let g:ale_fix_on_save = 1
"
" Minimal config for better performance
let g:ale_lint_on_text_changed = 'never'
let g:ale_lint_on_insert_leave = 1
let g:ale_lint_delay = 500
let g:ale_linters_explicit = 1
let g:ale_linters = {'typescript': ['eslint'], 'javascript': ['eslint'], 'typescriptreact': ['eslint'], 'javascriptreact': ['eslint']}

" List ends here. Plugins become visible to Vim after this call.
call plug#end()
set number "show line numbers
set tabstop=2       " The width of a TAB is set to 2.
                    " Still it is a \t. It is just that
                    " Vim will interpret it to be having
                    " a width of 2.

set shiftwidth=2    " Indents will have a width of 2

set softtabstop=2   " Sets the number of columns for a TAB

set expandtab       " Expand TABs to spaces

set wildignore=*.o,*.obj,*~
set wildignore+=*.git*
set wildignore+=*node_modules/**
set wildignore+=*build/**
set wildignore+=*DS_Store*
set wildignore+=*.gem
set wildignore+=*.png,*.jpg,*.gif

let g:prettier#config#tab_width = 2
let g:prettier#config#single_quote = 'true'
let g:prettier#config#trailing_comma = 'all'
let g:prettier#config#jsx_bracket_same_line = 'false'
let g:prettier#config#bracket_spacing = 'true'
" Opening node modules and typescript files" 
set includeexpr=substitute(v:fname,'^lc\/\\(.*\\)','libs\/\\1/src/index.ts','')
set path=.,src,node_modules,source/app,public/js,src/features,src/common
set suffixesadd=.js,.jsx,.ts,.tsx,.d.ts

set ignorecase
set smartcase

set ai
set si

" Enable clipboard support for macOS
set clipboard=unnamed

nnoremap gf <C-W>f
vnoremap gf <C-W>f
map <C-n> :NERDTreeToggle<CR>

" Auto open nerd tree
" autocmd StdinReadPre * let s:std_in=1
" autocmd VimEnter * if argc() == 0 && !exists("s:std_in") | NERDTree | endif
"
colorscheme Tomorrow-Night-Eighties


let NERDTreeShowHidden=1

augroup SyntaxSettings
    autocmd!
    autocmd BufNewFile,BufRead *.tsx set filetype=typescript
augroup END

inoremap <expr> <cr> coc#pum#visible() ? coc#pum#confirm() : "\<CR>"


