# Shared configuration
if [[ -f "$HOME/.config/shell/exports.sh" ]]; then
    source "$HOME/.config/shell/exports.sh"
fi

if [[ -f "$HOME/.config/shell/aliases.sh" ]]; then
    source "$HOME/.config/shell/aliases.sh"
fi

# History
HISTFILE="$HOME/.bash_history"
HISTSIZE=10000
HISTFILESIZE=20000

HISTCONTROL=ignoreboth:erasedups
HISTIGNORE="ls:ll:la:exit:clear"
shopt -s histappend

# Shell behavior
shopt -s checkwinsize
shopt -s cdspell
shopt -s dirspell

# Completion
if [[ -r /etc/profile.d/bash_completion.sh ]]; then
    source /etc/profile.d/bash_completion.sh
elif [[ -r /run/current-system/sw/share/bash-completion/bash_completion ]]; then
    source /run/current-system/sw/share/bash-completion/bash_completion
fi

# ble.sh
BLE_PATHS=(
    "/run/current-system/sw/share/blesh/ble.sh"
    "$HOME/.nix-profile/share/blesh/ble.sh"
    "/nix/var/nix/profiles/default/share/blesh/ble.sh"
)

for file in "${BLE_PATHS[@]}"; do
    if [[ -f "$file" ]]; then
        source "$file"
        break
    fi
done

unset BLE_PATHS file

# Keybindings
bind '"\e[A": history-search-backward'
bind '"\e[B": history-search-forward'

# Prompt
PS1='\n\[\e[34m\]\u\[\e[0m\] \[\e[35m\]\w\[\e[0m\]\n\[\e[34m\]❯\[\e[0m\] '
