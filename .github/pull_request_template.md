## What does this change?

<!-- A short description of the change and why it's useful. -->

Fixes #<!-- issue number, if there is one -->

## Affected parts

<!-- e.g. nvim, fish, tmux, wezterm, scripts/vpn, README -->

## Tested on

- [ ] Arch Linux
- [ ] Ubuntu / Debian
- [ ] WSL
- [ ] macOS

## Checklist

- [ ] Works on a fresh setup, or new dependencies are listed in the README
- [ ] No machine-specific paths or secrets (those belong in `config.local.fish`)
- [ ] README updated if keymaps, commands or behaviour changed
- [ ] `stylua --check nvim/.config/nvim` passes (Lua changes)
- [ ] `shellcheck scripts/*` passes (script changes)
- [ ] `find fish -name '*.fish' -exec fish --no-execute {} \;` passes (fish changes)
