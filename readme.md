# dotfiles

## Setup

- **Theme:** Dracula
- **Font:** Iosevka Nerd Font

## Applications

| Application | macOS | Linux |
|---|---|---|
| Terminal | Ghostty | Alacritty / Ghostty |
| Shell | Zsh | Bash / Zsh |
| Terminal multiplexer | tmux | tmux |
| Editor | Neovim | Neovim |
| Text editor | Vim | Vim |

## Fonts

**Font:** Iosevka Nerd Font

### Download

- [Nerd Fonts — Iosevka](https://github.com/ryanoasis/nerd-fonts/releases/latest)
- [Nerd Fonts website](https://www.nerdfonts.com/font-downloads)

### macOS — Homebrew

```bash
brew install --cask font-iosevka-nerd-font
```

### Linux

- Manual install
- Package manager 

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

### Linux — Bash / Zsh

Choose either Bash or Zsh.

**NixOS**

Add to `environment.systemPackages` in `configuration.nix`:

```nix
environment.systemPackages = with pkgs; [
  # Bash
  bash
  bash-completion

  # Zsh
  zsh
  zsh-completions
  zsh-autosuggestions
  zsh-syntax-highlighting
];
```

**Fedora**

```bash
sudo dnf install \
  bash \
  bash-completion \
  zsh \
  zsh-autosuggestions \
  zsh-syntax-highlighting
```

Configurations:
- Bash: `bash/.bashrc`
- Zsh: `zsh/.zshrc`

## Terminal

### macOS — Ghostty

Configuration:
- `ghostty/.config/ghostty/`

### Linux — Alacritty / Ghostty

Configuration:
- `alacritty/.config/alacritty/`
- `ghostty/.config/ghostty/`

## tmux

Configuration:
- `tmux/.config/tmux/tmux.conf`

## Editors

### Neovim

Configuration:
- `nvim/.config/nvim/`

Neovim uses native language server and formatter installations.

#### macOS — Homebrew

```bash
brew install \
  pyright \
  rust-analyzer \
  lua-language-server \
  llvm \
  vscode-langservers-extracted \
  typescript-language-server \
  bash-language-server \
  gopls \
  stylua \
  isort \
  black \
  go \
  prettier \
  shfmt
```

Install `goimports`:

```bash
go install golang.org/x/tools/cmd/goimports@latest
```

#### Linux — NixOS

Add to `environment.systemPackages` in `configuration.nix`:

```nix
environment.systemPackages = with pkgs; [
  # Language servers
  pyright
  rust-analyzer
  lua-language-server
  clang-tools
  vscode-langservers-extracted
  typescript-language-server
  bash-language-server
  gopls

  # Formatters
  stylua
  isort
  black
  go-tools
  prettier
  shfmt

  # Language toolchains
  go
];
```

#### Linux — Fedora

Install the available system packages:

```bash
sudo dnf install \
  python3-pyright \
  rust-analyzer \
  lua-language-server \
  clang-tools-extra \
  golang \
  nodejs \
  npm \
  shfmt
```

Install Node.js-based language servers and formatters:

```bash
sudo npm install -g \
  bash-language-server \
  typescript-language-server \
  vscode-langservers-extracted \
  prettier
```

Install Go tools:

```bash
go install golang.org/x/tools/gopls@latest
go install golang.org/x/tools/cmd/goimports@latest
```

Install Python formatters:

```bash
python3 -m pip install --user \
  isort \
  black
```

Install StyLua using Cargo:

```bash
cargo install stylua
```

### Vim

Configuration:
- `vim/.vimrc`
