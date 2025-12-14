$ErrorActionPreference = "Stop"

wsl --install -d Ubuntu 2>$null | Out-Null
wsl --set-default Ubuntu 2>$null | Out-Null

if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
  Write-Host "winget not found. Install 'App Installer' from Microsoft Store, then rerun."
  exit 1
}

winget install -e --id Microsoft.WindowsTerminal --accept-package-agreements --accept-source-agreements 2>$null
winget install -e --id Microsoft.VisualStudioCode --accept-package-agreements --accept-source-agreements 2>$null

Write-Host "Next steps:"
Write-Host "1) Open Ubuntu (WSL) and run:"
Write-Host "   git clone https://github.com/TechnoVen/_dotfiles.git ~/code/_dotfiles"
Write-Host "   cd ~/code/_dotfiles && bash install/wsl-ubuntu.sh && ./install.sh && exec zsh"
Write-Host "2) In VS Code, install extension: 'Remote - WSL'"
