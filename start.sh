#!/usr/bin/env bash
# Serve the Agent Builder trace viewer on localhost.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PORT="${PORT:-9710}"
HOST="${HOST:-127.0.0.1}"

if ! command -v python3 >/dev/null 2>&1; then
  echo "python3 is required to serve the page. Install Python 3, then run ./start.sh again." >&2
  exit 1
fi

cd "${ROOT}/agent-builder-trace"
echo "Agent Builder trace: http://${HOST}:${PORT}/"
echo "Drop an exported conversation JSON on the page. Ctrl-C stops the server."
exec python3 -m http.server "${PORT}" --bind "${HOST}"
