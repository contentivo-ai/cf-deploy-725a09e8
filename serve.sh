#!/usr/bin/env bash
# Serve this project locally and open it in your browser.
set -e
PORT=${1:-8080}
URL="http://localhost:$PORT/None"

open_browser() {
    if command -v xdg-open &>/dev/null; then xdg-open "$URL"
    elif command -v open &>/dev/null; then open "$URL"
    fi
}

if command -v npx &>/dev/null; then
    echo "Serving at $URL"
    open_browser &
    npx --yes serve . --listen "$PORT"
elif command -v python3 &>/dev/null; then
    echo "Serving at $URL"
    (sleep 1 && open_browser) &
    python3 -m http.server "$PORT"
elif command -v python &>/dev/null; then
    echo "Serving at $URL"
    (sleep 1 && open_browser) &
    python -m http.server "$PORT"
else
    echo "Error: Install Node.js or Python 3 to serve this project."
    exit 1
fi
