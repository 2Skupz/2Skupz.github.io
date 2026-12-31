#!/usr/bin/env bash
#
# Publish the CFB Heavyweight TRMNL plugin.
#   1. Copy cfbHeavyweight.json and the champion picture to the hosting folder
#      that the plugin polls (CFB_PUBLISH_DIR).
#   2. Push the two .liquid layouts (and settings) to TRMNL with trmnlp.
#
# Needs: CFB_PUBLISH_DIR, TRMNL_API_KEY, and trmnlp (gem install trmnl_preview).
#
# Usage: ./push_trmnl.sh

set -euo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
PROJECT="$(dirname "$HERE")"
PICTURE="$PROJECT/web/assets/theChamp.jpeg"
JSON="$HERE/cfbHeavyweight.json"

: "${CFB_PUBLISH_DIR:?Set CFB_PUBLISH_DIR to the folder the plugin polls for its JSON}"
: "${TRMNL_API_KEY:?Set TRMNL_API_KEY}"

mkdir -p "$CFB_PUBLISH_DIR"
cp "$JSON" "$CFB_PUBLISH_DIR/cfbHeavyweight.json"
cp "$PICTURE" "$CFB_PUBLISH_DIR/theChamp.jpeg"
echo "Copied JSON and picture to $CFB_PUBLISH_DIR"

cd "$HERE"
trmnlp push --force
echo "Pushed plugin layouts to TRMNL"
