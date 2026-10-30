# Dot Files

My terminal setup: **Ghostty** → **tmux** → **zsh**, with **Neovim** as the editor.
Everything uses Catppuccin Mocha (Ghostty, tmux and Neovim), and the configs are linked into `$HOME` with GNU Stow.

- [What's inside](#whats-inside)
- [Dependencies](#dependencies)
- [Installation](#installation)
- [Updating another machine](#updating-another-machine)
- [Tool notes](#tool-notes)
- [Cheat sheet](#cheat-sheet)
  - [zsh](#zsh)
  - [tmux](#tmux)
  - [Neovim](#neovim)
  - [Ghostty](#ghostty)
- [Troubleshooting](#troubleshooting)

## What's inside

| Path | What it is |
| --- | --- |
| `.zshrc` | zsh: zinit plugins, keybinds, history, aliases, auto-venv, PATH |
| `.tmux.conf` | tmux: `C-e` prefix, Catppuccin status bar, floating session picker |
| `.config/ghostty/config` | Ghostty: theme, font, opacity, split/tab keys |
| `.config/ghostty/themes/` | Ghostty theme copied into the repo (see [Ghostty](#ghostty-1)) |
| `.config/nvim/` | Neovim: lazy.nvim, LSP, Telescope, Harpoon, Oil, … |
| `.config/starship.toml` | Starship prompt |
| `.local/bin/fzf-preview` | Preview script for fzf / fzf-tab: folders, text (bat) and images |
| `.fonts/` | JetBrains Mono (NL), FiraCode Nerd Font, Intone Mono Nerd Font |
| `.bashrc` | Fallback bash config |

## Dependencies

- [Ghostty](https://ghostty.org)
- [tmux](https://github.com/tmux/tmux) **3.8+** (the session picker uses floating panes and `tree-mode-*` options)
- zsh
- [Neovim](https://neovim.io) (recent; the LSP config uses `vim.lsp.config`)
- [Stow](https://www.gnu.org/software/stow/)
- [fzf](https://github.com/junegunn/fzf)
- [ripgrep](https://github.com/BurntSushi/ripgrep) (`rg`)
- [bat](https://github.com/sharkdp/bat)
- [fd](https://github.com/sharkdp/fd)
- [zoxide](https://github.com/ajeetdsouza/zoxide)
- [starship](https://starship.rs)
- `wl-clipboard` (tmux-yank copies through `wl-copy` on Wayland)
- `kitty-kitten` (`kitten icat`: real images in Ghostty, fzf and `img`) and `chafa` (fallback block-art images)
- ImageMagick (`magick`, used by Neovim's image previews)
- `make` and a C compiler (for telescope-fzf-native and LuaSnip)

zinit installs the zsh plugins on first launch, and lazy.nvim installs the Neovim plugins the first time you open `nvim`.

## Installation

```bash
git clone https://github.com/SteliosGiannatos/dotfiles ~/dotfiles
cd ~/dotfiles
```

```bash
sudo dnf install stow zsh   # or: sudo apt install stow zsh
sudo dnf install fzf ripgrep bat fd-find zoxide chafa kitty-kitten ImageMagick wl-clipboard
chsh -s "$(which zsh)"
```

Install the rest of the [dependencies](#dependencies), then link everything into `$HOME`:

```bash
stow .
```

Install the tmux plugin manager, then start tmux and press `C-e I` (prefix + capital I) to install the plugins:

```bash
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
```

If `stow` complains about existing files, move the originals out of the way (for example an existing `~/.zshrc`) and run it again.

## Updating another machine

```bash
cd ~/dotfiles && git pull
stow .                 # links any new files/folders (e.g. ghostty/themes)
```

Then in tmux:

- Press `C-e U` to update the plugins, or `C-e I` after a plugin's version tag changed.
- If the status bar looks wrong after a plugin upgrade, restart tmux with `tmux kill-server`. resurrect/continuum brings your sessions back.

## Tool notes

### Ghostty

- Theme `dotfiles-catppuccin-mocha` is a copy kept in `.config/ghostty/themes/`.
  Ghostty versions spell built-in theme names differently (`Catppuccin Mocha` vs `catppuccin-mocha`), but every version checks `~/.config/ghostty/themes/` first, so one config works everywhere.
- Font: JetBrains Mono NL 14. Background opacity 0.9; unfocused splits fade to 0.7.
- A little window padding, and the mouse pointer hides while you type.
- Shell integration is on for `title` and off for `sudo`.
- `C-Enter` maximizes instead of going fullscreen. Real fullscreen (`F11`) loses the transparency on GNOME, and Ghostty has no setting for it.

### tmux

- **Prefix is `C-e`.** Press `C-e C-e` to send a real `C-e` (end of line) to the shell.
- Status bar on top: [catppuccin/tmux](https://github.com/catppuccin/tmux) v2.3.2, Mocha flavour, rounded window pills, with session on the left and folder + host on the right. The session pill turns red while the prefix is active.
- Windows and panes start at 1, and windows renumber when one closes.
- Mouse on, 50k lines of scrollback, vi keys in copy mode.
- `escape-time 10` (0 can split escape sequences), `extended-keys on` (apps can tell `C-i`/`Tab` apart), `set-clipboard on` (nvim and SSH sessions can copy to the clipboard via OSC 52).
- resurrect also restores what was on screen in each pane.
- **Session picker** (`C-e w`): a centered floating popup listing every project collapsed. It supports vim-style scrolling, `=` to expand, and `r` to rename. See the [cheat sheet](#session-picker-c-e-w--c-e-s).
- `allow-passthrough on` lets images (kitty graphics protocol) reach Ghostty from inside tmux.
- Plugins: tpm, tmux-resurrect, tmux-continuum (auto-save, restores on start), tmux-yank, catppuccin.
- Workarounds needed on tmux 3.8, kept in `.tmux.conf`:
  - `@catppuccin_status_background` must not be `"none"`. tmux 3.8 rejects `fg=none`, which breaks the rounded window caps.
  - `window-status-current-style default`: 3.8 underlines the current window by default.

### zsh

- Plugins via [zinit](https://github.com/zdharma-continuum/zinit): syntax highlighting, completions, autosuggestions, [fzf-tab](https://github.com/Aloxaf/fzf-tab), plus the Oh My Zsh `git`, `sudo` and `command-not-found` snippets.
- Emacs keymap (`bindkey -e`).
- History: 50k entries with timestamps, shared between sessions, no duplicates. Commands starting with a space are not saved.
- Completion is case-insensitive and uses fzf-tab menus. `cd` completion previews the folder contents.
- **Auto venv:** entering a project with `.venv/` or `venv/` (in that folder or any parent) activates it, and leaving the project deactivates it. A venv you activated by hand is left alone.
- **fzf everywhere has previews:** plain `fzf`, `C-t`, `M-c` and Tab completion preview folders (listing), text files (bat, Catppuccin Mocha) and **images** (real images through `kitten icat`, or chafa block art). Non-file input like `git branch | fzf` just shows an empty preview. File lists come from `fd` (hidden files included, `.git` skipped).
- fzf uses Catppuccin Mocha colours with a transparent background.
- **`img file.png`** shows an image right in the terminal, including inside tmux.
- `#` comments work in pasted commands (`interactive_comments`).
- `EDITOR`/`VISUAL` = `nvim`.
- PATH includes `~/.local/bin`, Go, `~/go/bin`, Cargo, pnpm. nvm loads if it's installed.

### Neovim

- Plugin manager: lazy.nvim. Colourscheme: catppuccin-mocha with a transparent background.
- LSP via mason + mason-lspconfig, auto-installed: `bashls gopls jsonls lua_ls marksman pyright ts_ls html`.
  `gopls` builds with `-tags=integration` so integration tests get analyzed.
- Completion: nvim-cmp + LuaSnip + friendly-snippets.
- **Images:** snacks.nvim's image module draws real images, both when you open an image file (or press Enter on one in Oil) and in Telescope's preview.
- Also: Telescope (+ fzf-native), Harpoon 2, Oil (replaces netrw, deletes to trash), Fugitive, Gitsigns, Undotree, Treesitter + context, nvim-go (struct tags), indent guides, auto-pairs, autoread, log highlighting, lualine.
- Treesitter handles highlighting **and** indentation (auto-indent on Enter/`o`/`=`) for every language with a parser.
- Editing: 4-space indent, relative numbers, no wrap, persistent undo in `~/.vim/undodir`, a column marker at 80, `scrolloff` 8.

### Starship

The prompt lives in `.config/starship.toml`: OS icon, user, path, git branch, language versions (Python also shows the active venv), docker context and time, drawn as a coloured powerline.

---

## Cheat sheet

Notation: `C-x` = Ctrl+x, `M-x` = Alt+x, `S-x` = Shift+x, `<leader>` = Space (in Neovim).
In tmux, `C-e x` means press the prefix `C-e`, let go, then press `x`.

### zsh

#### Line editing (emacs mode)

| Key | Action |
| --- | --- |
| `C-a` / `Home` | Start of line |
| `C-e C-e` / `End` | End of line (`C-e` alone is the tmux prefix) |
| `C-Left` / `M-Left` | Back one word |
| `C-Right` / `M-Right` | Forward one word |
| `C-Backspace` (`C-h`) | Delete previous word |
| `C-Delete` | Delete next word |
| `Delete` | Delete character |
| `C-w` | Delete previous word (to whitespace) |
| `C-u` | Delete the whole line |
| `C-k` | Delete to end of line |
| `C-y` | Paste what was last deleted |
| `M-w` | Cut the region (between mark and cursor) |
| `C-_` | Undo |
| `C-l` | Clear screen |
| `C-x C-e` | Edit the current command in nvim; save and quit to run it |

#### History & search

| Key | Action |
| --- | --- |
| `C-p` / `C-n` / `↑` / `↓` | Previous / next history entry **starting with what you've typed** |
| `C-r` | fzf search through history |
| `C-t` | fzf pick files/dirs (with preview) and paste the paths |
| `M-c` | fzf pick a directory (with preview) and `cd` into it |
| `Esc Esc` | Put `sudo` in front of the current (or previous) command |
| ` command` | A leading space keeps the command out of history |

#### Autosuggestions (grey text)

| Key | Action |
| --- | --- |
| `→` / `End` / `C-f` | Accept the whole suggestion |
| `M-f` / `C-Right` | Accept the next word |

#### Completion (fzf-tab)

| Key | Action |
| --- | --- |
| `Tab` | Open the completion menu in fzf |
| type | Filter the candidates |
| `Enter` | Accept |
| `C-Space` | Multi-select |
| `Tab` / `S-Tab` (in the menu) | Next / previous candidate |
| `F1` / `F2` | Switch between completion groups |

#### Navigation (zoxide)

| Command | Action |
| --- | --- |
| `z foo` | Jump to the most-used directory matching `foo` |
| `z foo bar` | Match both words |
| `zi` | Pick interactively with fzf |
| `z -` | Previous directory |

#### Aliases

| Alias | Runs |
| --- | --- |
| `t` | `tmux` |
| `vim` | `nvim` |
| `cat` | `bat` |
| `img file` | Show an image in the terminal |
| `ll` / `la` / `l` | `ls -alF` / `ls -A` / `ls -CF` (coloured) |

Common git aliases from Oh My Zsh (`alias | grep git` lists all of them):

| Alias | Runs |
| --- | --- |
| `g` | `git` |
| `gst` | `git status` |
| `ga` / `gaa` | `git add` / `git add --all` |
| `gc` / `gcmsg` | `git commit --verbose` / `git commit --message` |
| `gco` / `gcb` | `git checkout` / `git checkout -b` |
| `gsw` / `gswc` | `git switch` / `git switch -c` |
| `gd` / `gds` | `git diff` / `git diff --staged` |
| `gl` / `gp` | `git pull` / `git push` |
| `gpsup` | push and set upstream for the current branch |
| `glog` / `glola` | pretty one-line log / with all branches |
| `gsta` / `gstp` | `git stash push` / `git stash pop` |
| `grb` / `grbi` | `git rebase` / `git rebase -i` |

### tmux

Prefix: **`C-e`**

#### Sessions & the picker

| Key | Action |
| --- | --- |
| `t new -s name` | (shell) start a named session |
| `t a` | (shell) attach to the last session |
| `C-e w` | **Project picker:** all sessions, collapsed |
| `C-e s` | Picker with each session expanded to show its windows |
| `C-e $` | Rename the current session |
| `C-e (` / `C-e )` | Previous / next session |
| `C-e L` | Last session |
| `C-e d` | Detach |
| `C-e F5` | Save sessions now (resurrect; continuum also saves automatically) |
| `C-e F9` | Restore saved sessions |

##### Session picker (`C-e w` / `C-e s`)

| Key | Action |
| --- | --- |
| `j` `k` / `↑` `↓` | Move |
| `C-d` / `C-u` | Half page down / up |
| `C-f` / `C-b` | Full page down / up |
| `=` | Expand the selected session (same as `+`, without Shift) |
| `-` | Collapse |
| `M-+` / `M--` | Expand / collapse everything |
| `Enter` | Switch to it |
| `r` | Rename the selected session (prompt at the bottom) |
| `0`–`9`, `M-a`… | Jump straight to the item with that label |
| `C-s` / `n` / `N` | Search by name / next / previous |
| `f` / `c` | Filter with a format / clear the filter |
| `x` | Kill the selected item (asks first) |
| `t` / `T` / `C-t` | Tag / untag all / tag all (`X` kills tagged) |
| `v` | Toggle preview |
| `O` | Change sort order |
| `Esc` / `q` / `C-c` / click outside | Close |

#### Windows

| Key | Action |
| --- | --- |
| `C-e c` | New window |
| `C-e ,` | Rename window |
| `C-e 1`…`9` | Go to window N |
| `C-e n` / `C-e p` | Next / previous window |
| `C-e &` | Kill window |
| `C-e Tab` / `C-e S-Tab` | tmux 3.8 quick switcher (floating, bottom) for windows / sessions |

#### Panes

| Key | Action |
| --- | --- |
| `C-e %` | Split left/right |
| `C-e "` | Split top/bottom |
| `C-e *` | New **floating** pane (tmux 3.8) |
| `C-e h` `j` `k` `l` | Move to the pane left / down / up / right |
| `C-e ←↑↓→` | Same, with arrows |
| `C-e z` | Zoom / unzoom pane |
| `C-e x` | Kill pane |
| `C-e !` | Turn the pane into its own window |
| `C-e Space` | Cycle layouts |
| `C-e {` / `C-e }` | Swap pane with previous / next |
| `C-e C-←↑↓→` | Resize |
| `C-e q` | Show pane numbers |
| mouse | Click to focus, drag borders to resize, `C-drag` to make a floating pane, right-click for menus |

#### Copy mode (vi keys)

| Key | Action |
| --- | --- |
| `C-e [` | Enter copy mode (scrolling with the mouse wheel also enters it) |
| `h j k l`, `w b e`, `C-u C-d`, `g G` | Move like vim |
| `/` / `?` | Search forward / back (`n` / `N` to repeat) |
| `v` | Start selection |
| `C-v` | Toggle rectangle selection |
| `y` | Copy to the system clipboard and exit |
| `Y` | Copy and paste it straight into the command line |
| mouse drag | Select and copy to the clipboard |
| `q` / `Esc` | Exit |
| `C-e ]` | Paste the tmux buffer |
| `C-e y` | (normal mode) copy the current command line to the clipboard |
| `C-e Y` | (normal mode) copy the pane's working directory |

#### Misc

| Key | Action |
| --- | --- |
| `C-e r` | Reload `~/.tmux.conf` |
| `C-e :` | tmux command prompt |
| `C-e ?` | List every key binding |
| `C-e I` / `C-e U` | Install / update plugins (tpm) |
| `C-e M-u` | Remove plugins no longer in the config |
| `C-e t` | Big clock |

### Neovim

Leader: **Space**

#### Files & navigation

| Key | Action |
| --- | --- |
| `-` / `<leader>pv` | Open Oil (file explorer) in the current file's directory |
| `<leader>pf` | Telescope: find files (includes hidden, skips `.git`; images preview as images) |
| `C-p` | Telescope: git files (all files when not in a repo) |
| `<leader>ps` | Telescope: grep for a string (prompts `Grep >`) |
| `<leader>vh` | Telescope: help tags |
| `<leader>a` | Harpoon: add file |
| `<leader>e` | Harpoon: menu |
| `C-h` `C-j` `C-k` `C-l` | Harpoon: jump to file 1 / 2 / 3 / 4 |
| `<leader>u` | Toggle Undotree |

Inside Oil: `Enter` open, `-` parent directory, `_` cwd, `g?` help, edit the buffer to rename/create/delete and `:w` to apply (deletes go to the trash).
Inside Telescope: `C-n`/`C-p` move, `C-x`/`C-v`/`C-t` open in split/vsplit/tab, `C-q` send results to the quickfix list.

#### Editing

| Key | Action |
| --- | --- |
| `J` / `K` (visual) | Move the selected lines down / up |
| `J` (normal) | Join lines, cursor stays put |
| `<leader>p` (visual) | Paste over the selection **without** losing the register |
| `<leader>y` / `<leader>Y` | Yank to the system clipboard (selection, motion / line) |
| `<leader>d` | Delete without touching registers |
| `<leader>s` | Search & replace the word under the cursor across the file |
| `<leader>f` | Format the buffer with the LSP |
| `<leader><leader>` | Source the current file |
| `C-d` / `C-u` / `n` / `N` / `G` / `gg` | Same as normal, but the cursor stays centered |
| `Q` | Disabled |

#### LSP (when a language server is attached)

| Key | Action |
| --- | --- |
| `gd` | Go to definition |
| `K` | Hover docs |
| `<leader>vrr` | References |
| `<leader>vrn` | Rename symbol |
| `<leader>vca` | Code action |
| `<leader>vd` | Show the diagnostic in a float |
| `]d` / `[d` | Next / previous diagnostic |
| `<leader>vws` | Workspace symbol search |
| `C-s` (insert) | Signature help |

#### Completion (insert mode)

| Key | Action |
| --- | --- |
| `C-n` / `C-p` | Next / previous item |
| `C-y` | Confirm |
| `C-Space` | Open the completion menu |

#### Git

| Key | Action |
| --- | --- |
| `<leader>gs` | Fugitive status (`s` stage, `u` unstage, `=` diff, `cc` commit, `g?` help) |
| `<leader>pg` | Gitsigns: preview the hunk under the cursor |

#### Go

| Key | Action |
| --- | --- |
| `<leader>gtt` | Add `json,xml,yaml,csv` tags to the struct (or visual selection) |
| `<leader>gtc` | Clear struct tags |
| `<leader>rg` | Save and `go run` the current file |

#### Run & lists

| Key | Action |
| --- | --- |
| `<leader>rp` | Save and run the current file with `python` |
| `<leader>k` / `<leader>j` | Next / previous location-list item |
| `]q` / `[q` | Next / previous quickfix item (e.g. after `C-q` in Telescope) |

### Ghostty

Custom bindings from `.config/ghostty/config` come first, then the useful defaults.

| Key | Action |
| --- | --- |
| `C-S-w` | Close window |
| `C-S-↑ ↓ ← →` | Move to the split in that direction |
| `C-S-]` / `C-S-[` | Next / previous tab |
| `C-S-t` | New tab |
| `C-S-n` | New window |
| `C-S-o` / `C-S-e` | Split right / down |
| `C-S-Enter` | Zoom the current split |
| `C-Enter` | Maximize with the titlebar hidden (keeps transparency) |
| `F11` | Real fullscreen (GNOME makes it opaque) |
| `M-1`…`M-9` | Go to tab N |
| `C-S-c` / `C-S-v` | Copy / paste |
| `C-=` / `C--` / `C-0` | Bigger / smaller / reset font |
| `C-S-f` | Search the scrollback |
| `S-PageUp` / `S-PageDown` | Scroll a page |
| `C-S-,` | Reload the config |
| `C-S-i` | Toggle the inspector |

Run `ghostty +list-keybinds` to see every binding.

---

## Troubleshooting

**Ghostty says the theme can't be found.** Run `stow .` again so `~/.config/ghostty/themes` gets linked.

**tmux status bar looks broken (square pills, odd colours, underlined window).**
1. Check `tmux -V` is 3.8+ and the plugin is v2.3.2: `git -C ~/.tmux/plugins/tmux describe --tags`.
2. If it's older, delete `~/.tmux/plugins/tmux` and press `C-e I`.
3. Restart with `tmux kill-server`. Catppuccin only sets options that aren't set yet, so leftovers from an old version survive `C-e r`.

**Images don't show (in `img`, fzf or Telescope).** Check `kitten` is installed (`kitty-kitten`) and `tmux show -g allow-passthrough` is `on`. Outside Ghostty/kitty, fzf falls back to chafa block art.

**Icons show as boxes.** Use a Nerd Font, or rely on Ghostty's built-in Nerd Font symbol fallback. The repo's `.fonts/` folder has some, so run `fc-cache -f` after stowing.

**`C-e` doesn't go to end of line.** It's the tmux prefix. Press it twice, or use `End`.

**Picker keys `=`, `r`, `C-d`, `C-u` lag slightly.** They're bound globally so they can tell whether the picker is open. Outside the picker they're passed straight through to the shell or editor.
