# Remove inherited Oh My Zsh environment
unset ZSH ZSH_CUSTOM
fpath=(${fpath:#$HOME/.oh-my-zsh*})

# Remove duplicate paths
typeset -U path PATH fpath

# Shared configuration
source "$HOME/.config/shell/exports.sh"
source "$HOME/.config/shell/aliases.sh"

# History
HISTFILE="$HOME/.zsh_history"
HISTSIZE=10000
SAVEHIST=10000

setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_REDUCE_BLANKS
setopt SHARE_HISTORY

# Shell behavior
setopt AUTO_CD
setopt INTERACTIVE_COMMENTS
setopt CORRECT
setopt AUTO_MENU
setopt COMPLETE_IN_WORD
setopt ALWAYS_TO_END

# Completion
autoload -Uz compinit

# Homebrew zsh-completions
if command -v brew >/dev/null 2>&1; then
    BREW_PREFIX="$(brew --prefix)"
    fpath=("$BREW_PREFIX/share/zsh-completions" $fpath)
fi

# Completion cache
mkdir -p "$HOME/.cache/zsh"

compinit

zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
zstyle ':completion:*' group-name ''
zstyle ':completion:*' verbose yes
zstyle ':completion:*' use-cache on
zstyle ':completion:*' cache-path "$HOME/.cache/zsh"

# Keybindings
bindkey -e
bindkey '^[[A' history-search-backward
bindkey '^[[B' history-search-forward

# Plugins
PLUGIN_DIRS=(
    "/opt/homebrew/share"
    "/usr/local/share"
    "$HOME/.nix-profile/share"
    "/run/current-system/sw/share"
)

# Autosuggestions
for dir in "${PLUGIN_DIRS[@]}"; do
    if [[ -f "$dir/zsh-autosuggestions/zsh-autosuggestions.zsh" ]]; then
        source "$dir/zsh-autosuggestions/zsh-autosuggestions.zsh"
        break
    fi
done

# Syntax highlighting (keep this last)
for dir in "${PLUGIN_DIRS[@]}"; do
    if [[ -f "$dir/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" ]]; then
        source "$dir/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
        break
    fi
done

unset BREW_PREFIX PLUGIN_DIRS dir

# Prompt
PROMPT=$'\n%F{blue}%n%f %F{magenta}%~%f\n%F{blue}❯%f '
