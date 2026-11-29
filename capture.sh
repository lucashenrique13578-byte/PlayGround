#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CAPTURE_URL="${CAPTURE_URL:?Set CAPTURE_URL to the exact preview URL}"
CAPTURE_DIR="${CAPTURE_DIR:?Set CAPTURE_DIR outside the project for capture evidence}"
RUNTIME_DIR="${RUNTIME_DIR:-/home/runner/work/_temp/omgithub-runtime}"
export CAPTURE_URL CAPTURE_DIR RUNTIME_DIR
export CAPTURE_READY_SELECTOR="#screen"
export CAPTURE_START_SELECTOR="#start"
export CAPTURE_AUTO_START=true
export CAPTURE_STRICT=1

/usr/bin/time -p test -f "$RUNTIME_DIR/scripts/default-capture.mjs"
/usr/bin/time -p mkdir -p "$CAPTURE_DIR"
cd "$PROJECT_DIR"
/usr/bin/time -p node "$RUNTIME_DIR/scripts/default-capture.mjs"
