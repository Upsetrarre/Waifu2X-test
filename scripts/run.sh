#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
WEB="$ROOT/public_html"
PORT="${PORT:-8812}"

if [ ! -f "$WEB/index.html" ]; then
  echo "Web app not found. Run: bash scripts/download-assets.sh"
  exit 1
fi

echo "Serving Waifu2X at http://127.0.0.1:$PORT/"
echo "Keep Termux open while using the app. Press Ctrl+C to stop."
cd "$WEB"
exec python -m http.server "$PORT" --bind 127.0.0.1
