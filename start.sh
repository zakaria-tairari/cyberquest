#!/bin/bash
set -e

echo ""
echo " =========================================="
echo "  ⚔  CYBERQUEST AI — RPG CYBER TRAINING"
echo " =========================================="
echo ""

if ! command -v node >/dev/null 2>&1; then
  echo "[ERROR] Node.js not found. Install Node.js v22.5 or later."
  exit 1
fi

if ! node -e "const [major,minor]=process.versions.node.split('.').map(Number); if (major < 22 || (major === 22 && minor < 5)) process.exit(1)"; then
  echo "[ERROR] Node.js v22.5 or later is required. Current version: $(node -v)"
  exit 1
fi

if [ ! -d node_modules ]; then
  echo "[SETUP] Installing dependencies..."
  npm install
fi

mkdir -p data
PORT=${PORT:-3000}
echo "[OK] Starting CyberQuest AI on http://localhost:$PORT"
echo "[OK] Press Ctrl+C to stop."

if command -v xdg-open >/dev/null 2>&1; then
  (sleep 1.5 && xdg-open "http://localhost:$PORT") >/dev/null 2>&1 &
elif command -v open >/dev/null 2>&1; then
  (sleep 1.5 && open "http://localhost:$PORT") >/dev/null 2>&1 &
fi

node server.js
