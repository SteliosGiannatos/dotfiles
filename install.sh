#!/usr/bin/env bash
# Set up these dotfiles on a Fedora machine. Safe to run again: it skips what's done.
#   cd ~/dotfiles && ./install.sh
set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
step() { printf '\n\033[1;35m==> %s\033[0m\n' "$*"; }

step "Enabling COPR repos (neovim nightly, starship)"
sudo dnf install -y dnf-plugins-core
for copr in agriffis/neovim-nightly atim/starship; do
    if ! dnf repolist --enabled 2>/dev/null | grep -q "copr:.*:${copr/\//:}"; then
        sudo dnf copr enable -y "$copr"
    fi
done

step "Installing packages"
sudo dnf install -y \
    zsh tmux neovim starship git stow curl unzip \
    fzf fd-find ripgrep bat zoxide \
    chafa kitty-kitten ImageMagick wl-clipboard \
    make gcc \
    qview

# Node: only if there is none. `nodejs` conflicts with an installed nodejsNN package,
# and without weak dependencies it doesn't drag npm in.
if ! command -v node >/dev/null; then
    sudo dnf install -y --setopt=install_weak_deps=False nodejs
fi

# pnpm: Mason installs Node-based language servers with it (see .config/nvim/bin/mason-npm)
if ! command -v pnpm >/dev/null; then
    sudo dnf install -y pnpm
fi

step "Linking dotfiles into \$HOME (stow)"
cd "$DOTFILES"
stow --restow --target="$HOME" .

step "Refreshing font cache"
fc-cache -f >/dev/null

step "Installing tmux plugins"
if [[ ! -d ~/.tmux/plugins/tpm ]]; then
    git clone --depth 1 https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
fi
~/.tmux/plugins/tpm/bin/install_plugins >/dev/null
~/.tmux/plugins/tpm/bin/update_plugins all >/dev/null

step "Installing Neovim plugins (versions from lazy-lock.json)"
nvim --headless "+Lazy! restore" +qa

step "Making qView the default image viewer"
QVIEW=com.interversehq.qView.desktop
# every image type qView says it can open (from its .desktop file)
for mime in $(grep -h '^MimeType=' "/usr/share/applications/$QVIEW" | cut -d= -f2 | tr ';' ' '); do
    xdg-mime default "$QVIEW" "$mime"
done
echo "$(xdg-mime query default image/png) opens images."

step "Setting zsh as the login shell"
if [[ "$(getent passwd "$USER" | cut -d: -f7)" != "$(command -v zsh)" ]]; then
    chsh -s "$(command -v zsh)"
    echo "Log out and back in for this to take effect."
else
    echo "Already zsh."
fi

if ! command -v ghostty >/dev/null; then
    step "Ghostty is not installed"
    echo "Install it yourself (see https://ghostty.org/docs/install/binary), then reload it."
fi

step "Done"
echo "zsh plugins install themselves the first time you open a new shell."
echo "If tmux is already running: tmux kill-server, then start it again."
