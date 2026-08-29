# Vimku — Keybinding Reference

Config file: `~/.vimrc`  
Leader key: **Space** (`let mapleader = " "`)

In tables below, **Leader** means press Space first, then the remaining keys.

---

## Global (all modes / normal)

| Keys | Action |
|------|--------|
| `Ctrl+n` | Toggle Fern file explorer (drawer) |
| `Ctrl+e` | Focus Fern explorer |
| `Leader` `nt` | Next tab (wraps from last → first) |
| `Leader` `pt` | Previous tab |
| `Leader` `Space` | Find anything in current project (CtrlP) |
| `Ctrl+j` | Move to split below |
| `Ctrl+k` | Move to split above |
| `Ctrl+h` | Move to split left |
| `Ctrl+l` | Move to split right |
| `Leader` `cc` | Comment current line(s) |
| `Leader` `cu` | Uncomment current line(s) |
| `Leader` `gb` | Toggle inline git blame (GitLens-style) |
| `Ctrl+/` | Toggle comment (current line or visual selection) |

**System clipboard:** normal `y` / `d` / `p` use the system clipboard (Wayland). Explicit registers: `"+y` copy, `"+p` paste. Primary selection (middle-click paste): `"*y` / `"*p`.

---

## Find anything (CtrlP)

Open with **Space Space** (`Leader` + `Space`).

Scoped to the current project root (`.git`, `go.mod`, `pyproject.toml`, etc.).

| Keys | Action |
|------|--------|
| Type text | Fuzzy search |
| `Enter` | Open selected item |
| `Ctrl+f` | Cycle mode forward: mixed → tag → buffertag |
| `Ctrl+b` | Cycle mode backward |
| `F5` | Refresh cache |

| Mode | Searches |
|------|----------|
| **mixed** (default) | Project files, open buffers, recent files (in project) |
| **tag** | Project symbols (functions, types, structs) — run `:TagsGenerate` once per project |
| **buffertag** | Symbols in open buffers |

---

## Autocomplete & type hints (insert + normal)

Works in **Go** (gopls) and **Python** (jedi-vim).

| Keys | Action |
|------|--------|
| Type | Popup suggestions appear automatically |
| `Tab` | Next suggestion (or normal Tab if menu hidden) |
| `Shift+Tab` | Previous suggestion |
| `Enter` | Accept suggestion |
| `Ctrl+Space` | **Type / signature hint** — function signature, variable type, docs (popup) |
| `Ctrl+x` `Ctrl+o` | Manual omni-completion (fallback) |

**Go:** cursor on a symbol → `Ctrl+Space` shows gopls hover (type + signature + short doc).  
**Python (insert):** inside `foo(` → parameter signature in the command line; otherwise type popup.  
**Python (normal):** type + doc snippet popup.

Popup closes when you move the cursor or leave insert mode.

Also in Go: **`K`** opens full documentation (`:GoDoc`).

---

## Fern (file explorer)

Drawer on the left with **file icons** and **git status** badges.  
`vim .` and `:e .` open **Fern** directly (fern-hijack replaces netrw).  
Tab labels show **filename only** (e.g. `log.go`); tabs with only Fern show as `Explorer`.  
Requires a **Nerd Font** in WezTerm (see Notes below).

| Keys | Action |
|------|--------|
| `Ctrl+n` | Toggle drawer (reveals current file) |
| `Ctrl+e` | Focus drawer (opens if closed) |
| `Enter` / `l` | Open file in tab, or expand/collapse folder |
| `h` | Collapse folder / go to parent |
| `i` | Reveal current file in tree |
| `t` | Open file in tab (same as Enter for files) |
| `a` | Action menu (rename, delete, new file, …) |
| `?` | Help (all actions) |
| `Ctrl+l` | Redraw tree |
| `F5` | Reload tree |

**Tab behavior:** files open with `tab drop` — new tab if not open, jump to existing tab if already open.

**Git badges:** modified `M`, added `A`, untracked `?`, etc. (via fern-git-status). Gitignored entries have **no badge** — they appear **dim red** instead.

| Command | Action |
|---------|--------|
| `:Fern . -drawer` | Open project drawer |
| `:Fern . -drawer -toggle` | Toggle drawer |

---

## Go — navigation & LSP

Active in `.go` files (vim-go + gopls).

| Keys | Action |
|------|--------|
| `gd` | Go to definition |
| `gD` | Go to type definition |
| `Ctrl+]` | Go to definition |
| `Ctrl+t` | Jump back (definition stack) |
| `gr` | Find all references (project-wide) |
| `Leader` `gr` | Same as `gr` |
| `gi` | Find implementations (interfaces) |
| `gS` | Highlight same identifier in current file |
| `K` | Show documentation |

### Go — results list (after `gr` or `gi`)

Focus moves to the location list automatically.

| Keys | Action |
|------|--------|
| `j` / `k` | Move through results |
| `Enter` / `o` | Jump to reference and **close** results window |
| `q` | Close results window without jumping |

---

## Go — Leader commands

| Keys | Action |
|------|--------|
| `Leader` `r` | Run (`:GoRun`) |
| `Leader` `t` | Test package (`:GoTest`) |
| `Leader` `T` | Test current function (`:GoTestFunc`) |
| `Leader` `i` | Organize imports (`:GoImports`) |
| `Leader` `l` | Lint (`:GoLint`) |
| `Leader` `c` | Coverage (`:GoCoverage`) |
| `Leader` `a` | Switch source ↔ `_test.go` (`:GoAlternate`) |

---

## Go — vim-go extras (defaults)

| Keys | Action |
|------|--------|
| `]]` | Jump to next function |
| `[[` | Jump to previous function |
| `if` | Text object: inner function |
| `af` | Text object: around function |
| `ic` | Text object: inner comment |
| `ac` | Text object: around comment |

---

## Git change marks (gitgutter)

Shown automatically in git-tracked files (no keybinding required).

| Gutter sign | Meaning |
|-------------|---------|
| `+` | Line added since last commit |
| `~` | Line modified |
| `-` | Line removed |

| Command | Action |
|---------|--------|
| `:GitGutterPreviewHunk` | Preview change at cursor |
| `:GitGutterUndoHunk` | Revert hunk at cursor |
| `:GitGutterStageHunk` | Stage hunk at cursor |

---

## Git blame (git-lens.vim)

Inline author info at the end of the current line (like VS Code GitLens). Enabled by default in git-tracked files.

Shows: **author** • **relative time** • **commit message** (your own commits show as `You`).

| Keys / command | Action |
|----------------|--------|
| Move cursor | Blame updates on the current line |
| `Leader` `gb` | Toggle blame on/off |
| `:call ToggleGitLens()` | Same as `Leader` `gb` |

---

## Built-in tab keys (also work)

| Keys | Action |
|------|--------|
| `gt` | Next tab |
| `gT` | Previous tab |

---

## Useful commands (not keybound)

| Command | Action |
|---------|--------|
| `:TagsGenerate` | Build project tags (first time per project, for CtrlP symbol search) |
| `:GoBuild` | Build Go package |
| `:GoInstallBinaries` | Install/update Go tools (gopls, goimports, etc.) |
| `:PluginInstall` | Install Vundle plugins |
| `:source ~/.vimrc` | Reload config |

---

## Config file map

| Path | Purpose |
|------|---------|
| `~/.vimrc` | Main configuration |
| `~/.vim/autoload/comment.vim` | Toggle comment helper |
| `~/.vim/autoload/fern_tab.vim` | Fern drawer + tab drop open |
| `~/.vim/autoload/fern_git_dim.vim` | Dim red highlight for gitignored Fern entries |
| `~/.vim/autoload/airline_tabline.vim` | Tab/status labels: filename only |
| `~/.vim/autoload/airline/extensions/tabline/formatters/filename.vim` | Airline tabline formatter |
| `~/.vim/after/plugin/wl_clipboard.vim` | Wayland system clipboard (wl-copy / wl-paste) |
| `~/.vim/autoload/typehint.vim` | Ctrl+Space type / signature hints (Go + Python) |
| `~/.vim/autoload/gonav.vim` | Go references list navigation |
| `~/.vim/bundle/` | Vundle plugins (incl. `git-lens.vim`, `vim-gitgutter`) |

---

## Setup on a new machine

Follow **every step in order** on a fresh machine. No archive needed — create each file, paste the contents, save.

Copy this file (`~/vimku.md`) to the new machine first — it holds the full file contents and this guide.

For each file step: run the `vim` command, paste the code block below it, then `:wq`.

---

### Step 1 — Install system packages

Fedora / RHEL:

```bash
sudo dnf install -y vim-enhanced git ctags wl-clipboard python3
```

Debian / Ubuntu:

```bash
sudo apt update
sudo apt install -y vim-gtk3 git exuberant-ctags wl-clipboard python3
```

Check Vim features:

```bash
vim --version | grep -E 'termguicolors|clipboard|python3'
```

Need **+termguicolors**, **+python3**, **+clipboard_provider** (Wayland clipboard).

---

### Step 2 — Create folder structure

```bash
mkdir -p ~/.vim/autoload/airline/extensions/tabline/formatters
mkdir -p ~/.vim/after/plugin
mkdir -p ~/.vim/bundle
```

---

### Step 3 — Create `~/.vim/autoload/comment.vim`

*Toggle comment (`Ctrl+/`)*

```bash
vim ~/.vim/autoload/comment.vim
```

Paste everything below, then save (`:wq`):

```vim
" Toggle comment on current line or visual selection.

function! comment#toggle(mode) abort
  let l:cl = get(b:, 'comment_leader', '// ')
  if a:mode ==# 'v'
    let l:lnum = [line("'<"), line("'>")]
  else
    let l:lnum = [line('.'), line('.')]
  endif

  let l:all_commented = 1
  for l:l in range(l:lnum[0], l:lnum[1])
    let l:line = getline(l:l)
    if empty(trim(l:line))
      continue
    endif
    if l:line !~# '^\s*' . escape(l:cl, '.*\^$')
      let l:all_commented = 0
      break
    endif
  endfor

  for l:l in range(l:lnum[0], l:lnum[1])
    let l:line = getline(l:l)
    if empty(trim(l:line))
      continue
    endif
    if l:all_commented
      call setline(l:l, substitute(l:line, '^\V' . l:cl, '', ''))
    else
      call setline(l:l, substitute(l:line, '^', l:cl, ''))
    endif
  endfor
endfunction
```

---

### Step 4 — Create `~/.vim/autoload/gonav.vim`

*Go references list navigation*

```bash
vim ~/.vim/autoload/gonav.vim
```

Paste everything below, then save (`:wq`):

```vim
" Navigation helpers for vim-go location list (referrers, implements, etc.)

let g:gonav_focus_loclist = 0

function! gonav#referrers() abort
  let g:gonav_focus_loclist = 1
  call go#referrers#Referrers(-1)
endfunction

function! gonav#implements() abort
  let g:gonav_focus_loclist = 1
  call go#implements#Implements(-1)
endfunction

function! gonav#focus_loclist(...) abort
  for l:win in getwininfo()
    if l:win.loclist
      call win_gotoid(l:win.winid)
      normal! gg
      return
    endif
  endfor
  if len(getloclist(0)) > 0
    let l:height = min([len(getloclist(0)), get(g:, 'go_list_height', 15)])
    execute 'lopen ' . l:height
  endif
endfunction

function! gonav#close_list_window() abort
  if len(getloclist(0)) > 0
    lclose
  elseif len(getqflist()) > 0
    cclose
  endif
endfunction

function! gonav#jump_and_close() abort
  let l:idx = line('.')
  if len(getloclist(0)) > 0
    execute l:idx . 'll'
    lclose
  elseif len(getqflist()) > 0
    execute l:idx . 'cc'
    cclose
  endif
endfunction

function! gonav#on_quickfix_post() abort
  if g:gonav_focus_loclist
    let g:gonav_focus_loclist = 0
    call timer_start(0, function('gonav#focus_loclist'))
  endif
endfunction
```

---

### Step 5 — Create `~/.vim/autoload/typehint.vim`

*Ctrl+Space type/signature hints*

```bash
vim ~/.vim/autoload/typehint.vim
```

Paste everything below, then save (`:wq`):

```vim
" Show type / function signature on demand (Ctrl+Space).

let s:popup_id = 0
let s:popup_at = [0, 0, 0]

function! typehint#init() abort
  augroup typehint_popup
    autocmd!
    autocmd CursorMoved,CursorMovedI * call typehint#close_if_moved()
    autocmd InsertLeave,BufLeave,WinLeave * call typehint#close()
  augroup END
endfunction

function! typehint#show() abort
  if &filetype ==# 'go'
    call typehint#show_go()
  elseif &filetype ==# 'python'
    call typehint#show_python()
  else
    call typehint#echo('Type hints: supported in Go and Python only')
  endif
endfunction

function! typehint#show_go() abort
  if !exists('*go#config#GoplsEnabled') || !go#config#GoplsEnabled()
    call typehint#echo('gopls is not enabled')
    return
  endif
  let l:fname = expand('%:p')
  let [l:line, l:col] = go#lsp#lsp#Position()
  call go#lsp#Hover(l:fname, l:line, l:col, function('typehint#go_hover'))
endfunction

function! typehint#go_hover(msg) abort
  if empty(a:msg)
    call typehint#echo('No type info')
    return
  endif
  call typehint#popup(a:msg)
endfunction

function! typehint#show_python() abort
  if mode() =~# '[iR]'
    let l:prev = get(g:, 'jedi#show_call_signatures', 0)
    let g:jedi#show_call_signatures = 2
    python3 << ENDPY
try:
    import jedi_vim
    from jedi_vim import get_script, get_pos
    sigs = get_script().get_signatures(*get_pos())
    if sigs:
        jedi_vim.show_call_signatures(sigs)
    else:
        names = get_script().help(*get_pos())
        if not names:
            names = get_script().infer(*get_pos())
        if names:
            n = names[0]
            vim.current.buffer.vars['_typehint'] = [n.description]
            vim.command('call typehint#popup(get(b:, "_typehint", []))')
        else:
            vim.command('call typehint#echo("No type info found")')
except Exception as ex:
    vim.command('call typehint#echo(%s)' % repr(str(ex)))
ENDPY
    let g:jedi#show_call_signatures = l:prev
    return
  endif

  python3 << ENDPY
try:
    from jedi_vim import get_script, get_pos
    script = get_script()
    names = script.help(*get_pos())
    if not names:
        names = script.infer(*get_pos())
    if not names:
        vim.command('call typehint#echo("No type info found")')
    else:
        n = names[0]
        lines = [n.description]
        doc = n.docstring()
        if doc:
            lines.extend([''] + doc.split('\n')[:8])
        vim.current.buffer.vars['_typehint'] = lines
        vim.command('call typehint#popup(get(b:, "_typehint", []))')
except Exception as ex:
    vim.command('call typehint#echo(%s)' % repr(str(ex)))
ENDPY
endfunction

function! typehint#popup(lines) abort
  call typehint#close()
  if empty(a:lines)
    return
  endif
  if !exists('*popup_create')
    call typehint#echo(join(a:lines, ' '))
    return
  endif
  let l:row = mode() =~# '[iR]' ? 'cursor+1' : 'cursor+1'
  let s:popup_at = [bufnr('%'), line('.'), col('.')]
  let s:popup_id = popup_create(a:lines, {
        \ 'padding': [0, 1, 0, 1],
        \ 'mapping': 0,
        \ 'cursorline': 0,
        \ 'line': l:row,
        \ 'col': 'cursor',
        \ 'maxheight': 16,
        \ 'maxwidth': 100,
        \ 'wrap': 1,
        \ 'border': [1, 1, 1, 1],
        \ 'highlight': 'Pmenu',
        \ 'borderhighlight': 'PmenuSel',
        \ 'zindex': 300,
        \ })
endfunction

function! typehint#close() abort
  if s:popup_id > 0 && popup_exists(s:popup_id)
    call popup_close(s:popup_id)
  endif
  let s:popup_id = 0
  let s:popup_at = [0, 0, 0]
endfunction

function! typehint#close_if_moved() abort
  if s:popup_id == 0
    return
  endif
  if [bufnr('%'), line('.'), col('.')] != s:popup_at
    call typehint#close()
  endif
endfunction

function! typehint#echo(msg) abort
  echo 'typehint:' a:msg
endfunction
```

---

### Step 6 — Create `~/.vim/autoload/airline_tabline.vim`

*Tab labels — filename only*

```bash
vim ~/.vim/autoload/airline_tabline.vim
```

Paste everything below, then save (`:wq`):

```vim
" Shared tabline / statusline labels for airline.

function! airline_tabline#label(bufnr) abort
  let name = bufname(a:bufnr)
  if airline_tabline#is_fern(name)
    let label = 'Explorer'
  elseif empty(name)
    let label = '[No Name]'
  elseif name =~# '^term://'
    let label = substitute(name, '\(term:\)//.*:\(.*\)', '\1 \2', '')
  else
    let label = fnamemodify(name, ':t')
    if empty(label)
      let label = fnamemodify(name, ':p:t')
    endif
  endif
  return label
endfunction

function! airline_tabline#is_fern(name) abort
  return a:name =~# '^fern://'
endfunction

function! airline_tabline#setup_statusline() abort
  call airline#parts#define_function('file', 'airline_tabline#statusline_file')
endfunction

function! airline_tabline#statusline_file() abort
  let label = airline_tabline#label(bufnr('%'))
  if getbufvar('%', '&modified')
    let label .= get(g:, 'airline_symbols', {'modified': '+'})['modified']
  endif
  return label
endfunction

function! airline_tabline#refresh(...) abort
  if exists('*airline#extensions#tabline#buflist#invalidate')
    call airline#extensions#tabline#buflist#invalidate()
    call airline#extensions#tabline#buffers#invalidate()
    call airline#extensions#tabline#tabs#invalidate()
    call airline#extensions#tabline#redraw()
  endif
endfunction

" Tab label: prefer the open file over the Fern drawer in the same tab.
function! airline_tabline#tab_title(tabnr) abort
  for l:buf in tabpagebuflist(a:tabnr)
    if l:buf > 0 && !airline_tabline#is_fern(bufname(l:buf))
      return airline_tabline#label(l:buf)
    endif
  endfor
  for l:buf in tabpagebuflist(a:tabnr)
    if l:buf > 0
      return airline_tabline#label(l:buf)
    endif
  endfor
  return '[Empty]'
endfunction
```

---

### Step 7 — Create `~/.vim/autoload/airline/extensions/tabline/formatters/filename.vim`

*Airline tabline formatter*

```bash
vim ~/.vim/autoload/airline/extensions/tabline/formatters/filename.vim
```

Paste everything below, then save (`:wq`):

```vim
" Tabline formatter: filename only; Fern -> Explorer.

function! airline#extensions#tabline#formatters#filename#format(bufnr, buffers) abort
  return airline#extensions#tabline#formatters#default#wrap_name(
        \ a:bufnr,
        \ airline_tabline#label(a:bufnr))
endfunction
```

---

### Step 8 — Create `~/.vim/autoload/fern_tab.vim`

*Fern tab-drop + Enter expand/collapse*

```bash
vim ~/.vim/autoload/fern_tab.vim
```

Paste everything below, then save (`:wq`):

```vim
" Fern drawer: open files with tab drop (new tab, or jump if already open).

let s:Promise = vital#fern#import('Async.Promise')

function! fern_tab#open(...) abort
  return call('fern#mapping#call', [funcref('fern_tab#map_open')] + a:000)
endfunction

function! fern_tab#map_open(helper) abort
  let l:nodes = a:helper.sync.get_selected_nodes()
  let l:nodes = filter(copy(l:nodes), { -> v:val.bufname isnot# v:null })
  if empty(l:nodes)
    return s:Promise.reject('no node found which has bufname')
  endif
  try
    let l:winid = win_getid()
    let l:is_drawer = a:helper.sync.is_drawer()
    for l:node in l:nodes
      noautocmd call win_gotoid(l:winid)
      if l:is_drawer
        call fern#internal#locator#focus(winnr('#'))
      endif
      let l:path = fnamemodify(l:node.bufname, ':~:.')
      execute 'tab drop' fnameescape(l:path)
    endfor
    let l:winid_fern = win_getid()
    noautocmd call win_gotoid(l:winid)
    noautocmd call win_gotoid(l:winid_fern)
    return a:helper.async.update_marks([])
          \.then({ -> a:helper.async.remark() })
  catch
    return s:Promise.reject(v:exception)
  endtry
endfunction

function! fern_tab#focus() abort
  for l:win in getwininfo()
    if getwinvar(l:win.winid, '&filetype') ==# 'fern'
      call win_gotoid(l:win.winid)
      return
    endif
  endfor
  execute 'Fern . -drawer -reveal=%'
endfunction

function! fern_tab#init() abort
  nnoremap <buffer><silent> <Plug>(fern-action-open:tabdrop) :<C-u>call fern_tab#open()<CR>

  nmap <buffer> <Plug>(fern-action-open) <Plug>(fern-action-open:tabdrop)
  nmap <buffer><expr> <Plug>(fern-action-open-or-enter)
        \ fern#smart#leaf(
        \   "\<Plug>(fern-action-open:tabdrop)",
        \   "\<Plug>(fern-action-expand)",
        \   "\<Plug>(fern-action-collapse)",
        \ )
  nmap <buffer><expr> <Plug>(fern-action-open-or-expand)
        \ fern#smart#leaf(
        \   "\<Plug>(fern-action-open:tabdrop)",
        \   "\<Plug>(fern-action-expand)",
        \   "\<Plug>(fern-action-collapse)",
        \ )
  nmap <buffer> <Plug>(fern-action-open:tabedit) <Plug>(fern-action-open:tabdrop)
endfunction
```

---

### Step 9 — Create `~/.vim/autoload/fern_git_dim.vim`

*Dim red gitignored Fern entries*

```bash
vim ~/.vim/autoload/fern_git_dim.vim
```

Paste everything below, then save (`:wq`):

```vim
" Dim gitignored Fern nodes (red, muted — no [!!] badge).

let s:PROP_TYPE = 'fern_git_ignored'

function! fern_git_dim#init() abort
  if exists('s:ready')
    return
  endif
  let s:ready = 1
  call fern#hook#add('viewer:redraw', function('s:on_redraw'))
  call fern#hook#add('viewer:ready', function('s:on_redraw'))
  call fern#hook#add('viewer:highlight', function('s:on_highlight'))
  augroup fern_git_dim
    autocmd!
    autocmd ColorScheme * call fern_git_dim#highlight()
  augroup END
  call fern_git_dim#highlight()
  call s:ensure_prop_type()
endfunction

function! fern_git_dim#highlight() abort
  highlight FernGitIgnored ctermfg=131 guifg=#c4746e cterm=NONE gui=NONE
  if s:prop_type_exists(s:PROP_TYPE)
    call prop_type_change(s:PROP_TYPE, {'highlight': 'FernGitIgnored'})
  endif
endfunction

function! fern_git_dim#refresh(bufnr) abort
  call s:update_highlights(a:bufnr)
endfunction

function! s:on_highlight(...) abort
  call fern_git_dim#highlight()
endfunction

function! s:on_redraw(helper) abort
  if a:helper.fern.scheme !=# 'file'
    return
  endif
  " Delay until Fern (and fern-git-status async redraw) finishes updating the buffer.
  call timer_start(50, function('s:update_highlights', [a:helper.bufnr]), {'oneshot': v:true})
endfunction

function! s:update_highlights(bufnr, ...) abort
  if !bufexists(a:bufnr) || getbufvar(a:bufnr, '&filetype') !=# 'fern'
    return
  endif
  let fern = getbufvar(a:bufnr, 'fern', v:null)
  if fern is# v:null || empty(fern.visible_nodes)
    return
  endif

  let toplevel = s:git_toplevel(fern.root._path)
  if toplevel ==# ''
    return
  endif

  let nodes = fern.visible_nodes
  let check_paths = []
  let line_by_path = {}

  for i in range(len(nodes))
    let relpath = s:to_relpath(toplevel, nodes[i]._path)
    if relpath ==# '' || relpath ==# '.'
      continue
    endif
    if !has_key(line_by_path, relpath)
      let line_by_path[relpath] = []
    endif
    call add(line_by_path[relpath], i + 1)
    if index(check_paths, relpath) is# -1
      call add(check_paths, relpath)
    endif
  endfor

  if empty(check_paths)
    return
  endif

  let ignored = s:git_ignored_paths(toplevel, check_paths)
  if empty(ignored)
    return
  endif

  call s:ensure_prop_type()
  let modifiable_saved = getbufvar(a:bufnr, '&modifiable')
  call setbufvar(a:bufnr, '&modifiable', 1)
  try
    call s:clear_props(a:bufnr)
    for relpath in keys(ignored)
      if !has_key(line_by_path, relpath)
        continue
      endif
      for lnum in line_by_path[relpath]
        let text = getbufline(a:bufnr, lnum)
        if empty(text)
          continue
        endif
        let len = strlen(text[0])
        if len > 0
          call prop_add(lnum, 1, {
                \ 'bufnr': a:bufnr,
                \ 'type': s:PROP_TYPE,
                \ 'length': len,
                \})
        endif
      endfor
    endfor
  finally
    call setbufvar(a:bufnr, '&modifiable', modifiable_saved)
  endtry
endfunction

function! s:ensure_prop_type() abort
  if !exists('*prop_type_add') || s:prop_type_exists(s:PROP_TYPE)
    return
  endif
  call prop_type_add(s:PROP_TYPE, {'highlight': 'FernGitIgnored'})
endfunction

function! s:prop_type_exists(name) abort
  return exists('*prop_type_list') && index(prop_type_list({}), a:name) !=# -1
endfunction

function! s:clear_props(bufnr) abort
  if !exists('*prop_remove')
    return
  endif
  call prop_remove({'type': s:PROP_TYPE, 'bufnr': a:bufnr, 'all': v:true})
endfunction

function! s:git_toplevel(root) abort
  let out = trim(system(['git', '-C', a:root, 'rev-parse', '--show-toplevel']))
  return v:shell_error ? '' : out
endfunction

function! s:to_relpath(toplevel, path) abort
  let root = s:strip_slash(fnamemodify(a:toplevel, ':p'))
  let abspath = s:strip_slash(fnamemodify(a:path, ':p'))
  if abspath ==# root
    return '.'
  endif
  let prefix = root . '/'
  if abspath[:len(prefix) - 1] !=# prefix
    return ''
  endif
  return s:normalize_relpath(abspath[len(prefix):])
endfunction

function! s:strip_slash(path) abort
  let path = a:path
  while len(path) > 1 && path[-1:] ==# '/'
    let path = path[:-2]
  endwhile
  return path
endfunction

function! s:git_ignored_paths(toplevel, relpaths) abort
  let input = join(a:relpaths, "\n")
  let out = system(['git', '-C', a:toplevel, 'check-ignore', '--stdin'], input)
  if empty(trim(out))
    return {}
  endif
  let ignored = {}
  for path in split(out, "\n")
    if path !=# ''
      let ignored[s:normalize_relpath(path)] = 1
    endif
  endfor
  return ignored
endfunction

function! s:normalize_relpath(path) abort
  let path = fern#internal#filepath#to_slash(a:path)
  return path[-1:] ==# '/' ? path[:-2] : path
endfunction
```

---

### Step 10 — Create `~/.vim/after/plugin/wl_clipboard.vim`

*Wayland system clipboard*

```bash
vim ~/.vim/after/plugin/wl_clipboard.vim
```

Paste everything below, then save (`:wq`):

```vim
" Wayland system clipboard via wl-clipboard (Vim has +clipboard_provider only).

vim9script

if !has('clipboard_provider') || exists('g:loaded_wl_clipboard')
  finish
endif
g:loaded_wl_clipboard = 1

def Available(): bool
  return executable('wl-copy') && executable('wl-paste')
enddef

def Copy(reg: string, type: string, str: list<string>): void
  var args = 'wl-copy'
  if reg ==# '*'
    args ..= ' -p'
  endif
  system(args, str)
enddef

def Paste(reg: string): tuple<string, list<string>>
  var args = 'wl-paste --type text/plain;charset=utf-8'
  if reg ==# '*'
    args ..= ' -p'
  endif
  return ('', systemlist(args))
enddef

if Available()
  v:clipproviders['wl_clipboard'] = {
    available: Available,
    copy: {
      '+': Copy,
      '*': Copy,
    },
    paste: {
      '+': Paste,
      '*': Paste,
    },
  }
  set clipmethod=wl_clipboard
endif
```

---

### Step 11 — Create `~/.vim/after/plugin/airline_tabline.vim`

*Tabline refresh hooks*

```bash
vim ~/.vim/after/plugin/airline_tabline.vim
```

Paste everything below, then save (`:wq`):

```vim
" Tabline hooks (settings live in ~/.vimrc before colorscheme).

augroup airline_tabline_custom
  autocmd!
  autocmd User AirlineAfterInit call airline_tabline#setup_statusline()
  autocmd VimEnter * ++once call timer_start(0, function('airline_tabline#refresh'))
augroup END
```

---

### Step 12 — Create `~/.vimrc`

*Main Vim config (plugins, colors, keymaps)*

```bash
vim ~/.vimrc
```

Paste everything below, then save (`:wq`):

```vim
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
```

---

### Step 13 — Install Vundle

```bash
git clone https://github.com/VundleVim/Vundle.vim.git ~/.vim/bundle/Vundle.vim
```

---

### Step 14 — Install Vim plugins

```bash
vim +PluginInstall +qall
```

Or open Vim, run `:PluginInstall`, wait until done, then `:qa`.

---

### Step 15 — Go tools (if you use Go)

**With GVM:** install GVM; `.vimrc` loads it from `~/.gvm/scripts/gvm` automatically.

**Without GVM:** install Go, comment out `s:setup_gvm_env()` in `~/.vimrc`, then:

```bash
go install golang.org/x/tools/gopls@latest
go install golang.org/x/tools/cmd/goimports@latest
go install github.com/golangci/golangci-lint/cmd/golangci-lint@latest
```

Or inside Vim: `:GoInstallBinaries`

---

### Step 16 — Terminal font (Fern icons)

Install [JetBrainsMono Nerd Font](https://www.nerdfonts.com/font-downloads). WezTerm (`~/.config/wezterm/wezterm.lua`):

```lua
config.font = wezterm.font('JetBrainsMono Nerd Font')
config.font_size = 11.0
```

Restart the terminal.

---

### Step 17 — Verify

```bash
vim
```

Inside Vim:

```vim
:echo has('termguicolors')
:echo executable('wl-copy')
:PluginList
```

Open a Go or Python file — test Fern (`Ctrl+n`), CtrlP (`Space Space`), `Ctrl+Space` hints. First symbol search: `:TagsGenerate`.

---

### Platform notes

| Environment | Clipboard |
|-------------|----------|
| **Wayland** | Keep `wl_clipboard.vim`; needs `wl-copy` / `wl-paste` |
| **X11** | `wl_clipboard.vim` no-ops; use Vim with `+clipboard` or xclip |
| **macOS** | Replace Wayland clipboard plugin |

| Environment | Go |
|-------------|-----|
| **GVM** | No change if `~/.gvm` exists |
| **No GVM** | Remove `s:setup_gvm_env()` in `~/.vimrc` |

---

### Quick checklist

1. [ ] Step 1 — system packages
2. [ ] Step 2 — folders
3. [ ] Step 3 — `~/.vim/autoload/comment.vim`
4. [ ] Step 4 — `~/.vim/autoload/gonav.vim`
5. [ ] Step 5 — `~/.vim/autoload/typehint.vim`
6. [ ] Step 6 — `~/.vim/autoload/airline_tabline.vim`
7. [ ] Step 7 — `~/.vim/autoload/airline/extensions/tabline/formatters/filename.vim`
8. [ ] Step 8 — `~/.vim/autoload/fern_tab.vim`
9. [ ] Step 9 — `~/.vim/autoload/fern_git_dim.vim`
10. [ ] Step 10 — `~/.vim/after/plugin/wl_clipboard.vim`
11. [ ] Step 11 — `~/.vim/after/plugin/airline_tabline.vim`
12. [ ] Step 12 — `~/.vimrc`
13. [ ] Step 13 — Vundle clone
14. [ ] Step 14 — PluginInstall
15. [ ] Step 15 — Go tools
16. [ ] Step 16 — Nerd Font
17. [ ] Step 17 — Verify

---

## Notes

- **Shift+Shift** and **Ctrl+Tab** do not reach Vim in WezTerm; use **Space Space** for find and **Space nt** / **Space pt** for tabs instead.
- Whitespace is visible: tabs show as `→`, spaces as `·` (see `:set list` in `.vimrc`).
- Go tools run via **GVM**; Vim loads the active GVM environment on startup.
- When Vim keybindings change, update this file (`~/vimku.md`) to match.
- **Fern icons** need a [Nerd Font](https://www.nerdfonts.com/font-downloads) in WezTerm. You currently have regular JetBrains Mono — install **JetBrainsMono Nerd Font** (or MesloLGS Nerd Font), then in `~/.config/wezterm/wezterm.lua`:
  ```lua
  config.font = wezterm.font('JetBrainsMono Nerd Font')
  config.font_size = 11.0
  ```
  Restart WezTerm after installing the font.
