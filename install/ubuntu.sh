#!/usr/bin/env bash
set -euo pipefail

sudo apt-get update -y
sudo apt-get install -y \
  git curl wget zsh tree jq unzip rsync \
  build-essential ca-certificates \
  python3 python3-venv python3-pip pipx \
  libssl-dev zlib1g-dev libbz2-dev libreadline-dev libsqlite3-dev \
  llvm libncursesw5-dev xz-utils tk-dev libxml2-dev libxmlsec1-dev libffi-dev liblzma-dev || true

python3 -m pip install --upgrade pip || true
python3 -m pip install --user pipx || true
python3 -m pipx ensurepath || true

if ! command -v poetry >/dev/null 2>&1; then
  pipx install poetry || true
fi

if [ ! -d "$HOME/.nvm" ]; then
  curl -fsSL https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.1/install.sh | bash
fi

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && . "$NVM_DIR/nvm.sh"

nvm install --lts || true
nvm use --lts || true

if command -v code >/dev/null 2>&1 && [ -f "vscode/extensions.txt" ]; then
  while IFS= read -r ext; do
    [ -n "$ext" ] && code --install-extension "$ext" --force || true
  done < vscode/extensions.txt
fi

echo "OK"
