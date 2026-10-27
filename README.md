# Dot Files

The main Dependences are:

- Ghostty
- fzf
- Stow
- tmux
- neovim
- ripgrep (rg)
- bat
- fd

`The shell config targets zsh (plugins are managed by zinit and install themselves on first launch).`

## Installation

```bash
git clone https://github.com/SteliosGiannatos/dotfiles ~/dotfiles
cd ~/dotfiles
```

```bash
sudo dnf install stow zsh   # or: sudo apt install stow zsh
```

```bash
chsh -s "$(which zsh)"
```

- The rest of the Dependences

```bash
stow .
```

```bash
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
```

prefix + I inside tmux to install plugins
