#!/usr/bin/env bash
set -euo pipefail

PORT="${1:-4173}"
echo "Starting Workflow Lab preview at http://localhost:${PORT}"
exec python3 -m http.server "$PORT"
