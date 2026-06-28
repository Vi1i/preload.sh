#!/bin/sh
# Regenerate the site's favicons and the Open Graph social card from the master
# image into static/. Requires ImageMagick (`magick`).
#
#   scripts/gen-favicons.sh
#
# The master (assets/lotus.png) is not square, so it is first padded to a
# square canvas using its own (black) background — no petals get cropped.
set -e

ROOT="$(git rev-parse --show-toplevel)"
cd "$ROOT"

SRC="assets/lotus.png"
OUT="static"

if ! command -v magick >/dev/null 2>&1; then
  echo "error: ImageMagick (magick) is required." >&2
  exit 1
fi

SQUARE="$(mktemp -t lotus-square).png"
TRANS="$(mktemp -t lotus-trans).png"
trap 'rm -f "$SQUARE" "$TRANS"' EXIT

DIM=$(magick "$SRC" -format "%[fx:max(w,h)]" info:)
magick "$SRC" -strip -background black -gravity center -extent "${DIM}x${DIM}" "$SQUARE"
# Transparent version: flood-fill the solid black background to alpha so the
# tab/PWA icons float instead of sitting in a black box.
magick "$SQUARE" -alpha set -fuzz 12% -fill none -draw "color 0,0 floodfill" "$TRANS"

# Browser tab + PWA icons: transparent background.
magick "$TRANS" -strip -resize 16x16   "$OUT/favicon-16x16.png"
magick "$TRANS" -strip -resize 32x32   "$OUT/favicon-32x32.png"
magick "$TRANS" -strip -resize 192x192 "$OUT/android-chrome-192x192.png"
magick "$TRANS" -strip -resize 512x512 "$OUT/android-chrome-512x512.png"
magick "$TRANS" -strip -define icon:auto-resize=48,32,16 "$OUT/favicon.ico"

# Apple touch icon: iOS renders transparency as black, so composite over the
# site's dark background instead.
magick "$TRANS" -strip -background "#15171c" -flatten -resize 180x180 "$OUT/apple-touch-icon.png"

# Open Graph social card (1200x630): lotus centred on a black canvas.
magick "$SQUARE" -strip -resize 560x560 -background black -gravity center \
  -extent 1200x630 "$OUT/og-image.png"

echo "Favicons + og-image regenerated in $OUT/ from $SRC"
