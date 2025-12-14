#!/usr/bin/env bash
set -euo pipefail

usage() {
  echo "Usage: new_project <type> <name> [--path <dir>]"
  echo "Types: py | django | node | web"
  exit 1
}

TYPE="${1:-}"
NAME="${2:-}"
shift 2 2>/dev/null || true

BASE_PATH="${HOME}/code/products"
while [[ $# -gt 0 ]]; do
  case "$1" in
    --path) BASE_PATH="$2"; shift 2;;
    *) usage;;
  esac
done

[[ -n "$TYPE" && -n "$NAME" ]] || usage

PROJECT_DIR="${BASE_PATH}/${NAME}"
mkdir -p "$PROJECT_DIR"
cd "$PROJECT_DIR"

mkdir -p .ai/prompts .vscode

[ -f .ai/context.md ] || cat > .ai/context.md <<EOT
# Project Context

## One-liner
${NAME} — (fill this)

## Goals
-

## Constraints
-

## Notes
-
EOT

[ -f .ai/architecture.md ] || cat > .ai/architecture.md <<'EOT'
# Architecture

## Overview
-

## Components
-

## Data
-
EOT

[ -f .ai/decisions.md ] || cat > .ai/decisions.md <<'EOT'
# Decisions

- YYYY-MM-DD: Decision — Reason
EOT

[ -f .ai/conventions.md ] || cat > .ai/conventions.md <<'EOT'
# Conventions

- Naming:
- Style:
- Testing:
EOT

if [ ! -f .vscode/tasks.json ] && [ -f "${HOME}/code/TechnoVen/_dotfiles/vscode/tasks.ai.json" ]; then
  cp "${HOME}/code/TechnoVen/_dotfiles/vscode/tasks.ai.json" .vscode/tasks.json
fi

[ -f .vscode/settings.json ] || cat > .vscode/settings.json <<'EOT'
{
  "files.exclude": {
    "**/.git": true,
    "**/.DS_Store": true,
    "**/node_modules": true,
    "**/tmp": true,
    "**/log": true
  },
  "editor.formatOnSave": true
}
EOT

case "$TYPE" in
  py)
    cat > .gitignore <<'EOT'
.venv/
__pycache__/
*.pyc
.DS_Store
EOT
    cat > README.md <<EOT
# ${NAME}

Python project (pip + venv).

## Setup
python3 -m venv .venv
source .venv/bin/activate
python -m pip install --upgrade pip

## Run
python main.py
EOT
    cat > main.py <<'EOT'
def main():
    print("Hello from Python!")

if __name__ == "__main__":
    main()
EOT
    python3 -m venv .venv
    . .venv/bin/activate
    python -m pip install --upgrade pip
    ;;
  django)
    cat > .gitignore <<'EOT'
.venv/
__pycache__/
*.pyc
.DS_Store
db.sqlite3
EOT
    cat > README.md <<EOT
# ${NAME}

Django project (pip + venv).

## Setup
python3 -m venv .venv
source .venv/bin/activate
python -m pip install --upgrade pip
pip install django

## Run
python manage.py migrate
python manage.py runserver
EOT
    python3 -m venv .venv
    . .venv/bin/activate
    python -m pip install --upgrade pip
    pip install django
    django-admin startproject "${NAME//-/_}" .
    ;;
  node)
    cat > .gitignore <<'EOT'
node_modules/
.DS_Store
EOT
    cat > README.md <<EOT
# ${NAME}

Node.js project.

## Setup
npm install

## Run
npm run dev
EOT
    if command -v npm >/dev/null 2>&1; then
      npm init -y >/dev/null 2>&1 || true
      npm pkg set scripts.dev="node index.js" >/dev/null 2>&1 || true
    else
      cat > package.json <<EOT
{
  "name": "${NAME}",
  "version": "1.0.0",
  "type": "module",
  "scripts": { "dev": "node index.js" }
}
EOT
    fi
    cat > index.js <<'EOT'
console.log("Hello from Node!");
EOT
    ;;
  web)
    cat > .gitignore <<'EOT'
.DS_Store
EOT
    cat > README.md <<EOT
# ${NAME}

Static HTML/CSS/JS project.
Open index.html in your browser.
EOT
    cat > index.html <<'EOT'
<!doctype html>
<html lang="en">
  <head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1" />
    <title>New Project</title>
    <link rel="stylesheet" href="style.css" />
  </head>
  <body>
    <h1>Hello</h1>
    <p>Static scaffold.</p>
    <script src="app.js"></script>
  </body>
</html>
EOT
    cat > style.css <<'EOT'
body { font-family: system-ui, -apple-system, sans-serif; margin: 2rem; }
EOT
    cat > app.js <<'EOT'
console.log("Hello from JS");
EOT
    ;;
  *) usage;;
esac

echo "$PROJECT_DIR"
