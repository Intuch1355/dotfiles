# Default applications
export EDITOR="nvim"
export VISUAL="nvim"
export MANPAGER="nvim +Man!"

# Local binaries
export PATH="$HOME/.local/bin:$PATH"

# LM Studio
if [[ -d "$HOME/.lmstudio/bin" ]]; then
    export PATH="$HOME/.lmstudio/bin:$PATH"
fi
