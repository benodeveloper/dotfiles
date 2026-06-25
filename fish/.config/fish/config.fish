# Key Bindings
function fish_user_key_bindings
    bind \cy accept-autosuggestion
end

set -gx NVM_DIR $HOME/.nvm


direnv hook fish | source

# Point Flutter Web to Windows Google Chrome
set -gx CHROME_EXECUTABLE "/mnt/c/Program Files/Mozilla Firefox/firefox.exe"
fnm env --use-on-cd | source
