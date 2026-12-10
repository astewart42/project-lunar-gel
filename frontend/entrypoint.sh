#!/bin/sh
# Fails closed: the proxy never starts without a password.
set -eu
: "${LUNAR_AUTH_PASSWORD:?LUNAR_AUTH_PASSWORD must be set}"
export LUNAR_AUTH_USER="${LUNAR_AUTH_USER:-lunar}"
export LUNAR_AUTH_HASH="$(caddy hash-password --plaintext "$LUNAR_AUTH_PASSWORD")"
export PORT="${PORT:-8080}"
export LUNAR_BACKEND_URL="${LUNAR_BACKEND_URL:-http://lunar-backend.railway.internal:8080}"
exec caddy run --config /etc/caddy/Caddyfile --adapter caddyfile
