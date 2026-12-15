#!/usr/bin/env bash
# Render the template with a given set of answers and run the generated project's checks.
# Usage: tests/render.sh <name> [--data key=value ...]
#   tests/render.sh full -d 'project_types=["frontend","backend","scripts"]'
# Set SKIP_CHECKS=1 to only render.
set -euo pipefail
NAME="$1"; shift
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
OUT="${RENDER_DIR:-${RUNNER_TEMP:-/tmp}/ai-template-render}/$NAME"
rm -rf "$OUT"

# Render from the working tree (vcs-ref HEAD would ignore uncommitted changes).
uvx copier copy --quiet --defaults --vcs-ref=HEAD --overwrite \
  --data "project_name=Demo $NAME" "$@" "$ROOT" "$OUT" >/dev/null
echo "Rendered $NAME -> $OUT"

cd "$OUT"
git init -q -b main
git add -A
if [ "${SKIP_CHECKS:-0}" != "1" ]; then
  make setup
  make check
  uvx prek run --all-files
  if [ "${RUN_E2E:-0}" = "1" ] && [ -d apps/frontend ]; then make e2e; fi
  uvx zensical build --clean >/dev/null
  echo "Checks passed for $NAME"
fi
