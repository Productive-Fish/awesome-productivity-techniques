#!/bin/sh
# Re-renders the banner and social preview from media/src/banner.html.
# Needs Google Chrome. Run from anywhere: sh media/render.sh
set -e
cd "$(dirname "$0")"
CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
PROFILE="$(mktemp -d)"
SRC="file://$PWD/src/banner.html"

shot() {
  "$CHROME" --headless=new --disable-gpu --hide-scrollbars --no-first-run \
    --user-data-dir="$PROFILE" --default-background-color=00000000 \
    --force-device-scale-factor="$4" --window-size="$3" \
    --screenshot="$PWD/$2" "$SRC?$1" >/dev/null 2>&1
}

shot "theme=light&mode=banner" banner-light.png 740,500 2
shot "theme=dark&mode=banner" banner-dark.png 740,500 2
shot "theme=light&mode=social" social-preview.png 1280,640 1
rm -rf "$PROFILE"
echo "Rendered banner-light.png, banner-dark.png and social-preview.png"
