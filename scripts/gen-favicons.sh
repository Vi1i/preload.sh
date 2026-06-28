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
trap 'rm -f "$SQUARE"' EXIT

DIM=$(magick "$SRC" -format "%[fx:max(w,h)]" info:)
magick "$SRC" -strip -background black -gravity center -extent "${DIM}x${DIM}" "$SQUARE"

magick "$SQUARE" -strip -resize 16x16   "$OUT/favicon-16x16.png"
magick "$SQUARE" -strip -resize 32x32   "$OUT/favicon-32x32.png"
magick "$SQUARE" -strip -resize 180x180 "$OUT/apple-touch-icon.png"
magick "$SQUARE" -strip -resize 192x192 "$OUT/android-chrome-192x192.png"
magick "$SQUARE" -strip -resize 512x512 "$OUT/android-chrome-512x512.png"
magick "$SQUARE" -strip -define icon:auto-resize=48,32,16 "$OUT/favicon.ico"

# Open Graph social card (1200x630): lotus centred on a black canvas.
magick "$SQUARE" -strip -resize 560x560 -background black -gravity center \
  -extent 1200x630 "$OUT/og-image.png"

echo "Favicons + og-image regenerated in $OUT/ from $SRC"
