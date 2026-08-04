echo "🧠 Installing Neovim..."

NVIM_URL="https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.tar.gz"
TMP="/tmp/nvim.tar.gz"

mkdir -p TMP

curl -L "$NVIM_URL" -o "$TMP"

sudo rm -rf /opt/nvim-linux-x86_64
sudo tar -C /opt -xzf "$TMP"
