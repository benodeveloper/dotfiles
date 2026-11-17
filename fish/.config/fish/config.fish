# Key Bindings
function fish_user_key_bindings
    bind \cy accept-autosuggestion
end

set -gx NVM_DIR $HOME/.nvm


direnv hook fish | source

# fnm env --use-on-cd | source

# Load local overrides if present
if test -f ~/.config/fish/config.local.fish
    source ~/.config/fish/config.local.fish
end


# opencode
fish_add_path /home/bend/.opencode/bin

# kilo
fish_add_path /home/bend/.kilo/bin

# pnpm
set -gx PNPM_HOME '/home/bend/.local/share/pnpm'
if test "$PATH[1]" != "$PNPM_HOME/bin"
  set -gx PATH "$PNPM_HOME/bin" $PATH
end
# pnpm end
