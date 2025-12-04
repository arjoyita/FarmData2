#!/bin/bash

# Get the path to the main repo directory.
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
CERTS_DIR="$REPO_ROOT_DIR/docker/nginx/certs"

# Create certs directory if it doesn't exist
mkdir -p "$CERTS_DIR"

echo "Generating self-signed SSL certificate for FarmData2 development..."

# Generate self-signed certificate valid for 365 days
openssl req -x509 -nodes -days 365 -newkey rsa:2048 \
  -keyout "$CERTS_DIR/farmos.key" \
  -out "$CERTS_DIR/farmos.crt" \
  -subj "/C=US/ST=Development/L=Development/O=FarmData2/OU=Development/CN=localhost" \
  -addext "subjectAltName=DNS:localhost,DNS:farmos,DNS:farmdata2,IP:127.0.0.1"

# Set permissions
chmod 644 "$CERTS_DIR/farmos.crt"
chmod 600 "$CERTS_DIR/farmos.key"

echo "Certificate generated at: $CERTS_DIR/farmos.crt"

