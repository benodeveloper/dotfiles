set -l OS (uname) # -l makes it a local variable for this script only

if test -f "$HOME/.cargo/env.fish"
    source "$HOME/.cargo/env.fish"
else
    fish_add_path "$HOME/.cargo/bin"
end

# --- macOS Specific Paths ---
if test "$OS" = "Darwin"
  fish_add_path /usr/local/opt/php@8.3/bin
  fish_add_path /usr/local/opt/php@8.3/sbin
  fish_add_path /usr/local/opt/openjdk@21/bin
  fish_add_path $HOME/.local/bin
  fish_add_path $HOME/.composer/vendor/bin
  fish_add_path $HOME/develop/flutter/bin
  fish_add_path /usr/local/opt/postgresql@17/bin

  set -gx ANDROID_HOME "$HOME/android-sdk"
  fish_add_path "$ANDROID_HOME/cmdline-tools/latest/bin"
  fish_add_path "$ANDROID_HOME/platform-tools"
  fish_add_path "$ANDROID_HOME/emulator"

  fish_add_path "$HOME/flutter/bin"

  set -gx JAVA_HOME /usr/lib/jvm/java-21-openjdk-amd64

  # --- GStreamer Settings ---
  set -gx GST_RESOURCES /Library/Frameworks/GStreamer.framework/Versions/Current
  # Check the 'Commands' directory you found
  set -l gst_bin_path /Library/Frameworks/GStreamer.framework/Commands
  
  if test -d $gst_bin_path
      fish_add_path $gst_bin_path
      
      # Point to the libraries and pkgconfig inside the versioned folder
      set -gx PKG_CONFIG_PATH $GST_RESOURCES/lib/pkgconfig $PKG_CONFIG_PATH
      set -gx DYLD_LIBRARY_PATH $GST_RESOURCES/lib $DYLD_LIBRARY_PATH
  end

  set -gx SDKMAN_DIR "$HOME/.sdkman"
  # Environment Variables (Non-PATH)
  set -gx HOMEBREW_NO_AUTO_UPDATE 1
end

# --- Linux / WSL Specific Paths ---
if test "$OS" = "Linux"
  fish_add_path "/opt/nvim-linux-x86_64/bin"
  fish_add_path "/opt/gradle/gradle-8.14/bin"
end

# --- PATH Updates ---


abbr -a c cargo
abbr -a e nvim
abbr -a ec nvim .
abbr -a m make
abbr -a o xdg-open # make this not working on wsl
abbr -a g git
abbr -a gs 'git status'
abbr -a gc 'git checkout'
abbr -a gcm 'git commit -m '
abbr -a gp 'git push'


abbr -a ga 'git add .'
abbr -a gap 'git add -p'
abbr -a vimdiff 'nvim -d'
abbr -a ct 'cargo t'
abbr -a fsc 'source ~/.config/fish/config.fish'
abbr -a gah 'git stash; and git pull --rebase; and git stash pop'

# WSL fix for xdg-open (Open files in Windows from WSL)
if grep -q "Microsoft" /proc/version
    abbr -a o 'wslview'
else
    abbr -a o xdg-open
end

if command -v eza > /dev/null
	abbr -a l 'eza'
	abbr -a ls 'eza -la'
	abbr -a ll 'eza -l'
	abbr -a lll 'eza -la'
	abbr -a lc 'eza --icons'
	abbr -a lsc 'eza -la --icons'
	abbr -a llc 'eza -l --icons'
	abbr -a lllc 'eza -la --icons'
else
	abbr -a l 'ls'
	abbr -a ll 'ls -l'
	abbr -a lll 'ls -la'
	abbr -a lc 'ls'
	abbr -a llc 'ls -l'
	abbr -a lllc 'ls -la'
end

function fish_user_key_bindings
    bind \cy accept-autosuggestion
end
