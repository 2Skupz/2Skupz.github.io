#!/usr/bin/env bash
#
# Publish the CFB Heavyweight TRMNL plugin.
#   1. Copy cfbHeavyweight.json and the champion picture into the GitHub Pages
#      repo, where TRMNL polls the JSON and loads the picture.
#   2. If trmnlp and TRMNL_API_KEY are both available, push the .liquid layouts
#      and settings to TRMNL. Otherwise skip that step with a message.
#
# Usage: ./push_trmnl.sh   (run from cfbHeavyweights.sh, or by hand)

export PATH="$HOME/.local/bin:/opt/homebrew/bin:/usr/local/bin:$PATH"

HERE="$(cd "$(dirname "$0")" && pwd)"
PROJECT="$(dirname "$HERE")"
PICTURE="$PROJECT/web/assets/theChamp.jpeg"
JSON="$HERE/cfbHeavyweight.json"
PAGES="${CFB_PUBLISH_DIR:-/Users/kensmacmini/Documents/GitHub/2Skupz.github.io}"

echo "--- TRMNL publish $(date) ---"

if ! cp "$JSON" "$PAGES/cfbHeavyweight.json"; then
  echo "Copy of cfbHeavyweight.json to the Pages repo FAILED"
  exit 1
fi
if ! cp "$PICTURE" "$PAGES/theChamp.jpeg"; then
  echo "Copy of theChamp.jpeg to the Pages repo FAILED"
  exit 1
fi
echo "Copied cfbHeavyweight.json and theChamp.jpeg to $PAGES"

if [ -z "${TRMNL_API_KEY:-}" ]; then
  echo "TRMNL_API_KEY not set: skipped pushing the layouts to TRMNL"
  exit 0
fi
if ! command -v trmnlp >/dev/null 2>&1; then
  echo "trmnlp not found: skipped pushing the layouts to TRMNL"
  exit 0
fi

cd "$HERE" || exit 1
if trmnlp push --force; then
  echo "Pushed plugin layouts to TRMNL"
else
  echo "trmnlp push FAILED"
  exit 1
fi
