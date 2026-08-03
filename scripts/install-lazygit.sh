#######################################
# LazyGit
########################################

echo "⚡ Installing LazyGit..."

VERSION=$(curl -s https://api.github.com/repos/jesseduffield/lazygit/releases/latest \
  | grep -Po '"tag_name": *"v\K[^"]*')

ARCH=$(uname -m)

if [[ "$ARCH" == "aarch64" ]]; then
    ARCH="arm64"
fi

curl -Lo /tmp/lazygit.tar.gz \
  "https://github.com/jesseduffield/lazygit/releases/download/v${VERSION}/lazygit_${VERSION}_Linux_${ARCH}.tar.gz"

tar -xf /tmp/lazygit.tar.gz -C /tmp

sudo install /tmp/lazygit -D -t /usr/local/bin/
