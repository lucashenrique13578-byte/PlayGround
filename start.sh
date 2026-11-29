#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PORT="${PORT:-3000}"
OUTPUT_DIR="$PROJECT_DIR/dist"
WEB_METADATA_DIR="${OPENCODE_WEB_DIR:-/home/runner/work/_temp/omgithub-web}"
DEPLOYMENT_FILE="/home/runner/work/_temp/omgithub-web/deployment-output.json"

/usr/bin/time -p test -f "$PROJECT_DIR/index.html"
/usr/bin/time -p mkdir -p "$OUTPUT_DIR"
# This standalone game has no package manifest or external dependencies; its build is a static copy.
/usr/bin/time -p cp "$PROJECT_DIR/index.html" "$OUTPUT_DIR/index.html"
/usr/bin/time -p mkdir -p "$WEB_METADATA_DIR" "$(dirname "$DEPLOYMENT_FILE")"
/usr/bin/time -p python3 -c 'import json,sys; open(sys.argv[3], "w").write(json.dumps({"project":sys.argv[1], "directory":sys.argv[2]}))' "$PROJECT_DIR" "$OUTPUT_DIR" "$DEPLOYMENT_FILE"

cd "$OUTPUT_DIR"
/usr/bin/time -p python3 -m http.server "$PORT" --bind 0.0.0.0
