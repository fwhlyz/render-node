#!/bin/sh
# Render injects PORT at runtime; UUID and WS_PATH come from the
# service's environment variables (set in the Render dashboard).
set -e

if [ -z "$UUID" ] || [ -z "$WS_PATH" ]; then
  echo "ERROR: UUID and WS_PATH environment variables must be set." >&2
  exit 1
fi

PORT="${PORT:-10000}"

sed -e "s/__PORT__/${PORT}/" \
    -e "s/__UUID__/${UUID}/" \
    -e "s/__WS_PATH__/${WS_PATH}/" \
    /usr/local/xray/config.template.json > /usr/local/xray/config.json

exec /usr/local/xray/xray run -c /usr/local/xray/config.json
