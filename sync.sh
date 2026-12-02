#!/bin/sh
# Copies the store pages from "../App Store" (the source, also bundled into the iPhone app) into this site folder,
# without the developer notes in the first <!-- ... --> comment. Run it after editing a page, then commit and push.
cd "$(dirname "$0")"
for f in manual.html privacy.html support.html; do
  awk 'BEGIN{skip=0; done=0} !done && /<!--/ {skip=1} skip { if (/-->/) {skip=0; done=1}; next } {print}' "../App Store/$f" > "$f"
done
echo "Synced: manual.html privacy.html support.html"
