#!/usr/bin/env bash
# Regenerate docs/screenshot.png from docs/screenshot-demo.md using mdview's
# own converter and headless Chrome. Re-run after changing mdview's styling.
set -euo pipefail

cd "$(dirname "$0")/.."
CHROME="${CHROME:-google-chrome}"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

python3 - "$tmp/demo.html" <<'EOF'
import sys
import mdview
html = mdview.convert_markdown_to_html("docs/screenshot-demo.md")
if html is None:
    sys.exit("failed to render docs/screenshot-demo.md")
open(sys.argv[1], "w", encoding="utf-8").write(html)
EOF

"$CHROME" --headless=new --disable-gpu --hide-scrollbars \
    --window-size="${SIZE:-1000,960}" \
    --screenshot="$PWD/docs/screenshot.png" "file://$tmp/demo.html" 2>/dev/null

echo "Wrote docs/screenshot.png"
