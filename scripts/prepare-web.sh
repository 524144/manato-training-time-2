
#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
WEB="$ROOT/www"

mkdir -p "$WEB"

FILES=(
  index.html
  alignment.js
  animations.js
  app.js
  dialogue.js
  hit-zones.js
  locales.js
  manato-bgm.js
  manato-loader.js
  manato-sfx.js
  manato-transition.js
  manato-voice.js
  model.js
  music-credits.html
  style.css
  assets
)

for item in "${FILES[@]}"; do
  if [ -e "$ROOT/$item" ]; then
    cp -R "$ROOT/$item" "$WEB/"
  else
    echo "WARNING: Missing file: $item"
  fi
done

if [ ! -f "$WEB/index.html" ]; then
  echo "ERROR: index.html not found."
  exit 1
fi

echo "All game files copied to www/."
