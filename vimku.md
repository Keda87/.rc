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

Copy-paste workflow to replicate this Vim setup elsewhere.  
**`.vimrc` alone is not enough** — custom scripts under `~/.vim/autoload/` and `~/.vim/after/` are not installed by Vundle.

### Custom files you must copy

These are **your** config (not downloaded by `:PluginInstall`):

```
~/.vimrc
~/vimku.md
~/.vim/autoload/comment.vim
~/.vim/autoload/fern_tab.vim
~/.vim/autoload/fern_git_dim.vim
~/.vim/autoload/airline_tabline.vim
~/.vim/autoload/airline/extensions/tabline/formatters/filename.vim
~/.vim/autoload/typehint.vim
~/.vim/autoload/gonav.vim
~/.vim/after/plugin/wl_clipboard.vim
~/.vim/after/plugin/airline_tabline.vim
```

Optional: `~/.vim/bundle/` (whole folder) — skips re-downloading plugins; omit if you prefer a fresh `:PluginInstall`.

Do **not** copy: `~/.vim/.netrwhist`, plugin docs/tags inside `bundle/`.

---

### Step 1 — On the **source** machine (pack config)

```bash
tar czf ~/vim-config.tgz \
  ~/.vimrc \
  ~/vimku.md \
  ~/.vim/autoload \
  ~/.vim/after
```

Copy the archive to the new machine (USB, `scp`, etc.):

```bash
scp ~/vim-config.tgz user@other-host:~/
```

---

### Step 2 — On the **new** machine (system packages)

Fedora / RHEL:

```bash
sudo dnf install -y vim-enhanced git ctags wl-clipboard python3
```

Debian / Ubuntu:

```bash
sudo apt update
sudo apt install -y vim-gtk3 git exuberant-ctags wl-clipboard python3
```

Vim should have **+termguicolors**, **Python 3** (jedi-vim), and **+clipboard_provider** (Wayland clipboard). Check:

```bash
vim --version | grep -E 'termguicolors|clipboard|python3'
```

---

### Step 3 — Unpack config

```bash
tar xzf ~/vim-config.tgz -C ~
```

---

### Step 4 — Install Vundle

```bash
git clone https://github.com/VundleVim/Vundle.vim.git ~/.vim/bundle/Vundle.vim
```

---

### Step 5 — Install Vim plugins

```bash
vim +PluginInstall +qall
```

Or open Vim and run `:PluginInstall`, wait until finished, then `:qa`.

---

### Step 6 — Go tools (if you use Go)

**Option A — GVM (same as this machine):** install GVM on the new machine; `.vimrc` loads it automatically from `~/.gvm/scripts/gvm`.

**Option B — system Go:** install Go, then inside Vim:

```vim
:GoInstallBinaries
```

Or manually:

```bash
go install golang.org/x/tools/gopls@latest
go install golang.org/x/tools/cmd/goimports@latest
go install github.com/golangci/golangci-lint/cmd/golangci-lint@latest
```

If you use system Go and **not** GVM, comment out or remove the `s:setup_gvm_env()` block at the top of `~/.vimrc`.

---

### Step 7 — Terminal font (Fern icons)

Install a [Nerd Font](https://www.nerdfonts.com/font-downloads) (e.g. JetBrainsMono Nerd Font).  
In WezTerm (`~/.config/wezterm/wezterm.lua`):

```lua
config.font = wezterm.font('JetBrainsMono Nerd Font')
config.font_size = 11.0
```

Restart the terminal after installing the font.

---

### Step 8 — Verify

```bash
vim
```

Inside Vim:

```vim
:echo has('termguicolors')
:echo executable('wl-copy')
:PluginList
```

Open a Go or Python project file — check Fern (`Ctrl+n`), autocomplete, and `Ctrl+Space` type hints.  
First time in a project for symbol search: `:TagsGenerate`.

---

### Platform notes

| Environment | Clipboard |
|-------------|-----------|
| **Wayland** (Fedora default) | Keep `~/.vim/after/plugin/wl_clipboard.vim`; needs `wl-copy` / `wl-paste` |
| **X11** | `wl_clipboard.vim` no-ops; use `set clipboard=unnamedplus` with `+clipboard` Vim, or install xclip |
| **macOS** | Replace Wayland clipboard plugin; use MacVim or Vim with `+clipboard` |

| Environment | Go |
|-------------|-----|
| **GVM** | No change if `~/.gvm` exists |
| **No GVM** | Remove/adjust `s:setup_gvm_env()` in `~/.vimrc`; ensure `gopls` is on `$PATH` |

---

### Quick checklist

1. [ ] Pack & copy `~/.vimrc`, `~/vimku.md`, `~/.vim/autoload/`, `~/.vim/after/`
2. [ ] Install vim, git, ctags, wl-clipboard, python3
3. [ ] `git clone` Vundle into `~/.vim/bundle/Vundle.vim`
4. [ ] `vim +PluginInstall +qall`
5. [ ] Go tools (`:GoInstallBinaries` or GVM)
6. [ ] Nerd Font in terminal
7. [ ] Smoke test: Fern, CtrlP, git gutter, Go/Python completion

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
