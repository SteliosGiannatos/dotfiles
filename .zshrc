# Set the directory we want to store zinit and plugins
ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"

# Download Zinit, if it's not there yet
if [ ! -d "$ZINIT_HOME" ]; then
   mkdir -p "$(dirname $ZINIT_HOME)"
   git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
fi

# Source/Load zinit
source "${ZINIT_HOME}/zinit.zsh"

#zsh plugins (zsh-syntax-highlighting is loaded at the very end)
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
# up/down search history for what's already typed (normal and application cursor mode)
bindkey "^[[A" history-search-backward
bindkey "^[[B" history-search-forward
bindkey "^[OA" history-search-backward
bindkey "^[OB" history-search-forward
# C-x C-e opens the current command in $EDITOR
autoload -U edit-command-line
zle -N edit-command-line
bindkey '^x^e' edit-command-line

# allow `# comments` in pasted commands
setopt interactive_comments

# History
HISTSIZE=50000
HISTFILE=~/.zsh_history
SAVEHIST=$HISTSIZE
setopt appendhistory
setopt sharehistory
setopt extended_history
setopt hist_ignore_space
setopt hist_ignore_all_dups
setopt hist_save_no_dups
setopt hist_ignore_dups
setopt hist_find_no_dups

# Completion styling
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' menu no
zstyle ':fzf-tab:*' use-fzf-default-opts yes
# preview files, folders and images for every completion (non-files show nothing)
zstyle ':fzf-tab:complete:*' fzf-preview 'fzf-preview $realpath'

# fzf: catppuccin mocha colors (transparent bg), file/folder/image preview on everything
export FZF_DEFAULT_OPTS=" \
--color=bg+:#313244,bg:-1,spinner:#f5e0dc,hl:#f38ba8 \
--color=fg:#cdd6f4,header:#f38ba8,info:#cba6f7,pointer:#f5e0dc \
--color=marker:#b4befe,fg+:#cdd6f4,prompt:#cba6f7,hl+:#f38ba8 \
--color=selected-bg:#45475a,border:#6c7086,label:#cdd6f4 \
--preview 'fzf-preview {}'"
# history search has nothing to preview
export FZF_CTRL_R_OPTS="--preview-window hidden"
if command -v fd >/dev/null; then
    export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git'
    export FZF_CTRL_T_COMMAND='fd --hidden --follow --exclude .git'
    export FZF_ALT_C_COMMAND='fd --type d --hidden --follow --exclude .git'
fi

# install starship
eval "$(starship init zsh)"

#Aliases
#ls Alias
alias ll='ls -alF --color'
alias la='ls -A --color'
alias l='ls -CF --color'

#bat Alias (theme matches the rest of the setup; also used by fzf previews)
export BAT_THEME='Catppuccin Mocha'
alias cat='bat'

#nvim alias
alias vim=nvim

# show images in the terminal (kitty graphics protocol; works inside tmux too)
img() {
    if command -v kitten >/dev/null; then
        kitten icat ${TMUX:+--unicode-placeholder} "$@"
    elif command -v chafa >/dev/null; then
        chafa "$@"
    else
        echo "img: install kitty-kitten (or chafa)" >&2
        return 1
    fi
}

# Activate the nearest venv/.venv (this folder or a parent) on cd, and deactivate it
# when leaving the project. Venvs activated by hand are left alone.
# (chpwd hook so it also works with z/zoxide, pushd, etc.)
auto_venv() {
    local dir=$PWD venv=
    while [[ -n $dir ]]; do
        if [[ -f $dir/.venv/bin/activate ]]; then venv=$dir/.venv; break; fi
        if [[ -f $dir/venv/bin/activate ]]; then venv=$dir/venv; break; fi
        [[ $dir == / ]] && break
        dir=${dir:h}
    done

    # a venv activated by hand: leave it alone
    [[ -n $VIRTUAL_ENV && $VIRTUAL_ENV != "$_AUTO_VENV_ENV" ]] && return
    # still inside the same project
    [[ $venv == "$_AUTO_VENV" ]] && return

    if [[ -n $VIRTUAL_ENV ]] && typeset -f deactivate >/dev/null; then
        deactivate
    fi
    unset _AUTO_VENV _AUTO_VENV_ENV
    if [[ -n $venv ]]; then
        source "$venv/bin/activate"
        _AUTO_VENV=$venv
        _AUTO_VENV_ENV=$VIRTUAL_ENV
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
export PNPM_HOME="$HOME/.local/share/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME/bin:"*) ;;
  *) export PATH="$PNPM_HOME/bin:$PATH" ;;
esac
# pnpm end

# zoxide replaces cd: `cd dotf` jumps to ~/dotfiles from anywhere, `cdi` picks from a list
eval "$(zoxide init zsh --cmd cd)"

# must come after everything that defines widgets (fzf, edit-command-line, ...)
zinit light zsh-users/zsh-syntax-highlighting
