#!/usr/bin/env bash
set -e

DOTFILES_DIR="$(cd "$(dirname "$0")" && pwd)"

link_file() {
    local src="$DOTFILES_DIR/$1"
    local dest="$HOME/$1"

    mkdir -p "$(dirname "$dest")"
    ln -sf "$src" "$dest"
    echo "Linked $src → $dest"
}

echo "🔗 Linking dotfiles..."

link_file .bashrc
link_file .tmux.conf
link_file .gitconfig
link_file .config/starship.toml

# macOS-specific
if [[ "$OSTYPE" == "darwin"* ]]; then
    link_file .zshrc
fi

# Install starship if missing
if ! command -v starship &>/dev/null; then
    echo "🌟 Installing starship..."
    curl -fsSL https://starship.rs/install.sh | bash -s -- -y
fi

echo "✅ Dotfiles installed successfully"
