#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "🗑 Removing dotfiles..."


########################################
# Remove symbolic links
########################################

remove_link() {
    local target="$1"

    if [ -L "$target" ]; then
        echo "Removing $target"
        rm "$target"
    else
        echo "Skipping $target (not a symlink)"
    fi
}

remove_link "$HOME/.config/nvim"
remove_link "$HOME/.tmux.conf"
remove_link "$HOME/.bashrc"
remove_link "$HOME/.config/hypr"
remove_link "$HOME/.config/hyprpaper"
remove_link "$HOME/.config/yay"
remove_link "$HOME/.config/tmux/plugins/tpm"

########################################
# Remove installed programs
########################################

echo ""
echo "📦 Removing packages..."

if command -v apt &> /dev/null; then

    echo "🐧 Debian detected"

    if [[ -f "$REPO_DIR/packages/apt.txt" ]]; then
        xargs -a "$REPO_DIR/packages/apt.txt" \
            sudo apt remove -y
    fi

elif command -v pacman &> /dev/null; then

    echo "🏔 Arch detected"

    if [[ -f "$REPO_DIR/packages/pacman.txt" ]]; then

        sudo pacman -R --noconfirm \
            $(cat "$REPO_DIR/packages/pacman.txt")

    fi

else
    echo "❌ Unsupported distribution"
    exit 1
fi

########################################
# Remove manually installed tools
########################################

echo ""
echo "🧹 Removing custom installations..."

# Remove nvim
sudo rm -rf /opt/nvim-linux-x86_64
rm -rf ~/.config/nvim
rm -rf ~/.local/share/nvim
rm -rf ~/.local/state/nvim
rm -rf ~/.cache/nvim

# Remove lazygit
sudo rm -f /usr/local/bin/lazygit

# Remove npm cache
npm cache clean --force || true

# Remove tmux configuration
echo "🪟 Removing tmux configuration..."

rm -f ~/.tmux.conf

# TPM (Tmux Plugin Manager)
rm -rf ~/.tmux/plugins/tpm

########################################
# Finish
########################################

echo ""
echo "✅ Uninstall complete!"
echo ""
echo "Some config files may remain:"
echo "  ~/.config"
echo "  ~/.cache"
echo "  ~/.local/share"
