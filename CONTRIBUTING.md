# Contributing

Thanks for wanting to improve these dotfiles. Bug reports, fixes for your distro, new
language support and documentation improvements are all welcome.

Everyone taking part in this project is expected to follow the
[Code of Conduct](CODE_OF_CONDUCT.md).

## Reporting bugs and ideas

Open an issue and pick **Bug report** or **Feature request**. The forms ask for the
package, your OS and tool versions, which is usually everything needed to reproduce a
problem. Please check the dependency tables in the [README](README.md) first: a missing
tool is the most common cause.

Security problems should not be reported in public issues: see [SECURITY.md](SECURITY.md).

## Setting up a working copy

1. Fork the repository and clone your fork:

   ```bash
   git clone https://github.com/<your-user>/dotfiles.git ~/dotfiles-dev
   cd ~/dotfiles-dev
   ```

2. Try your changes without touching your own config:

   ```bash
   # Neovim: run the config under a separate name
   ln -s ~/dotfiles-dev/nvim/.config/nvim ~/.config/nvim-dev
   NVIM_APPNAME=nvim-dev nvim

   # Other packages: preview what stow would link
   stow -n -v -t ~ fish tmux
   ```

3. Create a branch for your change: `git checkout -b nvim-go-support`.

## Guidelines

- **Portable.** Changes should work on Arch, Debian/Ubuntu (including WSL) and macOS.
  Detect tools and platforms instead of assuming them (`command -v`, `type -q`,
  `wezterm.target_triple`), and fail quietly when an optional tool is missing.
- **Lightweight.** Neovim plugins must lazy-load: give every spec in `lua/plugins/` an
  `event`, `ft`, `cmd` or `keys` trigger. Stack-specific tools belong in
  `lua/plugins/lang/` or behind the project detection in `lua/util/project.lua`.
- **No personal values.** No home directory paths, usernames, tokens or machine-specific
  settings in tracked files. Use `$HOME` / `~`, and put local settings in
  `config.local.fish` (add an example to `config.local.fish.example` if others need it).
- **Documented.** If you add a dependency, keymap, command or function, update the
  matching table in the README.
- **Style.** `.editorconfig` covers indentation; Lua is formatted with stylua using the
  repository's `stylua.toml`.

## Checks

Run the same checks as CI before opening a pull request:

```bash
stylua --check nvim/.config/nvim                              # Lua formatting
shellcheck scripts/*                                          # shell scripts
find fish -name '*.fish' -exec fish --no-execute {} \;        # fish syntax
NVIM_APPNAME=nvim-dev nvim --headless "+Lazy! sync" +qa       # optional: plugins install cleanly
```

## Commits and pull requests

- Keep commits focused and start the message with the area it touches, as in the
  existing history:

  ```
  nvim: add gopls and gofumpt for Go projects
  fish: only load direnv when it is installed
  docs: document the Go stack
  ```

- Reference the issue in the commit or pull request (`Fixes #12`).
- Fill in the pull request template, including the platforms you tested on.
- If you change `lazy-lock.json`, mention which plugins were updated and why.

## License

By contributing, you agree that your contributions are licensed under the
[MIT License](LICENSE).
