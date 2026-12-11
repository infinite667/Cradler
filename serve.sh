#!/usr/bin/env bash
# serve.sh — serve ./www on 0.0.0.0:8000.
set -euo pipefail
[[ -d ./www ]] || { echo "./www missing" >&2; exit 1; }
cd ./www
exec python3 -m http.server 8000