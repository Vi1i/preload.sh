#!/bin/sh
# Render diagram/chart sources from assets/diagrams/ into committed SVGs in
# static/diagrams/, which Zola then serves and the {{ figure() }} shortcode
# inlines. Build-time + static: no client-side JS.
#
#   scripts/gen-diagrams.sh          # render every source -> static/diagrams/
#   scripts/gen-diagrams.sh check    # render, then fail if the tree changed
#
# Sources:
#   *.d2  node/edge diagrams, rendered with d2
#   *.py  matplotlib charts; each script savefig()s its own static/diagrams/*.svg
set -eu

ROOT="$(git rev-parse --show-toplevel)"
cd "$ROOT"

SRC="assets/diagrams"
OUT="static/diagrams"

mode="${1:-render}"
case "$mode" in
  render|check) ;;
  *) echo "usage: $0 [render|check]" >&2; exit 2 ;;
esac

if ! command -v d2 >/dev/null 2>&1; then
  echo "error: d2 is required (run \`mise install\`)." >&2
  exit 1
fi

mkdir -p "$OUT"

# Node/edge diagrams: assets/diagrams/<name>.d2 -> static/diagrams/<name>.svg
for f in "$SRC"/*.d2; do
  [ -e "$f" ] || continue
  name=$(basename "$f" .d2)
  d2 --pad 16 "$f" "$OUT/$name.svg"
  echo "rendered $f -> $OUT/$name.svg"
done

# Charts: each matplotlib script writes its own SVG into static/diagrams/.
for f in "$SRC"/*.py; do
  [ -e "$f" ] || continue
  python3 "$f"
  echo "ran $f"
done

if [ "$mode" = "check" ]; then
  if ! git diff --quiet -- "$OUT"; then
    echo "error: $OUT/ is out of date — run \`mise run gen\` and commit the result:" >&2
    git --no-pager diff --stat -- "$OUT" >&2
    exit 1
  fi
  echo "diagram check OK (committed SVGs match their sources)."
else
  echo "Diagrams regenerated in $OUT/ from $SRC/"
fi
