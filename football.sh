#!/bin/zsh
set -e

# Move to the directory where football.sh and nflGames.py are located (Jenkins workspace)
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$SCRIPT_DIR"

echo "Running $SCRIPT_DIR/nflGames.py..."
python3 nflGames.py
