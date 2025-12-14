#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")" && pwd)"
TS="$(date +%Y%m%d-%H%M%S)"

log(){ echo "-----> $*"; }
warn(){ echo "WARNING: $*" >&2; }

backup_real_file() {
  local target="$1"
  if [[ -e "$target" && ! -L "$target" ]]; then
    mv "$target" "$target.backup.$TS"
    log "Backed up $target -> $target.backup.$TS"
  fi
}

ensure_symlink() {
  local src="$1"
  local dst="$2"

  [[ -e "$src" ]] || { warn "Missing source: $src"; return 0; }

  mkdir -p "$(dirname "$dst")"

  if [[ -L "$dst" ]]; then
    local cur
    cur="$(readlink "$dst")"
    if [[ "$cur" == "$src" ]]; then
      log "OK: $dst -> $src"
      return 0
    fi
    rm "$dst"
  elif [[ -e "$dst" ]]; then
    backup_real_file "$dst"
  fi

  ln -s "$src" "$dst"
  log "Linked: $dst -> $src"
}

ensure_symlink "$ROOT_DIR/shell/zshrc" "$HOME/.zshrc"
ensure_symlink "$ROOT_DIR/shell/gitconfig" "$HOME/.gitconfig"
ensure_symlink "$ROOT_DIR/shell/aliases" "$HOME/.aliases"

if [[ "$(uname)" == "Darwin" ]]; then
  CODE_PATH="$HOME/Library/Application Support/Code/User"
else
  CODE_PATH="$HOME/.config/Code/User"
  [[ -d "$CODE_PATH" ]] || CODE_PATH="$HOME/.vscode-server/data/Machine"
fi

ensure_symlink "$ROOT_DIR/vscode/settings.json" "$CODE_PATH/settings.json"
ensure_symlink "$ROOT_DIR/vscode/keybindings.json" "$CODE_PATH/keybindings.json"

log "Done"
