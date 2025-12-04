FarmData2 uses HTTPS in the development environment via an NGINX reverse proxy with self-signed certificates.

## How It Works

- NGINX Proxy acts as a reverse proxy in front of farmOS
- SSL termination happens at NGINX, then forwards to farmOS via HTTP
- Self-signed certificates are auto-generated on first startup
- Ports: 443 (HTTPS), 80 (HTTP redirects to HTTPS)

## Setup

The HTTPS configuration is automatic when you run fd2-up.bash:
1. SSL certificates are generated if they don't exist
2. NGINX proxy container starts with SSL enabled
3. Access farmOS via https://localhost

## Trusting the Certificate (macOS)

1. Open Keychain Access
2. File > Import Items > select docker/nginx/certs/farmos.crt
3. Double-click the certificate
4. Expand Trust section
5. Set to Always Trust
6. Restart browser

## Troubleshooting

Check NGINX logs: docker logs fd2_proxy
Regenerate certificates: ./bin/generate-certs.bash≈
