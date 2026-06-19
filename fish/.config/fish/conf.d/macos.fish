if test (uname) = "Darwin"
  # PHP & OpenJDK
  fish_add_path /usr/local/opt/php@8.3/bin
  fish_add_path /usr/local/opt/php@8.3/sbin
  fish_add_path /usr/local/opt/openjdk@21/bin
  fish_add_path /usr/local/opt/postgresql@17/bin

# Flutter & Android
  set -gx ANDROID_HOME "$HOME/android-sdk"
  fish_add_path "$ANDROID_HOME/cmdline-tools/latest/bin"
  fish_add_path "$ANDROID_HOME/platform-tools"
  fish_add_path "$ANDROID_HOME/emulator"
  fish_add_path "$HOME/develop/flutter/bin"
  fish_add_path "$HOME/flutter/bin"

# Java Home (Verify this path on your Mac, usually handled by /usr/libexec/java_home)
# set -gx JAVA_HOME /usr/lib/jvm/java-21-openjdk-amd64
  set -gx JAVA_HOME /usr/local/Cellar/openjdk@21/21.0.7/libexec/openjdk.jdk/Contents/Home
  

# GStreamer Settings
  set -gx GST_RESOURCES /Library/Frameworks/GStreamer.framework/Versions/Current
  set -l gst_bin_path /Library/Frameworks/GStreamer.framework/Commands

  if test -d $gst_bin_path
      fish_add_path $gst_bin_path
      set -gx PKG_CONFIG_PATH $GST_RESOURCES/lib/pkgconfig $PKG_CONFIG_PATH
      # set -gx DYLD_LIBRARY_PATH $GST_RESOURCES/lib $DYLD_LIBRARY_PATH
  end


  set -gx HOMEBREW_NO_AUTO_UPDATE 1
  set -gx PATH $HOME/.rbenv/bin $PATH
  rbenv init - | source
end
