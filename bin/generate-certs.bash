#!/bin/bash

# Get the path to the main repo directory.
SCRIPT_PATH=$(readlink -f "$0")
SCRIPT_DIR=$(dirname "$SCRIPT_PATH")
REPO_ROOT_DIR=$(builtin cd "$SCRIPT_DIR/.." && pwd)

CERTS_DIR="$REPO_ROOT_DIR/docker/nginx/certs"

# Create certs directory if it doesn't exist
mkdir -p "$CERTS_DIR"

echo "Generating self-signed SSL certificate for farmOS development..."

# Generate self-signed certificate valid for 365 days
openssl req -x509 -nodes -days 365 -newkey rsa:2048 \
  -keyout "$CERTS_DIR/farmos.key" \
  -out "$CERTS_DIR/farmos.crt" \
  -subj "/C=US/ST=Development/L=Development/O=FarmData2/OU=Development/CN=localhost" \
  -addext "subjectAltName=DNS:localhost,DNS:farmos,DNS:farmdata2,IP:127.0.0.1"

# Set appropriate permissions
chmod 644 "$CERTS_DIR/farmos.crt"
chmod 600 "$CERTS_DIR/farmos.key"

echo "Certificate generated successfully:"
echo "  Certificate: $CERTS_DIR/farmos.crt"
echo "  Private Key: $CERTS_DIR/farmos.key"
echo ""
echo "To trust this certificate on macOS:"
echo "  1. Open Keychain Access"
echo "  2. File > Import Items..."
echo "  3. Select $CERTS_DIR/farmos.crt"
echo "  4. Double-click the certificate"
echo "  5. Expand 'Trust'"
echo "  6. Set 'When using this certificate' to 'Always Trust'"
echo "  7. Close and enter your password"
