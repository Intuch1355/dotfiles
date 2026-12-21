# General
alias vim="nvim"
alias ls='ls --color=auto -F'
alias la='ls -A --color=auto'
alias ll='ls -alh --color=auto'

# List only directories
alias lsd='ls -d */ --color=auto'
alias s='tmux new-session -A -s school'
alias p='tmux new-session -A -s personal'
alias neofetch="fastfetch"
alias python="python3"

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
