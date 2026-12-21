# General
alias vim="nvim"
alias ls='ls --color=auto -F'
alias la='ls -A --color=auto'
alias ll='ls -alh --color=auto'
alias neofetch="fastfetch"
alias python="python3"

# Tmux
alias s='tmux new-session -A -s school'
alias p='tmux new-session -A -s personal'

# File operations
alias mkdir="mkdir -pv"
alias cp="cp -iv"
alias mv="mv -iv"
alias rm="rm -i"

# NixOS
alias rebuild="sudo nixos-rebuild switch"
alias update="sudo nixos-rebuild switch --upgrade"
alias nixclean="sudo nix-collect-garbage -d"

# macOS
alias brewup="brew update && brew upgrade && brew cleanup"
