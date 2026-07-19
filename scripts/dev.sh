#!/bin/sh
# Live local development: run `zola serve` and a diagram watcher together.
#
#   scripts/dev.sh           # or: mise run dev
#
# Editing any source under assets/diagrams/ re-renders its SVG into static/,
# which zola serve watches and live-reloads in the browser. zola serve does not
# run the renderer itself, so watchexec bridges that gap.
set -eu

ROOT="$(git rev-parse --show-toplevel)"
cd "$ROOT"

for bin in zola watchexec; do
  if ! command -v "$bin" >/dev/null 2>&1; then
    echo "error: $bin is required (run \`mise install\`)." >&2
    exit 1
  fi
done

# Render once so the first page view is current.
./scripts/gen-diagrams.sh

# Start the site; stop it when this script exits (Ctrl-C).
zola serve &
ZOLA_PID=$!
trap 'kill "$ZOLA_PID" 2>/dev/null || true' EXIT INT TERM

# Re-render on every change under assets/diagrams/ (foreground). --postpone skips
# the run-on-startup since we already rendered once above.
watchexec --postpone --watch assets/diagrams --debounce 200ms -- ./scripts/gen-diagrams.sh
