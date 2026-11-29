#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="${PROJECT_DIR:-$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)}"
cd "$PROJECT_DIR"
PORT="${PORT:-3000}"
OPENCODE_WEB_DIR="${OPENCODE_WEB_DIR:-${RUNNER_TEMP:-/home/runner/work/_temp}/omgithub-web}"
RUNTIME_DIR="${RUNTIME_DIR:-/home/runner/work/_temp/omgithub-runtime}"
export PORT OPENCODE_WEB_DIR RUNTIME_DIR

if [[ ! -f "$PROJECT_DIR/index.html" ]]; then
  echo "Static entry point not found: $PROJECT_DIR/index.html" >&2
  exit 1
fi
if [[ ! -f "$RUNTIME_DIR/scripts/default-start.mjs" ]]; then
  echo "Runtime launcher not found under RUNTIME_DIR=$RUNTIME_DIR" >&2
  exit 1
fi

/usr/bin/time -p mkdir -p "$OPENCODE_WEB_DIR"
# This project is standalone static HTML: it has no package manifest, dependencies,
# or build step. The runtime launcher handles install/build for supported package apps.
/usr/bin/time -p node "$RUNTIME_DIR/scripts/default-start.mjs"
