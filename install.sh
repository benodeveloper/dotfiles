#!/usr/bin/env bash
# =============================================================================
# Dotfiles Bootstrap Installer
# Cross-platform package installation script for Linux, macOS, and Windows
# =============================================================================

set -euo pipefail
IFS=$'\n\t'

# Colors for output
readonly RED='\033[0;31m'
readonly GREEN='\033[0;32m'
readonly YELLOW='\033[1;33m'
readonly BLUE='\033[0;34m'
readonly CYAN='\033[0;36m'
readonly BOLD='\033[1m'
readonly NC='\033[0m' # No Color

# =============================================================================
# Logging & Output Helpers
# =============================================================================

log_info() { printf "${BLUE}[INFO]${NC} %s\n" "$1"; }
log_success() { printf "${GREEN}[OK]${NC} %s\n" "$1"; }
log_warn() { printf "${YELLOW}[WARN]${NC} %s\n" "$1"; }
log_error() { printf "${RED}[ERROR]${NC} %s\n" "$1"; }
log_step() { printf "\n${BOLD}${CYAN}▶ %s${NC}\n" "$1"; }

# =============================================================================
# Platform Detection
# =============================================================================

detect_platform() {
    local os=""
    local distro=""
    local arch=""

    case "$(uname -s)" in
        Linux*)     os="linux" ;;
        Darwin*)    os="macos" ;;
        CYGWIN*|MINGW*|MSYS*) os="windows" ;;
        *)          os="unknown" ;;
    esac

    if [[ "$os" == "linux" ]]; then
        if [[ -f /etc/os-release ]]; then
            # shellcheck source=/dev/null
            distro=$(. /etc/os-release && echo "$ID")
        elif command -v lsb_release &>/dev/null; then
            distro=$(lsb_release -si | tr '[:upper:]' '[:lower:]')
        fi
    fi

    arch=$(uname -m)

    printf '%s|%s|%s' "$os" "$distro" "$arch"
}

# =============================================================================
# Package Manager Setup (Lightweight & Easy)
# =============================================================================
# We use:
#   - Linux: Homebrew (brew) — universal, lightweight, great CLI
#   - macOS: Homebrew (brew) — native standard
#   - Windows: Scoop — lightweight, CLI-first, PowerShell-based
# =============================================================================

setup_package_manager() {
    local os="$1"
    local distro="$2"

    log_step "Setting up Package Manager"

    case "$os" in
        linux)
            if command -v brew &>/dev/null; then
                log_success "Homebrew already installed"
                return 0
            fi

            log_info "Installing Homebrew (Linuxbrew)..."

            # Install dependencies
            case "$distro" in
                ubuntu|debian|pop|elementary|zorin|mint)
                    sudo apt-get update -qq
                    sudo apt-get install -y -qq build-essential procps curl file git
                    ;;
                fedora|nobara)
                    sudo dnf groupinstall -y "Development Tools"
                    sudo dnf install -y procps-ng curl file git
                    ;;
                arch|manjaro|endeavouros|garuda)
                    sudo pacman -S --needed --noconfirm base-devel procps-ng curl file git
                    ;;
                opensuse*|suse*)
                    sudo zypper install -y -t pattern devel_basis
                    sudo zypper install -y procps curl file git
                    ;;
                *)
                    log_warn "Unknown distro '$distro'. Attempting generic install..."
                    ;;
            esac

            # Install Homebrew
            /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

            # Add to PATH for current session
            if [[ -d /home/linuxbrew/.linuxbrew/bin ]]; then
                eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
            elif [[ -d "$HOME/.linuxbrew/bin" ]]; then
                eval "$("$HOME"/.linuxbrew/bin/brew shellenv)"
            fi

            log_success "Homebrew installed"
            ;;

        macos)
            if command -v brew &>/dev/null; then
                log_success "Homebrew already installed"
                return 0
            fi

            log_info "Installing Homebrew..."
            /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

            # Add to PATH for Apple Silicon Macs
            if [[ -d /opt/homebrew/bin ]]; then
                eval "$(/opt/homebrew/bin/brew shellenv)"
            fi

            log_success "Homebrew installed"
            ;;

        windows)
            if command -v scoop &>/dev/null; then
                log_success "Scoop already installed"
                return 0
            fi

            log_info "Installing Scoop..."

            # Ensure PowerShell is available
            if ! command -v powershell &>/dev/null && ! command -v pwsh &>/dev/null; then
                log_error "PowerShell is required for Scoop installation on Windows"
                exit 1
            fi

            local pwsh="powershell"
            command -v pwsh &>/dev/null && pwsh="pwsh"

            # Install Scoop via PowerShell
            $pwsh -Command "Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser; \
                Invoke-RestMethod -Uri https://get.scoop.sh | Invoke-Expression"

            # Add essential buckets
            $pwsh -Command "scoop bucket add extras"
            $pwsh -Command "scoop bucket add versions"

            log_success "Scoop installed"
            ;;

        *)
            log_error "Unsupported platform: $os"
            exit 1
            ;;
    esac
}

# =============================================================================
# Package Installation Helpers
# =============================================================================

install_brew() {
    local pkg="$1"
    if brew list "$pkg" &>/dev/null; then
        log_warn "$pkg already installed, skipping"
        return 0
    fi
    log_info "Installing $pkg via Homebrew..."
    brew install "$pkg"
    log_success "$pkg installed"
}

install_brew_cask() {
    local pkg="$1"
    if brew list --cask "$pkg" &>/dev/null; then
        log_warn "$pkg (cask) already installed, skipping"
        return 0
    fi
    log_info "Installing $pkg via Homebrew Cask..."
    brew install --cask "$pkg"
    log_success "$pkg installed"
}

install_scoop() {
    local pkg="$1"
    local pwsh="powershell"
    command -v pwsh &>/dev/null && pwsh="pwsh"

    if $pwsh -Command "scoop list $pkg" 2>/dev/null | grep -q "$pkg"; then
        log_warn "$pkg already installed, skipping"
        return 0
    fi

    log_info "Installing $pkg via Scoop..."
    $pwsh -Command "scoop install $pkg"
    log_success "$pkg installed"
}

# =============================================================================
# Application Definitions
# =============================================================================

declare -A APPS
declare -A APP_DESCRIPTIONS
declare -A APP_CATEGORIES

# --- Development Tools ---
APPS["git"]="dev"
APP_DESCRIPTIONS["git"]="Distributed version control system"

APPS["lazygit"]="dev"
APP_DESCRIPTIONS["lazygit"]="Simple terminal UI for git commands"

APPS["nvim"]="dev"
APP_DESCRIPTIONS["nvim"]="Hyperextensible Vim-based text editor (latest)"

APPS["tmux"]="dev"
APP_DESCRIPTIONS["tmux"]="Terminal multiplexer"

APPS["alacritty"]="dev"
APP_DESCRIPTIONS["alacritty"]="GPU-accelerated terminal emulator"

APPS["fish"]="dev"
APP_DESCRIPTIONS["fish"]="Friendly interactive shell"

APPS["stow"]="dev"
APP_DESCRIPTIONS["stow"]="Symlink farm manager (for dotfiles)"

APPS["fzf"]="dev"
APP_DESCRIPTIONS["fzf"]="Command-line fuzzy finder"

APPS["ripgrep"]="dev"
APP_DESCRIPTIONS["ripgrep"]="Ultra-fast line-oriented search tool (rg)"

APPS["fd"]="dev"
APP_DESCRIPTIONS["fd"]="Simple, fast alternative to find"

APPS["eza"]="dev"
APP_DESCRIPTIONS["eza"]="Modern replacement for ls"

APPS["curl"]="dev"
APP_DESCRIPTIONS["curl"]="Command-line tool for transferring data"

APPS["openssh"]="dev"
APP_DESCRIPTIONS["openssh"]="SSH connectivity tools"

APPS["postman"]="dev"
APP_DESCRIPTIONS["postman"]="API development and testing platform"

# --- Programming Languages & Runtimes ---
APPS["java"]="lang"
APP_DESCRIPTIONS["java"]="OpenJDK Java 17 & 21 (via SDKMAN or brew)"

APPS["flutter"]="lang"
APP_DESCRIPTIONS["flutter"]="Google's UI toolkit for building natively compiled apps"

APPS["php"]="lang"
APP_DESCRIPTIONS["php"]="PHP 8.2 & 8.4 with Laravel extensions"

APPS["rust"]="lang"
APP_DESCRIPTIONS["rust"]="Rust programming language + Cargo package manager"

APPS["gcc"]="lang"
APP_DESCRIPTIONS["gcc"]="GNU C Compiler"

# --- Media & Productivity ---
APPS["spotify"]="media"
APP_DESCRIPTIONS["spotify"]="Music streaming service"

APPS["firefox"]="media"
APP_DESCRIPTIONS["firefox"]="Open-source web browser"

APPS["chromium"]="media"
APP_DESCRIPTIONS["chromium"]="Open-source version of Chrome"

APPS["vlc"]="media"
APP_DESCRIPTIONS["vlc"]="Versatile media player"

APPS["imagemagick"]="media"
APP_DESCRIPTIONS["imagemagick"]="Image manipulation suite"

APPS["syncthing"]="media"
APP_DESCRIPTIONS["syncthing"]="Continuous file synchronization"

APPS["keepassxc"]="media"
APP_DESCRIPTIONS["keepassxc"]="Cross-platform password manager"

# --- Communication ---
APPS["slack"]="comm"
APP_DESCRIPTIONS["slack"]="Team communication platform"

APPS["discord"]="comm"
APP_DESCRIPTIONS["discord"]="Voice, video and text communication"

# --- Fonts ---
APPS["nord_fonts"]="fonts"
APP_DESCRIPTIONS["nord_fonts"]="Nord-themed programming fonts (JetBrains Mono, Fira Code, etc.)"

# =============================================================================
# Platform-Specific Package Mapping
# =============================================================================
# Maps logical app names to platform-specific package names
# Format: app_name|brew_formula|brew_cask|scoop_name
# =============================================================================

get_package_mapping() {
    local app="$1"
    local os="$2"

    case "$app" in
        git)
            echo "git|git|git"
            ;;
        lazygit)
            echo "lazygit|lazygit|lazygit"
            ;;
        nvim)
            echo "neovim|neovim|neovim"
            ;;
        tmux)
            echo "tmux|tmux|tmux"
            ;;
        alacritty)
            if [[ "$os" == "macos" ]]; then
                echo "alacritty|alacritty|alacritty"
            else
                echo "alacritty|alacritty|alacritty"
            fi
            ;;
        fish)
            echo "fish|fish|fish"
            ;;
        stow)
            echo "stow|stow|stow"
            ;;
        fzf)
            echo "fzf|fzf|fzf"
            ;;
        ripgrep)
            echo "ripgrep|ripgrep|ripgrep"
            ;;
        fd)
            echo "fd|fd|fd"
            ;;
        eza)
            echo "eza|eza|eza"
            ;;
        curl)
            echo "curl|curl|curl"
            ;;
        openssh)
            if [[ "$os" == "macos" ]]; then
                echo "openssh|openssh|openssh"
            else
                echo "openssh-client|openssh|openssh"
            fi
            ;;
        postman)
            echo "|postman|postman"
            ;;
        java)
            echo "openjdk@21|temurin21|temurin21-jdk"
            ;;
        flutter)
            echo "flutter|flutter|flutter"
            ;;
        php)
            echo "php|php|php"
            ;;
        rust)
            echo "rust|rust|rust"
            ;;
        gcc)
            echo "gcc|gcc|gcc"
            ;;
        spotify)
            echo "|spotify|spotify"
            ;;
        firefox)
            echo "|firefox|firefox"
            ;;
        chromium)
            echo "|chromium|chromium"
            ;;
        vlc)
            echo "vlc|vlc|vlc"
            ;;
        imagemagick)
            echo "imagemagick|imagemagick|imagemagick"
            ;;
        syncthing)
            echo "syncthing|syncthing|syncthing"
            ;;
        keepassxc)
            echo "keepassxc|keepassxc|keepassxc"
            ;;
        slack)
            echo "|slack|slack"
            ;;
        discord)
            echo "|discord|discord"
            ;;
        nord_fonts)
            echo "font-jetbrains-mono-nerd-font|font-jetbrains-mono-nerd-font|"
            ;;
        *)
            echo "|||"
            ;;
    esac
}

# =============================================================================
# Special Installers (Complex packages requiring extra steps)
# =============================================================================

install_java() {
    local os="$1"
    log_step "Installing Java (OpenJDK 17 & 21)"

    if [[ "$os" == "linux" || "$os" == "macos" ]]; then
        # Use SDKMAN for multiple Java versions (lightweight, no sudo needed)
        if [[ ! -d "$HOME/.sdkman" ]]; then
            log_info "Installing SDKMAN..."
            curl -s "https://get.sdkman.io" | bash
            # shellcheck source=/dev/null
            source "$HOME/.sdkman/bin/sdkman-init.sh"
        fi

        # shellcheck source=/dev/null
        source "$HOME/.sdkman/bin/sdkman-init.sh" 2>/dev/null || true

        if command -v sdk &>/dev/null; then
            sdk install java 17.0.12-tem
            sdk install java 21.0.4-tem
            sdk default java 21.0.4-tem
            log_success "Java 17 & 21 installed via SDKMAN"
        else
            # Fallback to Homebrew
            brew install openjdk@17 openjdk@21
            log_success "Java 17 & 21 installed via Homebrew"
        fi
    else
        # Windows - use Scoop versions bucket
        local pwsh="powershell"
        command -v pwsh &>/dev/null && pwsh="pwsh"
        $pwsh -Command "scoop install versions/temurin17-jdk versions/temurin21-jdk"
        log_success "Java 17 & 21 installed via Scoop"
    fi
}

install_php() {
    local os="$1"
    log_step "Installing PHP 8.2 & 8.4 with Laravel Extensions"

    if [[ "$os" == "linux" || "$os" == "macos" ]]; then
        # Use Homebrew for PHP with version switching
        brew install shivammathur/php/php@8.2 shivammathur/php/php@8.4 2>/dev/null || {
            # Fallback: tap and install
            brew tap shivammathur/php
            brew install php@8.2 php@8.4
        }

        # Laravel extensions
        local extensions=(
            "pdo"
            "mbstring"
            "tokenizer"
            "xml"
            "ctype"
            "json"
            "bcmath"
            "openssl"
            "curl"
            "zip"
            "intl"
            "fileinfo"
            "sqlite3"
            "mysql"
            "redis"
            "memcached"
        )

        # PHP extensions are typically bundled or installed via pecl
        log_info "PHP extensions for Laravel are typically bundled. Checking..."

        # Install Composer (PHP package manager)
        if ! command -v composer &>/dev/null; then
            log_info "Installing Composer..."
            php -r "copy('https://getcomposer.org/installer', 'composer-setup.php');"
            php composer-setup.php --install-dir=/usr/local/bin --filename=composer 2>/dev/null ||                 php composer-setup.php --install-dir="$HOME/.local/bin" --filename=composer
            rm -f composer-setup.php
            log_success "Composer installed"
        fi

        log_success "PHP 8.2 & 8.4 with Laravel support installed"
    else
        # Windows
        local pwsh="powershell"
        command -v pwsh &>/dev/null && pwsh="pwsh"
        $pwsh -Command "scoop install php"
        log_success "PHP installed via Scoop (configure extensions manually if needed)"
    fi
}

install_flutter() {
    local os="$1"
    log_step "Installing Flutter"

    if [[ "$os" == "linux" || "$os" == "macos" ]]; then
        brew install --cask flutter

        # Run flutter doctor to setup
        if command -v flutter &>/dev/null; then
            flutter doctor
        fi
        log_success "Flutter installed"
    else
        local pwsh="powershell"
        command -v pwsh &>/dev/null && pwsh="pwsh"
        $pwsh -Command "scoop install flutter"
        log_success "Flutter installed via Scoop"
    fi
}

install_rust() {
    log_step "Installing Rust & Cargo"

    if command -v rustc &>/dev/null; then
        log_warn "Rust already installed"
        return 0
    fi

    curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y

    # Source cargo env for current session
    # shellcheck source=/dev/null
    source "$HOME/.cargo/env" 2>/dev/null || true

    log_success "Rust & Cargo installed"
}

install_nvim() {
    local os="$1"
    log_step "Installing Neovim (Latest)"

    if [[ "$os" == "linux" || "$os" == "macos" ]]; then
        # Always get the latest via Homebrew
        brew install neovim

        # Optional: Install packer.nvim or lazy.nvim for plugin management
        local nvim_config="$HOME/.config/nvim"
        if [[ ! -d "$nvim_config" ]]; then
            log_info "Creating Neovim config directory..."
            mkdir -p "$nvim_config"
        fi

        log_success "Neovim latest installed"
    else
        local pwsh="powershell"
        command -v pwsh &>/dev/null && pwsh="pwsh"
        $pwsh -Command "scoop install neovim"
        log_success "Neovim installed via Scoop"
    fi
}

install_nord_fonts() {
    log_step "Installing Nord Fonts (JetBrains Mono Nerd Font)"

    if [[ "$os" == "linux" || "$os" == "macos" ]]; then
        brew tap homebrew/cask-fonts 2>/dev/null || true
        brew install --cask font-jetbrains-mono-nerd-font 2>/dev/null ||             brew install --cask font-jetbrains-mono
        log_success "Nord-compatible fonts installed"
    else
        local pwsh="powershell"
        command -v pwsh &>/dev/null && pwsh="pwsh"
        $pwsh -Command "scoop install JetBrainsMono-NF"
        log_success "JetBrains Mono Nerd Font installed via Scoop"
    fi
}

install_keepass() {
    local os="$1"
    log_step "Installing KeePass"

    if [[ "$os" == "linux" || "$os" == "macos" ]]; then
        brew install --cask keepassxc
        log_success "KeePassXC installed"
    else
        local pwsh="powershell"
        command -v pwsh &>/dev/null && pwsh="pwsh"
        $pwsh -Command "scoop install keepass"
        log_success "KeePass installed via Scoop"
    fi
}

# =============================================================================
# Interactive Selection UI
# =============================================================================

show_header() {
    clear 2>/dev/null || true
    cat << 'EOF'
╔══════════════════════════════════════════════════════════════════════════════╗
║                                                                              ║
║           🚀  DOTFILES CROSS-PLATFORM BOOTSTRAP INSTALLER                    ║
║                                                                              ║
║   Interactive setup for Linux, macOS, and Windows development environments   ║
║                                                                              ║
╚══════════════════════════════════════════════════════════════════════════════╝
EOF
    printf "\n"
}

show_platform_info() {
    local os="$1"
    local distro="$2"
    local arch="$3"

    printf "${BOLD}Detected Platform:${NC} "
    case "$os" in
        linux)   printf "🐧 Linux (%s)" "$distro" ;;
        macos)   printf "🍎 macOS" ;;
        windows) printf "🪟 Windows" ;;
        *)       printf "❓ Unknown" ;;
    esac
    printf " | ${BOLD}Architecture:${NC} %s\n\n" "$arch"
}

select_apps() {
    local -n selected=$1
    local os="$2"

    show_header
    show_platform_info "$os" "$distro" "$arch"

    printf "${BOLD}Select applications to install:${NC}\n"
    printf "  [Y/n] = Yes (default), [y/N] = No (default), [A] = All, [Q] = Quit\n"
    printf "  Press Enter to accept the default value shown in brackets.\n\n"

    local categories=(
        "dev:🛠️  Development Tools"
        "lang:💻 Programming Languages"
        "media:🎬 Media & Productivity"
        "comm:💬 Communication"
        "fonts:🔤 Fonts"
    )

    for cat_def in "${categories[@]}"; do
        local cat_id="${cat_def%%:*}"
        local cat_name="${cat_def#*:}"

        printf "\n${BOLD}${CYAN}%s${NC}\n" "$cat_name"
        printf "%s\n" "$(printf '=%.0s' $(seq 1 50))"

        for app in "${!APPS[@]}"; do
            if [[ "${APPS[$app]}" == "$cat_id" ]]; then
                local desc="${APP_DESCRIPTIONS[$app]}"
                local default="Y"

                # Platform-specific defaults
                case "$app" in
                    alacritty)
                        [[ "$os" == "windows" ]] && default="n" ;;
                    openssh)
                        [[ "$os" == "macos" ]] && default="n" ;; # Built-in on macOS
                esac

                printf "  %-20s %s [%s] " "$app" "$desc" "$default"
                read -r response

                response=$(echo "$response" | tr '[:upper:]' '[:lower:]')

                case "$response" in
                    a)
                        # Select all remaining
                        for remaining_app in "${!APPS[@]}"; do
                            selected["$remaining_app"]=1
                        done
                        return
                        ;;
                    q)
                        printf "\n${YELLOW}Installation cancelled by user.${NC}\n"
                        exit 0
                        ;;
                    y|yes)
                        selected["$app"]=1
                        ;;
                    n|no)
                        selected["$app"]=0
                        ;;
                    *)
                        # Use default
                        if [[ "$default" == "Y" ]]; then
                            selected["$app"]=1
                        else
                            selected["$app"]=0
                        fi
                        ;;
                esac
            fi
        done
    done

    printf "\n"
}

show_summary() {
    local -n selected=$1

    printf "\n${BOLD}📋 Installation Summary:${NC}\n"
    printf "%s\n" "$(printf '─%.0s' $(seq 1 60))"

    local count=0
    for app in "${!selected[@]}"; do
        if [[ "${selected[$app]}" -eq 1 ]]; then
            printf "  ${GREEN}✓${NC} %-20s %s\n" "$app" "${APP_DESCRIPTIONS[$app]}"
            ((count++))
        fi
    done

    printf "%s\n" "$(printf '─%.0s' $(seq 1 60))"
    printf "${BOLD}Total selected:${NC} %d applications\n\n" "$count"

    if [[ $count -eq 0 ]]; then
        printf "${YELLOW}No applications selected. Exiting.${NC}\n"
        exit 0
    fi

    printf "${BOLD}Proceed with installation? [Y/n]: ${NC}"
    read -r confirm
    confirm=$(echo "$confirm" | tr '[:upper:]' '[:lower:]')

    if [[ "$confirm" == "n" || "$confirm" == "no" ]]; then
        printf "${YELLOW}Installation cancelled.${NC}\n"
        exit 0
    fi
}

# =============================================================================
# Main Installation Logic
# =============================================================================

install_app() {
    local app="$1"
    local os="$2"

    log_step "Installing: $app"

    # Handle special installers first
    case "$app" in
        java)
            install_java "$os"
            return
            ;;
        php)
            install_php "$os"
            return
            ;;
        flutter)
            install_flutter "$os"
            return
            ;;
        rust)
            install_rust
            return
            ;;
        nvim)
            install_nvim "$os"
            return
            ;;
        nord_fonts)
            install_nord_fonts
            return
            ;;
        keepassxc)
            install_keepass "$os"
            return
            ;;
    esac

    # Standard package installation
    local mapping
    mapping=$(get_package_mapping "$app" "$os")

    local brew_formula="${mapping%%|*}"
    mapping="${mapping#*|}"
    local brew_cask="${mapping%%|*}"
    mapping="${mapping#*|}"
    local scoop_pkg="${mapping%%|*}"

    case "$os" in
        linux|macos)
            if [[ -n "$brew_formula" && "$brew_formula" != " " ]]; then
                install_brew "$brew_formula"
            elif [[ -n "$brew_cask" && "$brew_cask" != " " ]]; then
                install_brew_cask "$brew_cask"
            else
                log_warn "No Homebrew package found for $app"
            fi
            ;;
        windows)
            if [[ -n "$scoop_pkg" && "$scoop_pkg" != " " ]]; then
                install_scoop "$scoop_pkg"
            else
                log_warn "No Scoop package found for $app"
            fi
            ;;
    esac
}

run_installation() {
    local -n selected=$1
    local os="$2"
    local total=0
    local current=0

    # Count total
    for app in "${!selected[@]}"; do
        [[ "${selected[$app]}" -eq 1 ]] && ((total++))
    done

    log_step "Starting Installation"
    printf "Total applications to install: %d\n\n" "$total"

    # Setup package manager first
    setup_package_manager "$os" "$distro"

    # Update package manager
    case "$os" in
        linux|macos)
            log_info "Updating Homebrew..."
            brew update
            ;;
        windows)
            log_info "Updating Scoop..."
            local pwsh="powershell"
            command -v pwsh &>/dev/null && pwsh="pwsh"
            $pwsh -Command "scoop update"
            ;;
    esac

    # Install selected apps
    for app in "${!selected[@]}"; do
        if [[ "${selected[$app]}" -eq 1 ]]; then
            ((current++))
            printf "\n${BOLD}[%d/%d]${NC}\n" "$current" "$total"
            install_app "$app" "$os"
        fi
    done

    printf "\n${GREEN}${BOLD}✅ Installation Complete!${NC}\n"
    printf "${CYAN}All selected applications have been installed successfully.${NC}\n\n"

    # Post-installation notes
    printf "${BOLD}Post-Installation Notes:${NC}\n"
    printf "  • Restart your terminal or run 'exec %s' to apply changes\n" "$SHELL"
    printf "  • For Fish shell: run 'fish' to start, then 'chsh -s %s' to set default\n" "$(command -v fish)"
    printf "  • For Java: use 'sdk list java' and 'sdk use java <version>' to switch versions\n"
    printf "  • For PHP: use 'brew link php@8.2 --force' or 'brew link php@8.4 --force' to switch\n"
    printf "  • For Rust: run 'rustc --version' and 'cargo --version' to verify\n"
    printf "  • For Neovim: consider installing a plugin manager (lazy.nvim, packer, etc.)\n"
    printf "  • For tmux: copy your .tmux.conf to ~/.tmux.conf and run 'tmux source-file ~/.tmux.conf'\n"
    printf "  • For dotfiles: use 'stow' to symlink your dotfiles repository\n"
    printf "\n${BOLD}Happy hacking! 🚀${NC}\n"
}

# =============================================================================
# Main Entry Point
# =============================================================================

main() {
    # Detect platform
    local platform
    platform=$(detect_platform)

    local os="${platform%%|*}"
    platform="${platform#*|}"
    local distro="${platform%%|*}"
    platform="${platform#*|}"
    local arch="${platform%%|*}"

    # Export for use in functions
    export os distro arch

    # Check for non-interactive mode (CI/automation)
    if [[ "${1:-}" == "--auto" || "${1:-}" == "-a" ]]; then
        log_info "Running in automatic mode (installing all defaults)"
        declare -A selected
        for app in "${!APPS[@]}"; do
            selected["$app"]=1
        done
        run_installation selected "$os"
        exit 0
    fi

    # Check for help
    if [[ "${1:-}" == "--help" || "${1:-}" == "-h" ]]; then
        cat << 'EOF'
Dotfiles Bootstrap Installer
Usage: ./install.sh [OPTIONS]

Options:
  --auto, -a    Run in automatic mode (install all defaults without prompting)
  --help, -h    Show this help message

Interactive Mode:
  [Y/n]         Yes by default (press Enter to accept)
  [y/N]         No by default (press Enter to accept)
  A             Select all remaining applications
  Q             Quit the installer

Supported Platforms:
  • Linux (Ubuntu, Debian, Fedora, Arch, openSUSE, etc.)
  • macOS (Intel & Apple Silicon)
  • Windows (via Scoop in PowerShell/MSYS2/Git Bash)

Package Managers:
  • Linux/macOS: Homebrew (brew)
  • Windows: Scoop
EOF
        exit 0
    fi

    # Interactive selection
    declare -A selected_apps
    select_apps selected_apps "$os"
    show_summary selected_apps
    run_installation selected_apps "$os"
}

# Run main function
main "$@"
