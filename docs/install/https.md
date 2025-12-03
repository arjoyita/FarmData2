# HTTPS Configuration for FarmData2

FarmData2 uses HTTPS in the development environment via an NGINX reverse proxy with self-signed certificates.

## How It Works

- **NGINX Proxy**: Acts as a reverse proxy in front of the farmOS Apache server
- **SSL Termination**: NGINX handles HTTPS and forwards HTTP to farmOS internally
- **Self-Signed Certificates**: Generated automatically on first startup
- **Ports**:
  - Port 443: HTTPS access (recommended)
  - Port 80: HTTP (redirects to HTTPS)

## Automatic Setup

The HTTPS configuration is set up automatically when you run `fd2-up.bash`:

1. Self-signed certificates are generated if they don't exist
2. NGINX proxy container starts with SSL enabled
3. FarmOS is accessible via `https://localhost`

## Manual Certificate Generation

To regenerate certificates:

```bash
./bin/generate-certs.bash
./bin/fd2-down.bash
./bin/fd2-up.bash
```

## Trusting the Certificate

### macOS

1. Open **Keychain Access**
2. Go to **File > Import Items...**
3. Navigate to `docker/nginx/certs/farmos.crt` and import it
4. Find the certificate in the list (search for "localhost")
5. Double-click the certificate
6. Expand the **Trust** section
7. Set **When using this certificate** to **Always Trust**
8. Close the window and enter your password when prompted

### Linux

```bash
sudo cp docker/nginx/certs/farmos.crt /usr/local/share/ca-certificates/farmos.crt
sudo update-ca-certificates
```

Restart your browser after trusting the certificate.

### Windows

1. Double-click `docker\nginx\certs\farmos.crt`
2. Click **Install Certificate...**
3. Choose **Local Machine** and click **Next**
4. Select **Place all certificates in the following store**
5. Click **Browse** and select **Trusted Root Certification Authorities**
6. Click **Next** then **Finish**

## Accessing FarmData2

After setup, access FarmData2 via:
- **HTTPS (recommended)**: `https://localhost`
- **HTTP**: `http://localhost` (redirects to HTTPS)

## Browser Warnings

You may see a browser warning about the self-signed certificate:
- **Chrome**: Click "Advanced" → "Proceed to localhost (unsafe)"
- **Firefox**: Click "Advanced" → "Accept the Risk and Continue"
- **Safari**: Click "Show Details" → "visit this website"

To avoid these warnings, trust the certificate using the instructions above.

## Production Deployment

For production deployments (e.g., Digital Ocean), use proper SSL certificates from a trusted Certificate Authority like [Let's Encrypt](https://letsencrypt.org/).

## Troubleshooting

### Certificate Errors

If you see certificate errors after updating:

```bash
rm -rf docker/nginx/certs
./bin/generate-certs.bash
./bin/fd2-down.bash
./bin/fd2-up.bash
```

### NGINX Not Starting

Check NGINX logs:

```bash
docker logs fd2_proxy
```

Verify certificate files exist:

```bash
ls -la docker/nginx/certs/
```
