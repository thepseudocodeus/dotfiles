# WARP.md

This file provides guidance to WARP (warp.dev) when working with code in this repository.

## Repository Overview

This is a personal dotfiles repository that manages shell configurations, Git settings, tmux configuration, and starship prompt customization. The repository uses symlinks to manage dotfiles across different environments (macOS and Linux).

## Essential Commands

### Installation and Setup
```bash
# Install dotfiles (creates symlinks to home directory)
./install.sh

# Manually link a specific dotfile
ln -sf "$(pwd)/.zshrc" "$HOME/.zshrc"

# Test configuration changes
source ~/.zshrc  # or ~/.bashrc
```

### Development Workflow
```bash
# Check current shell environment
echo $SHELL

# Reload shell configuration after changes
exec $SHELL  # or source ~/.zshrc

# Test starship prompt configuration
starship config

# Check micromamba environments
micromamba env list
```

## Architecture

### Core Components

**install.sh**: Central installation script that:
- Creates symlinks from repository files to home directory locations
- Handles OS-specific configurations (macOS vs Linux)
- Installs starship prompt if not present
- Uses a `link_file()` function for consistent symlinking

**Shell Configurations** (`.zshrc`, `.bashrc`):
- Shared configuration patterns between shells
- Micromamba integration with auto-activation of 'dev' environment
- Starship prompt initialization
- Common aliases for development workflow
- Platform-specific PATH modifications (Homebrew on macOS)

**Git Configuration** (`.gitconfig`):
- User identity settings
- Editor preference (nvim)
- Default branch configuration
- Useful aliases for common Git operations

**Terminal Enhancement**:
- **tmux** (`.tmux.conf`): Session management with vi-mode keys, mouse support, and custom keybindings
- **starship** (`.config/starship.toml`): Cross-shell prompt with Git integration and language indicators

### Configuration Philosophy

The repository follows these patterns:
- **Cross-platform compatibility**: Conditional logic for macOS vs Linux
- **Tool integration**: Seamless integration between micromamba, starship, and shell environments
- **Symlink management**: All configurations maintained in repository and linked to system locations
- **Development-focused**: Aliases and configurations optimized for software development workflows

### Key Integrations

**Micromamba**: Python environment management with automatic 'dev' environment activation
**Starship**: Modern prompt with Git status, language detection, and visual indicators
**Neovim**: Default editor across Git and shell configurations
**Homebrew**: macOS package manager PATH integration

## Environment-Specific Notes

### macOS Specific
- Uses zsh as primary shell (`.zshrc` only linked on macOS)
- Homebrew path configuration in `/opt/homebrew/bin`
- Darwin OS detection in install script

### Linux Specific  
- Relies primarily on bash configuration
- Standard Unix paths and tools
- Micromamba installation typically in `/usr/local/bin`

## Configuration Testing

When making changes:
1. Test install script in clean environment: `./install.sh`
2. Verify shell reload: `exec $SHELL`
3. Check tool integrations: `starship config`, `micromamba env list`
4. Test aliases and prompt functionality
5. Verify cross-platform compatibility if possible
