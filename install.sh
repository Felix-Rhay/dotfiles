#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "📁 Dotfiles location: $REPO_DIR"


########################################
# Package installation
########################################

install_packages() {

    if command -v apt &> /dev/null; then
        echo "🐧 Debian-based system detected"

        sudo apt update

        xargs -a "$REPO_DIR/packages/apt.txt" sudo apt install -y

    elif command -v pacman &> /dev/null; then
        echo "🏔 Arch Linux detected"

        sudo pacman -Syu --needed --noconfirm

        sudo pacman -S --needed --noconfirm $(cat "$REPO_DIR/packages/pacman.txt")

        bash "$REPO_DIR/install-yay.sh"

    else
        echo "❌ Unsupported distribution"
        exit 1
    fi
}


########################################
# Install applications
########################################

# install_packages
#
# bash "$REPO_DIR/install-nvim.sh"
# bash "$REPO_DIR/install-lazygit.sh"
# bash "$REPO_DIR/install-tpm.sh"


########################################
# Symlinks
########################################

echo "🔗 Creating symbolic links..."

mkdir -p ~/.config

ln -sfn "$REPO_DIR/nvim" ~/.config/nvim
ln -sfn "$REPO_DIR/tmux/tmux.conf" ~/.tmux.conf
ln -sfn "$REPO_DIR/bash/.bashrc" ~/.bashrc
ln -sfn "$REPO_DIR/hypr" ~/.config/hypr
ln -sfn "$REPO_DIR/hyprpaper" ~/.config/hyprpaper
ln -sfn "$REPO_DIR/yay" ~/.config/yay
ln -sfn "$REPO_DIR/tmux/plugins/tpm" ~/.config/tmux/plugins/tpm

########################################
# Finish
########################################

echo ""
echo "✅ Setup complete!"
echo "Restart your terminal."
