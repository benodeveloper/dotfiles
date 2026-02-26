if test (uname) = "Linux"
# Linux Binary Paths
  fish_add_path "/opt/nvim-linux-x86_64/bin"
  fish_add_path "/opt/gradle/gradle-9.3.1/bin"

set -gx JAVA_HOME /usr/lib/jvm/java-21-openjdk-amd64

# WSL specific logic
  if grep -q "Microsoft" /proc/version 2>/dev/null
      abbr -a o 'wslview'
  else
      abbr -a o xdg-open
  end
end
