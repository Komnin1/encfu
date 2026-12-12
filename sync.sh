#!/bin/sh
# Copies the store pages from "../App Store" (the source) into this site folder, without the developer notes in the first
# <!-- ... --> comment. Run it after editing a page, then commit and push.
# Since 2026-12-12 the privacy and support pages online cover iPhone AND Mac: they come from the *-with-mac.html files,
# made by app/make_mac_store_pages.py from privacy.html and support.html (the iPhone app still bundles those two).
cd "$(dirname "$0")" || exit 1
python3 ../../../app/make_mac_store_pages.py || exit 1
python3 ../../../app/make_mac_manual.py > /dev/null || exit 1
page() { awk 'BEGIN{skip=0; done=0} !done && /<!--/ {skip=1} skip { if (/-->/) {skip=0; done=1}; next } {print}' "../App Store/$1" > "$2"; }
page manual.html manual.html
page manual-mac.html manual-mac.html
page privacy-with-mac.html privacy.html
page support-with-mac.html support.html
mkdir -p mac-manual && cp "../App Store/mac-manual/"*.jpg mac-manual/
echo "Synced: manual.html manual-mac.html privacy.html support.html mac-manual/"
