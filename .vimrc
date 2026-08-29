set nocompatible              " be iMproved, required
let mapleader = " "
filetype off                  " required

" set the runtime path to include Vundle and initialize
set rtp+=~/.vim/bundle/Vundle.vim
call vundle#begin()
" alternatively, pass a path where Vundle should install plugins
"call vundle#begin('~/some/path/here')

" let Vundle manage Vundle, required
Plugin 'VundleVim/Vundle.vim'

" Put your plugins definition below.
" ----------------------------------
Plugin 'lambdalisue/fern.vim'       " Modern file explorer (drawer).
Plugin 'lambdalisue/fern-hijack.vim' " Use Fern instead of netrw for `vim .` / `:e .`
Plugin 'lambdalisue/nerdfont.vim'
Plugin 'lambdalisue/glyph-palette.vim'
Plugin 'lambdalisue/fern-renderer-nerdfont.vim'
Plugin 'lambdalisue/fern-git-status.vim'
Plugin 'kien/ctrlp.vim'	        " Fuzzy file search.
Plugin 'airblade/vim-gitgutter' " Git diff file.
Plugin 'Eliot00/git-lens.vim' " Inline git blame (GitLens-style).
Plugin 'szw/vim-tags'		" Go to definition easily in Vim.
Plugin 'davidhalter/jedi-vim'   " Static analysis for autocomplete python in Vim.
Plugin 'bling/vim-airline'	" Status or Tabline for Vim.
Plugin 'fisadev/vim-isort'	" Auto re-order import python code.
Plugin 'fatih/vim-go'           " Go development (fmt, test, gopls LSP).
Plugin 'prabirshrestha/asyncomplete.vim'
Plugin 'prabirshrestha/asyncomplete-omni.vim'
Plugin 'sainnhe/everforest'     " Soft, modern colorscheme.
" ----------------------------------

" All of your Plugins must be added before the following line
call vundle#end()            " required
filetype plugin indent on    " required
" To ignore plugin indent changes, instead use:
"filetype plugin on
"
" Brief help
" :PluginList       - lists configured plugins
" :PluginInstall    - installs plugins; append `!` to update or just :PluginUpdate
" :PluginSearch foo - searches for foo; append `!` to refresh local cache
" :PluginClean      - confirms removal of unused plugins; append `!` to auto-approve removal
"
" see :h vundle for more details or wiki for FAQ
" Put your non-Plugin stuff after this line
" Keybinding reference: ~/vimku.md (keep in sync when mappings change)

" GVM: Vim often starts without .zshrc, so inject the active Go env.
function! s:setup_gvm_env() abort
  if !filereadable(expand('~/.gvm/scripts/gvm'))
    return
  endif
  let l:env = system('bash -lc "source ~/.gvm/scripts/gvm >/dev/null 2>&1 && env"')
  for l:line in split(l:env, "\n")
    if l:line =~# '^PATH='
      let $PATH = matchstr(l:line, 'PATH=\zs.*')
    elseif l:line =~# '^GOROOT='
      let $GOROOT = matchstr(l:line, 'GOROOT=\zs.*')
    elseif l:line =~# '^GOPATH='
      let $GOPATH = matchstr(l:line, 'GOPATH=\zs.*')
    elseif l:line =~# '^GVM_ROOT='
      let $GVM_ROOT = matchstr(l:line, 'GVM_ROOT=\zs.*')
    endif
  endfor
endfunction
call s:setup_gvm_env()

" VIM override default configuration.
if has('termguicolors')
  set termguicolors
endif
set number
syntax on
set hidden
set signcolumn=yes
set updatetime=250

" --- Git change marks (vim-gitgutter) ---
" Compare buffer to last commit; show + added, ~ modified, - removed in gutter.
let g:gitgutter_enabled = 1
let g:gitgutter_signs = 1
let g:gitgutter_highlight_linenrs = 1
let g:gitgutter_diff_base = 'HEAD'
let g:gitgutter_sign_added = '+'
let g:gitgutter_sign_modified = '~'
let g:gitgutter_sign_removed = '-'
set encoding=utf-8

" --- Git blame (git-lens.vim, GitLens-style inline author) ---
let g:GIT_LENS_ENABLED = 1
let g:GIT_LENS_CONFIG = {
      \ 'blame_prefix': '    ',
      \ 'blame_highlight': 'Comment',
      \ 'blame_wrap': 0,
      \ 'blame_empty_line': 0,
      \ 'blame_delay': 300,
      \ }
nnoremap <silent> <Leader>gb :call ToggleGitLens()<CR>

set backspace=indent,eol,start
set splitbelow
set splitright
set list
set listchars=tab:→\ ,space:·,trail:·,extends:›,precedes:‹,nbsp:+
set showtabline=2

" Yank also goes to the system clipboard (Wayland via wl-clipboard in after/plugin).
set clipboard=unnamedplus

" --- Colorscheme ---
" Active: everforest (Plugin 'sainnhe/everforest')
"
" Everforest background (change g:everforest_background, then :colorscheme everforest):
"   soft    -> lowest contrast (current)
"   medium  -> balanced
"   hard    -> highest contrast
"
" Other themes to try (add Plugin line, :PluginInstall, then :colorscheme <name>):
"   catppuccin/vim       -> catppuccin   (set g:catppuccin_flavour: latte|frappe|macchiato|mocha)
"   folke/tokyonight.vim -> tokyonight   (set g:tokyonight_style: day|night|storm|moon)
"   morhetz/gruvbox      -> gruvbox      (set g:gruvbox_contrast: soft|medium|hard)
"   rebelot/kanagawa.vim -> kanagawa     (set g:kanagawa_background: light|dark)
"   arcticicestudio/nord-vim -> nord
"
let g:everforest_background = 'hard'
let g:everforest_better_performance = 1
let g:everforest_enable_italic = 1
let g:airline_theme = 'everforest'

" Airline tabline: must be set before colorscheme (AirlineInit skips tabline if enabled=0).
let g:airline#extensions#tabline#enabled = 1
let g:airline#extensions#tabline#formatter = 'filename'
let g:airline#extensions#tabline#show_buffers = 0
let g:airline#extensions#tabline#show_splits = 0
let g:airline#extensions#tabline#fnamecollapse = 0
let g:airline#extensions#tabline#ignore_bufadd_pat =
      \ get(g:, 'airline#extensions#tabline#ignore_bufadd_pat', '') . '|fern://'
let g:airline#extensions#tabline#tabtitle_formatter = 'airline_tabline#tab_title'
let g:airline_section_c_only_filename = 1

colorscheme everforest

" --- Fern file explorer (drawer + icons) ---
" Requires a Nerd Font in WezTerm (e.g. JetBrainsMono Nerd Font, MesloLGS Nerd Font).
let g:fern#renderer = 'nerdfont'
let g:fern#drawer_width = 40
let g:fern_git_status#disable_ignored = 1
call fern_git_dim#init()
nnoremap <silent> <C-n> :Fern . -drawer -toggle -reveal=%<CR>
nnoremap <silent> <C-e> :call fern_tab#focus()<CR>
augroup fern_custom
  autocmd!
  autocmd FileType fern call fern_tab#init()
  autocmd FileType fern call glyph_palette#apply()
augroup END

" Tab navigation (Ctrl+Tab is captured by WezTerm).
" <Leader>nt -> next tab (wraps last->first)   <Leader>pt -> previous tab
nnoremap <silent> <Leader>nt :tabnext<CR>
nnoremap <silent> <Leader>pt :tabprevious<CR>

" --- Find anything (CtrlP) ---
" Shift+Shift is not detectable in terminal Vim; use Space Space instead.
" Scoped to current project root (.git, go.mod, pyproject.toml, etc.).
"   Space Space  -> find files in project (+ open buffers + recent files in project)
"   Ctrl-f       -> cycle mode: mixed -> tag (project symbols) -> buffertag (open buffers)
"   Ctrl-b       -> cycle mode backward
" First time in a project, run :TagsGenerate for project-wide function/type search.
let g:ctrlp_working_path_mode = 'r'
let g:ctrlp_root_markers = [
      \ 'go.mod', 'go.work', 'pyproject.toml', 'setup.py', 'setup.cfg',
      \ 'Pipfile', 'package.json', 'Cargo.toml', 'composer.json',
      \ ]
let g:ctrlp_mruf_relative = 1
let g:ctrlp_use_caching = 1
let g:ctrlp_switch_key = '<C-f>'
let g:ctrlp_toggled_mode = 'f'
let g:ctrlp_extensions = ['mixed', 'tag', 'buffertag']
let g:ctrlp_buftag_ctags_bin = 'ctags'
let g:ctrlp_buftag_types = {
      \ 'go': '%sGo%sGo%sfpmctsi',
      \ 'python': '%spython%spython%scfm',
      \ }
let g:ctrlp_user_command = {
      \ 'types': {
      \   1: ['.git', 'cd %s && git ls-files --cached --others --exclude-standard'],
      \   2: ['go.mod', 'cd %s && git ls-files --cached --others --exclude-standard 2>/dev/null || find %s -type f -not -path "*/.git/*" -not -path "*/vendor/*" -not -path "*/node_modules/*"'],
      \   3: ['pyproject.toml', 'cd %s && git ls-files --cached --others --exclude-standard 2>/dev/null || find %s -type f -not -path "*/.git/*" -not -path "*/node_modules/*" -not -path "*/__pycache__/*" -not -path "*/.venv/*"'],
      \ },
      \ 'fallback': 'find %s -type f -not -path "*/.git/*" -not -path "*/node_modules/*" -not -path "*/vendor/*" -not -path "*/__pycache__/*"',
      \ }
nnoremap <silent> <Leader><Space> :CtrlPMixed<CR>

" Ctags custom configuration.
let g:vim_tags_auto_generate = 1 " Auto generate tags on file saving.

" Change cursor on INSERT, REPLACE and NORMAL mode.
let &t_SI = "\<Esc>Ptmux;\<Esc>\<Esc>]50;CursorShape=1\x7\<Esc>\\"
let &t_SR = "\<Esc>Ptmux;\<Esc>\<Esc>]50;CursorShape=2\x7\<Esc>\\"
let &t_EI = "\<Esc>Ptmux;\<Esc>\<Esc>]50;CursorShape=0\x7\<Esc>\\"

" Move window split vim.
map <C-j> <C-W>j
map <C-k> <C-W>k
map <C-h> <C-W>h
map <C-l> <C-W>l

" Commenting blocks of code.
autocmd FileType c,cpp,go,java,scala let b:comment_leader = '// '
autocmd FileType sh,ruby,python   let b:comment_leader = '# '
autocmd FileType conf,fstab       let b:comment_leader = '# '
autocmd FileType tex              let b:comment_leader = '% '
autocmd FileType mail             let b:comment_leader = '> '
autocmd FileType vim              let b:comment_leader = '" '
noremap <silent> <Leader>cc :<C-B>silent <C-E>s/^/<C-R>=escape(b:comment_leader,'\/')<CR>/<CR>:nohlsearch<CR>
noremap <silent> <Leader>cu :<C-B>silent <C-E>s/^\V<C-R>=escape(b:comment_leader,'\/')<CR>//e<CR>:nohlsearch<CR>
" Ctrl+/ (terminal sends Ctrl+_) — toggle comment (Go: //, Python: #, etc.)
nnoremap <silent> <C-_> :call comment#toggle('n')<CR>
vnoremap <silent> <C-_> :<C-u>call comment#toggle('v')<CR>
inoremap <C-_> <Esc>:call comment#toggle('n')<CR>gi

" --- Autocomplete popup (asyncomplete + omnifunc) ---
" Go uses gopls via go#complete#Complete; Python uses jedi-vim.
set completeopt=menuone,noinsert,noselect,preview
let g:asyncomplete_auto_popup = 1
let g:asyncomplete_auto_completeopt = 1
augroup vimrc_asyncomplete
  autocmd!
  autocmd User asyncomplete_setup call asyncomplete#register_source(asyncomplete#sources#omni#get_source_options({
        \ 'name': 'omni',
        \ 'whitelist': ['go', 'python'],
        \ 'completor': function('asyncomplete#sources#omni#completor'),
        \ }))
augroup END
inoremap <expr> <Tab> pumvisible() ? "\<C-n>" : "\<Tab>"
inoremap <expr> <S-Tab> pumvisible() ? "\<C-p>" : "\<S-Tab>"
inoremap <expr> <CR> pumvisible() ? asyncomplete#close_popup() . "\<CR>" : "\<CR>"
nnoremap <silent> <C-Space> :call typehint#show()<CR>
inoremap <silent> <C-Space> <Cmd>call typehint#show()<CR>
call typehint#init()

" --- Go (vim-go + gopls via GVM) ---
let g:go_gopls_enabled = 1
let g:go_def_mode = 'gopls'
let g:go_info_mode = 'gopls'
let g:go_doc_keyword = 'K'
let g:go_fmt_command = 'goimports'
let g:go_code_completion_enabled = 1
let g:go_gopls_complete_unimported = 1
let g:go_gopls_deep_completion = 1
let g:go_gopls_matcher = 'fuzzy'
let g:go_auto_type_info = 1
let g:go_auto_sameids = 1
let g:go_highlight = [
      \ 'buildconstraints',
      \ 'extraTypes',
      \ 'fields',
      \ 'functions',
      \ 'operators',
      \ ]
let g:go_metalinter_command = 'golangci-lint'
let g:go_metalinter_autosave = 0
let g:go_referrers_mode = 'gopls'
let g:go_list_height = 15

augroup GoLoclistFocus
  autocmd!
  autocmd QuickFixCmdPost * call gonav#on_quickfix_post()
augroup END

augroup GoQuickfixMaps
  autocmd!
  autocmd FileType qf nnoremap <buffer> <CR> :call gonav#jump_and_close()<CR>
  autocmd FileType qf nnoremap <buffer> o :call gonav#jump_and_close()<CR>
  autocmd FileType qf nnoremap <buffer> q :call gonav#close_list_window()<CR>
augroup END

" gd  -> go to definition (vim-go default)
" gr  -> find all usages; focus moves to the results window
" gi  -> find implementations; focus moves to the results window
" gS  -> highlight all occurrences of symbol in current file (:GoSameIds)
autocmd FileType go nmap <buffer> gr :call gonav#referrers()<CR>
autocmd FileType go nmap <buffer> gi :call gonav#implements()<CR>
autocmd FileType go nmap <buffer> gS :GoSameIds<CR>
autocmd FileType go nmap <buffer> <Leader>gr :call gonav#referrers()<CR>
autocmd FileType go nmap <buffer> <Leader>r :GoRun<CR>
autocmd FileType go nmap <buffer> <Leader>t :GoTest<CR>
autocmd FileType go nmap <buffer> <Leader>T :GoTestFunc<CR>
autocmd FileType go nmap <buffer> <Leader>i :GoImports<CR>
autocmd FileType go nmap <buffer> <Leader>l :GoLint<CR>
autocmd FileType go nmap <buffer> <Leader>c :GoCoverage<CR>
autocmd FileType go nmap <buffer> <Leader>a :GoAlternate<CR>
