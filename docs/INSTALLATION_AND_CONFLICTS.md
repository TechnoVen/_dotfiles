# Installation & Conflict Handling

This repo sets up a consistent development environment and editor configuration for students on:
- macOS
- Ubuntu (Linux)
- Windows 11 via WSL2 (Ubuntu)

Safe to re-run installers. Conflicts are backed up and replaced with symlinks.

## What gets installed
- Git, curl, zsh, tree, jq, unzip, rsync
- Python (pip + venv default)
- pipx + Poetry (optional)
- Node.js via nvm (Ubuntu/macOS installers)
- VS Code extensions (if `code` exists)

## What ./install.sh does
Symlinks:
- ~/.zshrc -> shell/zshrc
- ~/.gitconfig -> shell/gitconfig
- ~/.aliases -> shell/aliases
- VS Code settings/keybindings -> vscode/*

Backups:
- ~/.zshrc.backup.<timestamp> (only if it was a real file)

## Install examples (macOS)
git clone https://github.com/<your-user>/_dotfiles.git ~/code/_dotfiles
cd ~/code/_dotfiles
bash install/macos.sh
bash bootstrap/make_code_tree.sh
./install.sh
exec zsh

## Install examples (Ubuntu)
git clone https://github.com/<your-user>/_dotfiles.git ~/code/_dotfiles
cd ~/code/_dotfiles
bash install/ubuntu.sh
bash bootstrap/make_code_tree.sh
./install.sh
exec zsh

## Install examples (Windows 11 WSL2)
PowerShell:
git clone https://github.com/<your-user>/_dotfiles.git $env:USERPROFILE\code\_dotfiles
cd $env:USERPROFILE\code\_dotfiles
powershell -ExecutionPolicy Bypass -File install\windows.ps1

Then inside Ubuntu:
git clone https://github.com/<your-user>/_dotfiles.git ~/code/_dotfiles
cd ~/code/_dotfiles
bash install/wsl-ubuntu.sh
bash bootstrap/make_code_tree.sh
./install.sh
exec zsh

## Fixing conflicts
Check:
./scripts/doctor.sh

Auto-fix:
./scripts/doctor.sh --fix

## Create projects
bootstrap/new_project.sh py hello-python
bootstrap/new_project.sh django hello-django
bootstrap/new_project.sh node hello-node
bootstrap/new_project.sh web hello-web
