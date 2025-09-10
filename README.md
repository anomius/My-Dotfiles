# Modern Linux Dotfiles Setup

A complete dotfiles configuration for Python/JS/Rust developers with modern CLI tools, Starship prompt, and Zsh.

## Directory Structure

```
dotfiles/
├── install.sh              # Main installation script
├── zsh/
│   ├── .zshrc
│   └── aliases.zsh
├── starship/
│   └── starship.toml
├── git/
│   └── .gitconfig
├── neofetch/
│   └── config.conf
├── bat/
│   └── config
├── nvim/
│   └── init.lua           # Neovim configuration
└── scripts/
    └── dev-setup.sh       # Additional dev tools
```

## Installation

```bash
git clone <your-dotfiles-repo> ~/dotfiles
cd ~/dotfiles
chmod +x install.sh
./install.sh
```

## Features

- **Modern CLI Tools**: `bat`, `eza`, `fd`, `ripgrep`, `fzf`, `zoxide`, `lazygit`
- **Zsh** with Oh My Zsh and powerful plugins
- **Starship** prompt optimized for development
- **Development Stack**: Node.js (fnm), Python (uv), Rust, Go
- **Editor**: Neovim with LSP support
- **Git** with delta pager and enhanced diff
- **Custom Neofetch** with personalized ASCII art

## Files Included

### install.sh
Main installation script that:
- Updates system packages
- Installs required dependencies
- Sets up Zsh as default shell
- Installs Oh My Zsh
- Configures Starship prompt
- Installs anifetch for animated system info
- Creates symbolic links for all config files

### .zshrc
Zsh configuration with:
- Oh My Zsh integration
- Starship prompt initialization
- Custom aliases
- Plugin management
- Environment variables

### starship.toml
Starship prompt configuration with:
- Git status indicators
- Programming language versions
- Execution time
- Custom styling

### neofetch/config.conf
Neofetch configuration optimized for anifetch usage

## Usage

After installation:

- **Regular neofetch**: `neofetch`
- **Animated neofetch**: `anifetch example.mp4 -r 10 -W 40 -H 20`
- **With sound**: `anifetch video.mp4 -s audio.mp3`
- **Using fastfetch**: `anifetch video.mp4 -ff`

## Customization

- Edit `starship/starship.toml` to customize your prompt
- Modify `zsh/aliases.zsh` to add personal aliases
- Place your own video files in `~/.local/share/anifetch/assets/`
- Adjust neofetch configuration in `neofetch/config.conf`

## Requirements

- Ubuntu/Debian-based Linux distribution
- Internet connection for package installation
- sudo privileges

## Post-Installation

1. Restart your terminal or run `source ~/.zshrc`
2. Test anifetch: `anifetch example.mp4`
3. Customize configurations as needed
4. Add your own animation files to anifetch assets

## Troubleshooting

- If anifetch fails, ensure all dependencies are installed: `bc`, `chafa`, `ffmpeg`
- For libxml2 issues on some systems, install: `sudo apt install libxml2`
- Use `anifetch --force-render` if cached animations need updating