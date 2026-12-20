# dotfiles

## Setup

- **Theme:** Dracula
- **Font:** Iosevka Term Nerd Font

## Applications

| Application | macOS | Linux |
|---|---|---|
| Terminal | Ghostty | Alacritty |
| Shell | Zsh | Bash |
| Terminal multiplexer | tmux | tmux |
| Editor | Neovim | Neovim |
| Text editor | Vim | Vim |

## Shell

Shared configuration:
- `shell/.config/shell/aliases.sh`
- `shell/.config/shell/exports.sh`

### macOS — Zsh

**Required packages (Homebrew):**

```bash
brew install \
  zsh-completions \
  zsh-autosuggestions \
  zsh-syntax-highlighting
```

Configuration:
- `zsh/.zshrc`

### Linux — Bash

**Required packages:**

```packages manager
- bash
- bash-completion
- blesh
```

Configuration:
- `bash/.bashrc`

## tmux

Configuration:
- `tmux/.config/tmux/tmux.conf`

## Editors

### Neovim

Configuration:
- `nvim/.config/nvim/`

### Vim

Configuration:
- `vim/.vimrc`
