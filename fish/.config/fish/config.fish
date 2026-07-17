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

