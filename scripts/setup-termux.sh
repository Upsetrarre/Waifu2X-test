#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

if [ "${PREFIX:-}" != "/data/data/com.termux/files/usr" ]; then
  echo "This script is intended for Termux on Android."
  echo "On Linux, install git, curl, unzip, and python3 manually."
  exit 1
fi

echo "[1/2] Updating package lists..."
pkg update -y
echo "[2/2] Installing required packages..."
pkg install -y git curl unzip python

echo
echo "Dependencies are ready."
echo "Next: bash scripts/download-assets.sh"
