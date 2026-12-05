#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

for cmd in git curl unzip; do
  command -v "$cmd" >/dev/null || { echo "Missing $cmd. Run scripts/setup-termux.sh first."; exit 1; }
done

UPSTREAM="https://github.com/nagadomi/nunif.git"
WORK="$ROOT/.cache/nunif"
APP_PATH="waifu2x/unlimited_waifu2x/public_html"
# Official ONNX archive referenced by the upstream release notes.
MODEL_URL="https://github.com/nagadomi/nunif/releases/download/0.0.0/waifu2x_onnx_models_20250502.zip"
MODEL_ZIP="$ROOT/.cache/waifu2x_onnx_models_20250502.zip"

mkdir -p "$ROOT/.cache" "$ROOT/public_html"

echo "[1/3] Fetching only the unlimited:waifu2x web app..."
if [ ! -d "$WORK/.git" ]; then
  git clone --depth 1 --filter=blob:none --sparse "$UPSTREAM" "$WORK"
fi
git -C "$WORK" sparse-checkout set "$APP_PATH"
git -C "$WORK" pull --ff-only
cp -a "$WORK/$APP_PATH/." "$ROOT/public_html/"

echo "[2/3] Downloading pretrained ONNX models (large download)..."
if [ ! -s "$MODEL_ZIP" ]; then
  curl -fL --retry 3 --retry-delay 2 "$MODEL_URL" -o "$MODEL_ZIP"
fi

echo "[3/3] Extracting model archive..."
mkdir -p "$ROOT/public_html/models"
unzip -o "$MODEL_ZIP" -d "$ROOT/public_html/models"

echo
echo "Assets downloaded. Confirm ONNX files exist in public_html/models."
echo "Some upstream pages may still request runtime libraries from a CDN."
echo "A fully offline setup requires those runtime files to be downloaded and configured locally too."
