# .dotfiles

My personal development environment configurations, managed with **GNU Stow**. This repository allows me to keep my environment consistent across **WSL (Ubuntu)** and **macOS**.

## 🛠 Managed Configurations

| App | Description | Shell/Language |
| --- | --- | --- |
| **Neovim** | Core editor with custom keymaps | Lua |
| **Fish** | Interactive shell with auto-suggestions | Fish |
| **tmux** | Terminal multiplexer (Prefix: `Ctrl+t`) | Conf |
| **WezTerm** | Cross-platform GPU terminal | Lua |

---

## 🚀 Installation

### 1. Prerequisites

Ensure you have `stow` installed on your system:

* **Linux/WSL:** `sudo apt install stow`
* **macOS:** `brew install stow`

### 2. Setup

Clone this repository into your home directory and use `stow` to create the symbolic links:

```bash
git clone https://github.com/benodeveloper/.config.git ~/dotfiles
cd ~/dotfiles

# Note: make sure that you have backed up your config
# Link the configurations
stow nvim
stow fish
stow tmux

```

---

## ⌨️ Key Features

### tmux

* **Prefix:** `Ctrl + t`
* **Navigation:** Vim-style (`h`, `j`, `k`, `l`)
* **Splits:** `|` for vertical, `-` for horizontal
* **Mouse:** Enabled for scrolling and resizing

### Neovim

* Managed via the `nvim` directory (migrated with full history).
* Optimized for a fast, IDE-like experience.


curl -fLo ~/.local/share/nvim/site/autoload/plug.vim --create-dirs \
  https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim

