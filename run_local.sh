#!/usr/bin/env sh
set -eu
cd "$(dirname "$0")"
echo "Starting Disaster Dashboard at http://127.0.0.1:8000/"
python3 -m http.server 8000
