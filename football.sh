#!/bin/zsh
set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$SCRIPT_DIR"

# Create a local virtual environment inside the workspace if missing
if [ ! -d ".venv" ]; then
  python3 -m venv .venv
fi

# Install dependencies into .venv
.venv/bin/python -m pip install --upgrade pip -q
if [ -f "requirements.txt" ]; then
  .venv/bin/pip install -r requirements.txt -q
else
  .venv/bin/pip install requests -q
fi

echo "Running $SCRIPT_DIR/nflGames.py..."
.venv/bin/python nflGames.py
