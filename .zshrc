# Set the directory we want to store zinit and plugins
ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"

# Download Zinit, if it's not there yet
if [ ! -d "$ZINIT_HOME" ]; then
   mkdir -p "$(dirname $ZINIT_HOME)"
   git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
fi

# Source/Load zinit
source "${ZINIT_HOME}/zinit.zsh"

#zsh plugins
zinit light zsh-users/zsh-syntax-highlighting
zinit light zsh-users/zsh-completions
zinit light zsh-users/zsh-autosuggestions
zinit light Aloxaf/fzf-tab

# Alias Snippets
zinit snippet OMZL::git.zsh
zinit snippet OMZP::git
zinit snippet OMZP::sudo
zinit snippet OMZP::command-not-found

# Automatically load completions
autoload -U compinit && compinit

zinit cdreplay -q

# Keybinds
# emacs mode
bindkey -e
bindkey '^p' history-search-backward
bindkey '^n' history-search-forward
bindkey '^[w' kill-region
bindkey "^[[1;5C" forward-word
bindkey "^[[1;5D" backward-word
bindkey "^[[3~" delete-char
bindkey "^[[H" beginning-of-line
bindkey "^[[F" end-of-line
bindkey "^[[1;3C" forward-word
bindkey "^[[1;3D" backward-word
bindkey "^H" backward-kill-word
bindkey "^[[3;5~" kill-word

# History
HISTSIZE=10000
HISTFILE=~/.zsh_history
SAVEHIST=$HISTSIZE
setopt appendhistory
setopt sharehistory
setopt hist_ignore_space
setopt hist_ignore_all_dups
setopt hist_save_no_dups
setopt hist_ignore_dups
setopt hist_find_no_dups

# Completion styling
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' menu no
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'ls --color $realpath'

# install starship
eval "$(starship init zsh)"

#Aliases
#ls Alias
alias ll='ls -alF --color'
alias la='ls -A --color'
alias l='ls -CF --color'

#fzf Alias
alias fzf="fzf --preview='bat --color=always --style=numbers {}'"

#ripgrep Alias
alias grep='rg'

#bat Alias
alias cat='bat'

#nvim alias
alias vim=nvim

# Automatically activate a virtual environment when entering a directory that has one
# (chpwd hook so it also works with z/zoxide, pushd, etc.)
auto_venv() {
    if [ -d "$PWD/venv" ]; then
        source "$PWD/venv/bin/activate"
    elif [ -d "$PWD/.venv" ]; then
        source "$PWD/.venv/bin/activate"
    fi
}
autoload -U add-zsh-hook
add-zsh-hook chpwd auto_venv
auto_venv

alias t="tmux"

#editor
export EDITOR='nvim'
export VISUAL='nvim'

# Path Exports
# keep PATH entries unique (nested shells / tmux would otherwise duplicate them)
typeset -U path PATH
path=(
    "$HOME/.local/bin"
    $path
    /usr/local/go/bin
    "$HOME/go/bin"
    "$HOME/.cargo/bin"
)

#nvm
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

#evals
eval "$(fzf --zsh)"

# pnpm
export PNPM_HOME="/home/stelios/.local/share/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME/bin:"*) ;;
  *) export PATH="$PNPM_HOME/bin:$PATH" ;;
esac
# pnpm end

eval "$(zoxide init zsh)"
