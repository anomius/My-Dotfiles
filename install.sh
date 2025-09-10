#!/bin/bash

# Linux Dotfiles Installation Script
# Supports Ubuntu/Debian systems with zsh, starship, and anifetch

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Helper functions
print_status() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Check if running on supported system
check_system() {
    if [[ ! -f /etc/debian_version ]]; then
        print_error "This script is designed for Debian/Ubuntu systems"
        exit 1
    fi
}

# Update system packages
update_system() {
    print_status "Updating system packages..."
    sudo apt-get update -y
    sudo apt-get upgrade -y
    print_success "System updated"
}

# Install required packages
install_packages() {
    print_status "Installing required packages..."
    
    # Basic packages
    local packages=(
        "neofetch"
        "tree" 
        "python3"
        "python3-pip"
        "python3-venv"
        "pipx"
        "curl"
        "wget"
        "git"
        "zsh"
        "bc"
        "chafa"
        "ffmpeg"
        "build-essential"
    )
    
    sudo apt-get install -y "${packages[@]}"
    print_success "Basic packages installed"
    
    # Ensure pipx path
    pipx ensurepath
    
    # Install uv (Python package manager)
    print_status "Installing uv (Python package manager)..."
    curl -LsSf https://astral.sh/uv/install.sh | sh
    source $HOME/.local/bin/uv
    
    # Install Rust
    print_status "Installing Rust..."
    if ! command -v rustc &> /dev/null; then
        curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y
        source "$HOME/.cargo/env"
        print_success "Rust installed"
    else
        print_warning "Rust already installed"
    fi
}

# Install Oh My Zsh
install_oh_my_zsh() {
    print_status "Installing Oh My Zsh..."
    if [[ ! -d "$HOME/.oh-my-zsh" ]]; then
        sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
        print_success "Oh My Zsh installed"
    else
        print_warning "Oh My Zsh already installed"
    fi
}

# Install Starship prompt
install_starship() {
    print_status "Installing Starship prompt..."
    if ! command -v starship &> /dev/null; then
        curl -sS https://starship.rs/install.sh | sh -s -- -y
        print_success "Starship installed"
    else
        print_warning "Starship already installed"
    fi
}

# Install anifetch
install_anifetch() {
    print_status "Installing anifetch..."
    
    # Make sure pipx is in PATH
    export PATH="$PATH:$HOME/.local/bin"
    
    # Install anifetch via pipx
    pipx install git+https://github.com/Notenlish/anifetch.git
    print_success "Anifetch installed"
}

# Create symbolic links for dotfiles
link_dotfiles() {
    print_status "Creating symbolic links for dotfiles..."
    
    local dotfiles_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
    
    # Backup existing files
    backup_dir="$HOME/.dotfiles_backup_$(date +%Y%m%d_%H%M%S)"
    mkdir -p "$backup_dir"
    
    # Link Zsh configuration
    if [[ -f "$HOME/.zshrc" ]]; then
        mv "$HOME/.zshrc" "$backup_dir/"
    fi
    ln -sf "$dotfiles_dir/zsh/.zshrc" "$HOME/.zshrc"
    
    # Link Git configuration
    if [[ -f "$HOME/.gitconfig" ]]; then
        mv "$HOME/.gitconfig" "$backup_dir/"
    fi
    ln -sf "$dotfiles_dir/git/.gitconfig" "$HOME/.gitconfig"
    
    # Link Starship configuration
    mkdir -p "$HOME/.config"
    if [[ -f "$HOME/.config/starship.toml" ]]; then
        mv "$HOME/.config/starship.toml" "$backup_dir/"
    fi
    ln -sf "$dotfiles_dir/starship/starship.toml" "$HOME/.config/starship.toml"
    
    # Link Neofetch configuration
    mkdir -p "$HOME/.config/neofetch"
    if [[ -f "$HOME/.config/neofetch/config.conf" ]]; then
        mv "$HOME/.config/neofetch/config.conf" "$backup_dir/"
    fi
    ln -sf "$dotfiles_dir/neofetch/config.conf" "$HOME/.config/neofetch/config.conf"
    
    # Copy example video for anifetch
    mkdir -p "$HOME/.local/share/anifetch/assets"
    if [[ -f "$dotfiles_dir/assets/example.mp4" ]]; then
        cp "$dotfiles_dir/assets/example.mp4" "$HOME/.local/share/anifetch/assets/"
    fi
    
    print_success "Dotfiles linked (backups in $backup_dir)"
}

# Set Zsh as default shell
set_default_shell() {
    if [[ "$SHELL" != "$(which zsh)" ]]; then
        print_status "Setting Zsh as default shell..."
        chsh -s "$(which zsh)"
        print_success "Zsh set as default shell (restart terminal to take effect)"
    else
        print_warning "Zsh is already the default shell"
    fi
}

# Main installation function
main() {
    print_status "Starting dotfiles installation..."
    
    check_system
    update_system
    install_packages
    install_oh_my_zsh
    install_starship
    install_anifetch
    link_dotfiles
    set_default_shell
    
    print_success "Installation completed!"
    print_status "Please restart your terminal or run 'source ~/.zshrc' to apply changes"
    print_status "Test anifetch with: anifetch example.mp4 -r 10 -W 40 -H 20"
}

# Run main function
main "$@"