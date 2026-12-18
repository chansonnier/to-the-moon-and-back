#!/usr/bin/env bash
# Start a local web server for this folder. macOS / Linux.
#
#   bash serve.sh          -> http://localhost:8000
#   bash serve.sh 9000     -> http://localhost:9000
#
# No internet needed and nothing to install: Python 3 ships with macOS and most
# Linux machines. This folder can live ANYWHERE - Desktop, a USB stick, any
# name. The script serves whichever directory IT is in, so it cannot be pointed
# at the wrong place.

set -euo pipefail
PORT="${1:-8000}"
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [ ! -f "$DIR/index.html" ]; then
  echo "ERROR: no index.html next to this script ($DIR)." >&2
  echo "Keep serve.sh inside the built folder." >&2
  exit 1
fi

if command -v python3 >/dev/null 2>&1; then
  PY=python3
elif command -v python >/dev/null 2>&1; then
  PY=python
else
  echo "ERROR: Python 3 not found." >&2
  echo "Alternatives, if you have Node installed:  npx serve \"$DIR\"" >&2
  exit 1
fi

echo
echo "  Serving: $DIR"
echo "  Open:    http://localhost:$PORT"
echo "  Stop:    Ctrl-C"
echo
# --directory is what makes this immune to the working directory. Without it,
# running the server from the PARENT folder serves a directory listing, and
# opening /<folder>/ returns the page title and then 404s every asset, because
# index.html references /assets/... from the SERVER root.
exec "$PY" -m http.server "$PORT" --directory "$DIR"
