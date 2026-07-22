# .dotfiles

My personal development environment configuration, managed with **GNU Stow**. This repository allows me to keep my development environment consistent across **Ubuntu/WSL** and **macOS**.

## ✨ Included Configurations

| Application | Description | Configuration |
| ------------ | ----------- | ------------- |
| **Neovim** | Modern editor with LSP, Treesitter, completion, and custom keymaps | Lua |
| **Fish** | Interactive shell with aliases, functions, and prompt customization | Fish |
| **tmux** | Terminal multiplexer with Vim-style navigation | tmux.conf |
| **WezTerm** | GPU-accelerated cross-platform terminal | Lua |

---

# 🚀 Installation

## 1. Install GNU Stow

### Ubuntu / Debian / WSL

```bash
sudo apt update
sudo apt install stow
```

### macOS

```bash
brew install stow
```

---

## 2. Clone the repository

```bash
git clone https://github.com/benodeveloper/dotfiles.git ~/dotfiles
cd ~/dotfiles
```

---

## 3. Create symbolic links

> **Note:** Back up your existing configuration before creating the symlinks.

```bash
stow nvim
stow fish
stow tmux
stow wezterm
```

---

# 📦 Neovim

## Install vim-plug

This configuration uses **vim-plug** as the plugin manager.

```bash
curl -fLo ~/.local/share/nvim/site/autoload/plug.vim --create-dirs \
    https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
```

Open Neovim and install the plugins:

```vim
:PlugInstall
```

---

## Dependencies

Some plugins require external tools for their full functionality.

### Required

#### Git

Required to clone this repository and install/update plugins.

Ubuntu / Debian:

```bash
sudo apt install git
```

macOS:

```bash
brew install git
```

---

#### curl

Required by `blink.cmp`.

Ubuntu / Debian:

```bash
sudo apt install curl
```

macOS:

```bash
brew install curl
```

---

#### Tree-sitter CLI

Required by **nvim-treesitter** to install and update language parsers.

Install using Cargo (recommended):

```bash
cargo install tree-sitter-cli
```

Verify the installation:

```bash
tree-sitter --version
```

> **Note:** `tree-sitter-cli` is not managed by Mason and must be installed separately.

---

#### C Compiler

Required to build Treesitter parsers.

Ubuntu / Debian:

```bash
sudo apt install build-essential
```

macOS:

```bash
xcode-select --install
```

---

## Optional

### Nerd Font (v3.0 or newer)

Recommended for displaying icons correctly throughout Neovim and your terminal.

Some popular choices:

- JetBrainsMono Nerd Font
- FiraCode Nerd Font
- Hack Nerd Font
- MesloLGS Nerd Font

---

### LazyGit

A fast terminal UI for Git.

Ubuntu / Debian:

```bash
sudo apt install lazygit
```

macOS:

```bash
brew install lazygit
```

---

### fzf-lua Dependencies

For the best experience with `fzf-lua`, install the following:

#### fzf

Version **0.25.1** or newer.

Ubuntu / Debian:

```bash
sudo apt install fzf
```

macOS:

```bash
brew install fzf
```

---

#### ripgrep

Used for project-wide text searching.

Ubuntu / Debian:

```bash
sudo apt install ripgrep
```

macOS:

```bash
brew install ripgrep
```

---

#### fd

Used for fast file searching.

Ubuntu / Debian:

```bash
sudo apt install fd-find
```

On Ubuntu/Debian, the executable is installed as `fdfind`. If necessary, create a symlink:

```bash
mkdir -p ~/.local/bin
ln -sf "$(which fdfind)" ~/.local/bin/fd
```

macOS:

```bash
brew install fd
```

---

# 🔄 Updating

Update plugins:

```vim
:PlugUpdate
```

Install newly added plugins:

```vim
:PlugInstall
```

Update Treesitter parsers:

```vim
:TSUpdate
```

---

# ⌨️ Key Features

## Neovim

- Modular Lua configuration
- Built-in LSP support
- Treesitter syntax highlighting
- `blink.cmp` autocompletion
- `fzf-lua` fuzzy finder
- Git integration
- Custom keymaps
- Fast startup

### tmux

- Prefix: `Ctrl+t`
- Vim-style pane navigation (`h`, `j`, `k`, `l`)
- Horizontal split: `-`
- Vertical split: `|`
- Mouse support enabled

### Fish

- Interactive shell
- Custom aliases and functions
- Improved command-line experience

### WezTerm

- GPU-accelerated terminal
- Lua-based configuration
- Cross-platform support

---

# 📄 License

This repository is provided as-is for personal use and inspiration. Feel free to fork it and adapt it to your own workflow.
