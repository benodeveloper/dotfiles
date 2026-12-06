# .dotfiles

My personal development environment, managed with **[GNU Stow](https://www.gnu.org/software/stow/)**.
It is used on **Arch Linux**, **Ubuntu/WSL** and **macOS**.

## Contents

| Package     | What it configures                                         | Target                     |
| ----------- | ---------------------------------------------------------- | -------------------------- |
| `nvim`      | Neovim: LSP, Treesitter, nvim-cmp, fzf-lua, nvim-tree, ... | `~/.config/nvim`           |
| `fish`      | Fish shell: abbreviations, functions, theme, plugins       | `~/.config/fish`           |
| `tmux`      | tmux with Vim-style keys                                   | `~/.tmux.conf`             |
| `ghostty`   | Ghostty terminal + themes                                  | `~/.config/ghostty`        |
| `alacritty` | Alacritty terminal                                         | `~/.config/alacritty`      |
| `wezterm`   | WezTerm terminal                                           | `~/.wezterm.lua`           |
| `scripts/`  | Stand-alone helper scripts (not a stow package)            | anywhere on your `$PATH`   |

## Installation

```bash
# 1. Install stow and git
sudo pacman -S stow git        # Arch
sudo apt install stow git      # Ubuntu / Debian / WSL
brew install stow git          # macOS

# 2. Clone
git clone https://github.com/benodeveloper/dotfiles.git ~/dotfiles
cd ~/dotfiles

# 3. Link the packages you want (back up existing configs first)
stow nvim fish tmux ghostty
```

`stow -D <package>` removes the links again. Use `stow -n -v <package>` to preview.

## Local, machine-specific settings

Anything tied to one machine stays out of git:

| File                                  | Purpose                                                    |
| ------------------------------------- | ---------------------------------------------------------- |
| `~/.config/fish/config.local.fish`    | Paths, SDKs, secrets and variables for this machine        |
| `~/.config/fish/fish_variables`       | Fish universal variables (`fish_user_paths`, ...)          |

Start from the template:

```bash
cp ~/.config/fish/config.local.fish.example ~/.config/fish/config.local.fish
```

It is sourced at the end of `config.fish`, so it can override anything.

---

## Neovim

Requires **Neovim 0.11+**. Plugins are managed with **[vim-plug](https://github.com/junegunn/vim-plug)**,
which installs itself together with all plugins the first time Neovim starts.
Language servers and formatters are installed automatically through Mason.

Layout:

```
nvim/.config/nvim/
├── init.vim             options, plugin list, keymaps, colorscheme
└── lua/plugins/         one file per plugin, all loaded by plugins/init.lua
```

To configure a new plugin, add a `Plug '...'` line in `init.vim` and a file in `lua/plugins/`.

### Dependencies

| Tool                         | Needed for                        | Arch                    | Ubuntu / Debian            | macOS                     |
| ---------------------------- | --------------------------------- | ----------------------- | -------------------------- | ------------------------- |
| git, curl                    | vim-plug, Mason                   | `git curl`              | `git curl`                 | `git curl`                |
| C compiler                   | Treesitter parsers                | `base-devel`            | `build-essential`          | `xcode-select --install`  |
| tree-sitter CLI              | Treesitter parsers                | `tree-sitter-cli`       | `cargo install tree-sitter-cli` | `tree-sitter`        |
| fzf, ripgrep, fd             | fzf / fzf-lua search              | `fzf ripgrep fd`        | `fzf ripgrep fd-find`      | `fzf ripgrep fd`          |
| Node.js                      | ts_ls, tailwindcss, intelephense  | `nodejs npm`            | `nodejs npm`               | `node`                    |
| Java 21+                     | jdtls                             | `jdk-openjdk`           | `openjdk-21-jdk`           | `openjdk`                 |
| lazygit *(optional)*         | `<leader>gg`                      | `lazygit`               | `lazygit`                  | `lazygit`                 |
| ueberzugpp *(optional)*      | inline images (image.nvim)        | `ueberzugpp`            | -                          | -                         |
| Nerd Font                    | icons                             | `ttf-jetbrains-mono-nerd` | from nerdfonts.com       | `font-jetbrains-mono-nerd-font` |

On Ubuntu `fd` is installed as `fdfind`: `ln -sf "$(which fdfind)" ~/.local/bin/fd`.

For Lombok support in Java, put the jar at `~/.local/share/java/lombok.jar`.

### Updating

```vim
:PlugUpdate        " update plugins
:PlugClean         " remove plugins no longer listed
:TSUpdate          " update Treesitter parsers
:Mason             " manage language servers / formatters
```

### Keymaps

Leader is `Space`.

| Keys                   | Action                                    |
| ---------------------- | ----------------------------------------- |
| `<leader>/`            | Find files (respects `.gitignore`)        |
| `<leader>a`            | Find all files (hidden + ignored)         |
| `<leader>,`            | Live grep (ripgrep)                       |
| `<leader><leader>`     | Buffers                                   |
| `<leader>e`            | Toggle file tree                          |
| `<leader>f`            | Format file (conform.nvim)                |
| `<leader>gg`           | LazyGit                                   |
| `<leader>cs` / `cS`    | Document / workspace symbols              |
| `gd` `gD` `gr` `K`     | Definition, declaration, references, hover |
| `<leader>ca`           | Code action                               |
| `<leader>d`, `[d` `]d` | Show / previous / next diagnostic         |
| `Tab` / `S-Tab`        | Next / previous buffer                    |
| `<leader>q`            | Close buffer, keep split                  |
| `<leader>bo`           | Close all other buffers                   |
| `<leader>\|` / `-`     | Vertical / horizontal split               |
| `C-h/j/k/l`            | Move between windows                      |
| `s` / `S`              | Flash jump / Flash Treesitter             |
| `<leader>jc/jw/je`     | jdtls: update config / wipe data / bytecode |

---

## Fish

Plugins are managed with [fisher](https://github.com/jorgebucaran/fisher) (`fish_plugins`):
run `fisher update` after linking.

- `conf.d/abbr.fish`: abbreviations for git, cargo, nvim and eza
- `conf.d/theme.fish`: colors
- `Ctrl+y` accepts the autosuggestion
- `direnv` and `fzf` key bindings are loaded when installed

### Functions

| Function  | Description                                                            | Needs                          |
| --------- | ---------------------------------------------------------------------- | ------------------------------ |
| `search`  | `search [-p] [google\|brave\|bing\|youtube] <query>` in the browser     | a browser                      |
| `lookup`  | Dictionary lookup, cached in `~/.cache/lookup` (`-l de` for German)    | curl, jq                       |
| `say`     | Text to speech, `say -de ...` for German                               | piper-tts, aplay, `PIPER_MODEL_EN/DE` |
| `de_say`  | Speak German text and print the translation                           | `say`, translate-shell         |
| `pray`    | Prayer times: `pray [today\|tomorrow\|YYYY-MM-DD]`                      | curl, jq, `PRAY_CITY/COUNTRY`  |
| `?`       | `? <cmd>` shows tldr; `?` alone browses installed packages (Arch)     | tldr / expac, fzf              |
| `!!`      | Re-run the last command with sudo                                      |                                |
| `rm`      | Asks for confirmation before deleting (`command rm` skips it)          |                                |

Variables marked in the table are set in `config.local.fish` (see the example file).

---

## tmux

| Keys               | Action                         |
| ------------------ | ------------------------------ |
| `Ctrl+t`           | Prefix                         |
| `prefix h/j/k/l`   | Move between panes             |
| `prefix H/J/K/L`   | Resize panes                   |
| `prefix \|` / `-`  | Split vertically / horizontally |
| `prefix r`         | Reload config                  |
| copy mode `v`, `y` | Select / copy to clipboard     |

Mouse support is on. Copying uses `wl-copy`, `xclip`, `pbcopy` or `clip.exe`, whichever exists.

---

## Scripts

Not linked by stow; install the ones you want onto your `$PATH`:

```bash
sudo install -m 755 scripts/make-vhost scripts/vpn /usr/local/bin/
```

- **`make-vhost`**: interactively creates an Apache virtual host (with optional PHP-FPM)
  and adds it to `/etc/hosts`. Supports MacPorts, Homebrew and apt. Run with `sudo`.
- **`vpn`**: connects to free VPNBook OpenVPN servers, fetching the daily credentials.
  Keeps its profiles in `/etc/vpn`. Requires `openvpn`, `curl` and `perl`.

---

## Credits

See [credits.md](credits.md).

## License

Provided as-is for personal use and inspiration. Feel free to fork it and adapt it to your own workflow.
