# .dotfiles

[![Lint](https://github.com/benodeveloper/dotfiles/actions/workflows/lint.yml/badge.svg)](https://github.com/benodeveloper/dotfiles/actions/workflows/lint.yml)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

My development environment, managed with **[GNU Stow](https://www.gnu.org/software/stow/)**.
It is used daily on **Arch Linux**, **Ubuntu/WSL** and **macOS**. Take the whole thing, or just
the parts you like: every package is independent.

## Contents

| Package     | What it configures                                         | Target                     |
| ----------- | ---------------------------------------------------------- | -------------------------- |
| `nvim`      | Neovim: lazy-loaded LSP, Treesitter, blink.cmp, fzf-lua    | `~/.config/nvim`           |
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

### Try the Neovim config without replacing yours

Neovim can run a config from another directory with `NVIM_APPNAME`, so your own
`~/.config/nvim` stays untouched:

```bash
git clone https://github.com/benodeveloper/dotfiles.git ~/dotfiles
ln -s ~/dotfiles/nvim/.config/nvim ~/.config/nvim-dotfiles
NVIM_APPNAME=nvim-dotfiles nvim
```

Plugins and data then go to `~/.local/share/nvim-dotfiles`; delete it and the symlink to remove
everything.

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

Requires **Neovim 0.11+** (tested on 0.12). Plugins are managed with
**[lazy.nvim](https://github.com/folke/lazy.nvim)**, which installs itself and all plugins the
first time Neovim starts. Language servers and formatters are installed automatically by Mason a
few seconds after startup (`:Mason` to check progress).

### Lightweight by design

- Startup loads only the colorscheme, Treesitter and the big-file guard (~45 ms).
- Everything else loads on demand: on a key press, a command, opening a file of a given type
  or entering insert mode.
- Language servers only start for matching filetypes **inside a matching project**:
  `tailwindcss` only in Tailwind projects, `laravel_ls` only next to `artisan`, `eslint` only
  with an ESLint config.
- Stack-specific plugins are only loaded for that stack (`lua/util/project.lua` detects it from
  the directory Neovim is started in):

| Stack                     | Language servers                       | Formatter                  | Extras                                    |
| ------------------------- | -------------------------------------- | -------------------------- | ----------------------------------------- |
| Laravel / PHP / Blade     | intelephense, laravel_ls, emmet        | pint, blade-formatter      | `:Artisan` picker, `<leader>l…` keymaps   |
| TypeScript / React / Next | vtsls, eslint, tailwindcss, emmet      | prettierd                  |                                           |
| Spring Boot / Java        | jdtls (+ Lombok), Spring Boot LS       | google-java-format         | nvim-jdtls refactorings, `<leader>j…`     |
| Rust                      | rust-analyzer (rustaceanvim, clippy)   | rustfmt                    | crates.nvim in `Cargo.toml`               |
| Python                    | basedpyright (uses `.venv`), ruff      | ruff                       |                                           |
| HTML / CSS / Lua          | html, cssls, lua_ls                    | prettierd, stylua          |                                           |
| JSON / YAML / TOML        | jsonls, yamlls, taplo                  | prettierd, taplo           | schemastore.org validation (see below)    |
| Flutter / Dart, C / C++   | flutter-tools, clangd                  | dart format, clang-format  |                                           |

### Config file validation

`package.json`, `composer.json`, `tsconfig.json`, `.eslintrc`, `docker-compose.yml`, GitHub
Actions, `Cargo.toml` and hundreds of other config files get completion and validation from
[SchemaStore](https://www.schemastore.org) (via SchemaStore.nvim).

### Debugging

[nvim-dap](https://github.com/mfussenegger/nvim-dap) with a UI that opens automatically. It loads
on the first debug key, and a project's `.vscode/launch.json` is read too.

| Stack               | How                                                                          |
| ------------------- | ---------------------------------------------------------------------------- |
| Java / Spring Boot  | `F5` lists every main class (incl. `@SpringBootApplication`); `<leader>jt/jT` debug tests |
| Rust                | `:RustLsp debuggables` (codelldb)                                            |
| Python              | `F5` → "file"; uses the project's `.venv`; `<leader>Dt` debugs a test method |
| PHP / Laravel       | `F5` → "Listen for Xdebug" (port 9003), then load the page. Needs Xdebug (below) |
| JS / TS / Next.js   | `F5` → launch current file, `npm run dev`, or attach to `node --inspect`     |

Xdebug setup for PHP (Arch shown):

```bash
sudo pacman -S xdebug
printf 'zend_extension=xdebug\nxdebug.mode=debug\nxdebug.start_with_request=yes\n' | sudo tee /etc/php/conf.d/xdebug.ini
```

### Large files

Files over 1.5 MB, or with very long lines (minified JS/JSON), open in a plain **bigfile** mode
(no Treesitter, LSP, matchparen or folding) via
[snacks.nvim](https://github.com/folke/snacks.nvim), so they open instantly.

### Images

Opening an image shows it in the buffer, and images in Markdown are rendered inline
([image.nvim](https://github.com/3rd/image.nvim)). Any format ImageMagick reads works: png,
jpg, gif, webp, avif, heic, jxl, svg, bmp, ico, tiff.

- Kitty, Ghostty and WezTerm use the Kitty graphics protocol (works in tmux, passthrough is enabled).
- Other terminals (e.g. Alacritty) use [ueberzugpp](https://github.com/jstkdng/ueberzugpp) (X11/Wayland).

### Layout

```
nvim/.config/nvim/
├── init.lua
├── lazy-lock.json          pinned plugin versions
└── lua/
    ├── config/             options, keymaps, autocmds, lazy.nvim bootstrap
    ├── util/               project/stack detection, Laravel helpers
    └── plugins/            one spec per area (ui, editor, git, lsp, format, ...)
        └── lang/           stack-specific plugins (java, rust, flutter)
```

To add a plugin, drop a spec in `lua/plugins/` and give it a lazy-loading trigger
(`event`, `ft`, `cmd` or `keys`).

### Dependencies

| Tool                     | Needed for                               | Arch                      | Ubuntu / Debian                 | macOS                           |
| ------------------------ | ---------------------------------------- | ------------------------- | ------------------------------- | ------------------------------- |
| git, curl, unzip         | lazy.nvim, Mason, blink.cmp              | `git curl unzip`          | `git curl unzip`                | `git curl`                      |
| C compiler               | Treesitter parsers                       | `base-devel`              | `build-essential`               | `xcode-select --install`        |
| tree-sitter CLI          | Treesitter parsers                       | `tree-sitter-cli`         | `cargo install tree-sitter-cli` | `tree-sitter`                   |
| fzf, ripgrep, fd         | fzf-lua search                           | `fzf ripgrep fd`          | `fzf ripgrep fd-find`           | `fzf ripgrep fd`                |
| Node.js + npm            | TS, Tailwind, HTML/CSS, Blade tooling    | `nodejs npm`              | `nodejs npm`                    | `node`                          |
| PHP + Composer           | Laravel, pint                            | `php composer`            | `php-cli composer`              | `php composer`                  |
| Java 21+                 | jdtls, Spring Boot LS                    | `jdk-openjdk`             | `openjdk-21-jdk`                | `openjdk`                       |
| Rust (rustup)            | rust-analyzer, clippy, rustfmt           | `rustup` + `rustup component add rust-analyzer` | same          | same                            |
| Python 3                 | basedpyright, ruff, debugpy              | `python`                  | `python3 python3-venv`          | `python`                        |
| Xdebug *(PHP debugging)* | PHP debugging                            | `xdebug`                  | `php-xdebug`                    | `pecl install xdebug`           |
| ImageMagick              | image viewing                            | `imagemagick librsvg`     | `imagemagick librsvg2-bin`      | `imagemagick`                   |
| ueberzugpp *(Alacritty)* | image viewing outside Kitty/Ghostty      | `ueberzugpp`              | `ueberzugpp`                    | -                               |
| lazygit *(optional)*     | `<leader>gg`                             | `lazygit`                 | `lazygit`                       | `lazygit`                       |
| Nerd Font                | icons                                    | `ttf-jetbrains-mono-nerd` | from nerdfonts.com              | `font-jetbrains-mono-nerd-font` |

On Ubuntu `fd` is installed as `fdfind`: `ln -sf "$(which fdfind)" ~/.local/bin/fd`.

### Updating

```vim
:Lazy sync           " update plugins (then commit lazy-lock.json)
:MasonToolsUpdate    " update language servers / formatters
:TSUpdate            " update Treesitter parsers
:checkhealth         " diagnose problems
```

### Keymaps

Leader is `Space`.

| Keys                   | Action                                      |
| ---------------------- | ------------------------------------------- |
| `<leader>/`            | Find files (respects `.gitignore`)          |
| `<leader>a`            | Find all files (hidden + ignored)           |
| `<leader>F`            | Find files in another directory             |
| `<leader>,`            | Live grep                                   |
| `<leader>sw`           | Grep word under cursor                      |
| `<leader>sr`           | Resume last search                          |
| `<leader>st`           | Search TODO comments                        |
| `<leader><leader>`     | Buffers                                     |
| `<leader>e`            | Toggle file tree                            |
| `<leader>f`            | Format file / selection                     |
| `<leader>gg`           | LazyGit                                     |
| `]h` `[h` `<leader>hp` | Next / previous / preview git hunk          |
| `<leader>hr` / `hb`    | Reset hunk / toggle inline blame            |
| `gd` `gD` `gr` `gI` `K` | Definition, declaration, references, implementation, hover |
| `<leader>ca` `cr`      | Code action, rename                         |
| `<leader>cs` / `cS`    | Document / workspace symbols                |
| `<leader>d`, `[d` `]d` | Show / previous / next diagnostic           |
| `Tab` / `S-Tab`        | Next / previous buffer                      |
| `<leader>q`            | Close buffer, keep split                    |
| `<leader>bo`           | Close all other buffers                     |
| `<leader>\|` / `-`     | Vertical / horizontal split                 |
| `C-h/j/k/l`            | Move between windows                        |
| `s` / `S`              | Flash jump / Flash Treesitter               |
| `<leader>la/lr/lt/lm`  | Laravel: artisan picker, routes, tinker, migrate |
| `<leader>jc/jw/je`     | jdtls: update config, wipe data, bytecode   |
| `<leader>jo/jv/jm`     | Java: organize imports, extract variable / method |
| `<leader>jt/jT`        | Java: debug nearest test / test class       |
| `F5` / `S-F5`          | Debug: start or continue / stop             |
| `F9`                   | Debug: toggle breakpoint                    |
| `F10` `F11` `F12`      | Debug: step over / into / out               |
| `<leader>DB`           | Debug: conditional breakpoint               |
| `<leader>Dc/Dl/Dr`     | Debug: run to cursor / run last / REPL      |
| `<leader>Du/De`        | Debug: toggle UI / evaluate expression      |

Completion ([blink.cmp](https://github.com/Saghen/blink.cmp)): `Enter` accepts, `C-Space` opens,
`C-e` closes, `C-b`/`C-f` scroll docs.

---

## Fish

Plugins are managed with [fisher](https://github.com/jorgebucaran/fisher) and listed in
`fish_plugins` (fisher itself, [nvm.fish](https://github.com/jorgebucaran/nvm.fish) and phpbrew).
They are not committed; install them once after linking:

```fish
curl -sL https://raw.githubusercontent.com/jorgebucaran/fisher/main/functions/fisher.fish | source
fisher update
```

- `conf.d/abbr.fish`: abbreviations for git, cargo, nvim and eza
- `conf.d/theme.fish`: colors
- `Ctrl+y` accepts the autosuggestion
- `direnv` and `fzf` key bindings are loaded when installed (both optional)
- `~/.local/bin`, pnpm and a few tool directories are added to `PATH` only if they exist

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
| `rm`      | Asks before deleting in an interactive shell (`command rm` skips it; scripts are never prompted) |      |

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
Image passthrough is enabled so Neovim can show images inside tmux.

---

## Scripts

Not linked by stow; install the ones you want onto your `$PATH`:

```bash
sudo install -m 755 scripts/make-vhost scripts/vpn /usr/local/bin/
```

- **`make-vhost`**: interactively creates an Apache virtual host (with optional PHP-FPM)
  and adds it to `/etc/hosts`. Supports Arch (pacman/httpd), Debian/Ubuntu (apt),
  Homebrew and MacPorts. Run with `sudo`.
- **`vpn`**: connects to free VPNBook OpenVPN servers, fetching the daily credentials.
  `sudo vpn setup` once, then `sudo vpn`, `sudo vpn status` and `sudo vpn stop`. Profiles and
  credentials are kept root-only in `/etc/vpn`. Requires `openvpn` (offered for install),
  `curl` and `perl`.

---

## Contributing

Issues and pull requests are welcome, whether it is a bug, a broken setup on your distro or an
idea. Please keep changes portable (Arch, Debian/Ubuntu and macOS) and machine-specific values
out of tracked files: they belong in `config.local.fish`.

Before opening a PR, run the same checks as CI:

```bash
stylua --check nvim/.config/nvim                              # Lua formatting (stylua.toml)
shellcheck scripts/*                                          # shell scripts
find fish -name '*.fish' -exec fish --no-execute {} \;        # fish syntax
```

## Credits

See [credits.md](credits.md).

## License

[MIT](LICENSE). Fork it, copy parts of it and adapt it to your own workflow.
