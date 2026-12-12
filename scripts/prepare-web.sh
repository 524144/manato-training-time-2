
#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
WEB="$ROOT/www"

mkdir -p "$WEB"

# Copy the original game files into the local web app.
for item in index.html app.js animations.js model.js style.css assets; do
  if [ -e "$ROOT/$item" ]; then
    cp -R "$ROOT/$item" "$WEB/"
  fi
done

# Verify the entry point exists.
if [ ! -f "$WEB/index.html" ]; then
  echo "ERROR: index.html was not found in the repository root."
  exit 1
fi

echo "Game files copied to www/ successfully."
