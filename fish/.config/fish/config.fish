# Key bindings
function fish_user_key_bindings
    bind \cy accept-autosuggestion
end

# pnpm
set -gx PNPM_HOME $HOME/.local/share/pnpm
test -d $PNPM_HOME; and fish_add_path $PNPM_HOME

# Optional tool directories (only added when present)
for dir in $HOME/.local/bin $HOME/.opencode/bin $HOME/.kilo/bin
    test -d $dir; and fish_add_path $dir
end

if status is-interactive
    type -q direnv; and direnv hook fish | source
    type -q fzf; and fzf --fish 2>/dev/null | source
end

# Load machine-specific overrides last (see config.local.fish.example)
if test -f ~/.config/fish/config.local.fish
    source ~/.config/fish/config.local.fish
end
