#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
FIX="${1:-}"

ok(){ echo "OK: $*"; }
bad(){ echo "BAD: $*"; }
fix(){ echo "FIX: $*"; }

check_link() {
  local dst="$1"
  local src="$2"

  if [[ -L "$dst" ]]; then
    local cur
    cur="$(readlink "$dst")"
    [[ "$cur" == "$src" ]] && ok "$dst -> $src" || bad "$dst points to $cur (expected $src)"
  elif [[ -e "$dst" ]]; then
    bad "$dst exists but is not a symlink"
  else
    bad "$dst missing"
  fi
}

if [[ "$FIX" == "--fix" ]]; then
  fix "Running installer to repair links..."
  bash "$ROOT_DIR/install.sh"
fi

check_link "$HOME/.zshrc" "$ROOT_DIR/shell/zshrc"
check_link "$HOME/.gitconfig" "$ROOT_DIR/shell/gitconfig"
check_link "$HOME/.aliases" "$ROOT_DIR/shell/aliases"

if [[ "$(uname)" == "Darwin" ]]; then
  CODE_PATH="$HOME/Library/Application Support/Code/User"
else
  CODE_PATH="$HOME/.config/Code/User"
  [[ -d "$CODE_PATH" ]] || CODE_PATH="$HOME/.vscode-server/data/Machine"
fi

check_link "$CODE_PATH/settings.json" "$ROOT_DIR/vscode/settings.json"
check_link "$CODE_PATH/keybindings.json" "$ROOT_DIR/vscode/keybindings.json"

echo "Doctor complete"
