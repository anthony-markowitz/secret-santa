#!/usr/bin/env bash
# Regenerate og.png (1200x630 iMessage link preview) from tools/og.html.
# Uses headless Google Chrome on macOS. Run from anywhere.
set -euo pipefail
cd "$(dirname "$0")/.."
CHROME="${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"
"$CHROME" --headless=new --disable-gpu --hide-scrollbars \
  --window-size=1200,630 --screenshot="$PWD/og.png" "file://$PWD/tools/og.html"
echo "Wrote og.png"
