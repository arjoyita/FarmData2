#!/usr/bin/env bash
set -euo pipefail

# Resolve repo root (macOS + Linux)
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

CERT_DIR="$REPO_ROOT/docker/nginx/certs"
CRT="$CERT_DIR/farmos.crt"
KEY="$CERT_DIR/farmos.key"

echo "[fd2-up] repo: $REPO_ROOT"

# Generate self-signed certs if missing
if [[ ! -f "$CRT" || ! -f "$KEY" ]]; then
  echo "[fd2-up] generating self-signed certs..."
  mkdir -p "$CERT_DIR"
  openssl req -x509 -nodes -days 365 -newkey rsa:2048 \
    -keyout "$KEY" -out "$CRT" \
    -subj "/C=US/ST=Development/L=Development/O=FarmData2/OU=Dev/CN=localhost" \
    -addext "subjectAltName=DNS:localhost,DNS:farmos,DNS:farmdata2,IP:127.0.0.1"
  chmod 644 "$CRT"
  chmod 600 "$KEY"
fi

# Start the stack from docker/compose.yml
docker compose -f docker/compose.yml up -d --build
echo "[fd2-up] Done. Try: https://localhost:8443"

