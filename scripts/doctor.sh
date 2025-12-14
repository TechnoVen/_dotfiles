set -e
for f in ~/.zshrc ~/.gitconfig; do
  [ -L "$f" ] || echo "missing symlink: $f"
done
