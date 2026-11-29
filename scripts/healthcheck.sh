#!/usr/bin/env bash
set -euo pipefail

ADDR="${OAUTH2_PROXY_HTTP_ADDRESS:-0.0.0.0:4180}"
PORT="${ADDR##*:}"
PING_PATH="${OAUTH2_PROXY_PING_PATH:-/ping}"
[ "$(curl -fsS --max-time 5 "http://127.0.0.1:${PORT}${PING_PATH}")" = "OK" ]
