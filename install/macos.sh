#!/usr/bin/env bash
set -euo pipefail

export NONINTERACTIVE=1

if ! command -v xcode-select >/dev/null 2>&1; then
  echo "Installing Xcode Command Line Tools..."
  xcode-select --install || true
fi

if ! command -v brew >/dev/null 2>&1; then
  echo "Installing Homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

eval "$(/opt/homebrew/bin/brew shellenv 2>/dev/null || /usr/local/bin/brew shellenv)"

brew update || true

brew install \
  git curl wget zsh tree jq unzip rsync \
  python@3.12 pipx \
  openssl readline sqlite3 xz zlib tcl-tk || true

brew install pyenv || true
brew install nvm || true

if ! grep -q 'pyenv init' "$HOME/.zshrc" 2>/dev/null; then
  echo 'export PYENV_ROOT="$HOME/.pyenv"' >> "$HOME/.zshrc"
  echo 'command -v pyenv >/dev/null && eval "$(pyenv init -)"' >> "$HOME/.zshrc"
fi

mkdir -p "$HOME/.nvm"
if ! grep -q 'NVM_DIR' "$HOME/.zshrc" 2>/dev/null; then
  echo 'export NVM_DIR="$HOME/.nvm"' >> "$HOME/.zshrc"
  echo '[ -s "$(brew --prefix nvm)/nvm.sh" ] && \. "$(brew --prefix nvm)/nvm.sh"' >> "$HOME/.zshrc"
fi

python3 -m pip install --upgrade pip || true
python3 -m pip install --user pipx || true
python3 -m pipx ensurepath || true

if ! command -v poetry >/dev/null 2>&1; then
  pipx install poetry || true
fi

if command -v nvm >/dev/null 2>&1; then
  nvm install --lts || true
  nvm use --lts || true
fi

if command -v code >/dev/null 2>&1 && [ -f "vscode/extensions.txt" ]; then
  while IFS= read -r ext; do
    [ -n "$ext" ] && code --install-extension "$ext" --force || true
  done < vscode/extensions.txt
fi

echo "OK"
