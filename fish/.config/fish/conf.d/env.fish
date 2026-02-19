# Global Key Binding Erase (from Fish 4.3 migration)
set --erase --universal fish_key_bindings

# Shared Environment Variables
set -gx SDKMAN_DIR "$HOME/.sdkman"


# Shared Paths
if test -f "$HOME/.cargo/env.fish"
    source "$HOME/.cargo/env.fish"
else
    fish_add_path "$HOME/.cargo/bin"
end

fish_add_path $HOME/.local/bin
fish_add_path $HOME/.composer/vendor/bin
