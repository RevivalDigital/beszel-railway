# Beszel Hub on Railway

[![Deploy on Railway](https://railway.com/button.svg)](https://railway.com/deploy/beszel-hub-1?referralCode=247&utm_medium=integration&utm_source=template&utm_campaign=generic)

Lightweight, open-source server monitoring hub powered by PocketBase. Monitor CPU, RAM, Disk I/O, Network bandwidth, and Docker container stats across all your servers with built-in alerts.

## Features
- **One-Click Deployment:** Pre-configured with `henrygd/beszel` and persistent storage.
- **Persistent Volume:** Data is automatically mounted to `/beszel_data` so your metrics and settings survive redeploys.
- **Healthcheck Ready:** Uses `/api/health` for reliable uptime and zero-downtime restarts.
- **Lightweight:** Runs smoothly with minimal RAM footprint (<100 MB idle).

## Post-Deployment Setup

1. Open the generated Railway domain URL.
2. Create your admin account on the first screen.
3. Click **Add System** inside the dashboard and copy the generated **Public Key**.

## Connecting a Remote Server (Beszel Agent)

To monitor any VPS or home server, deploy the **Beszel Agent** on that machine using Docker Compose:

```yaml
services:
  beszel-agent:
    image: henrygd/beszel-agent:latest
    container_name: beszel-agent
    restart: unless-stopped
    network_mode: host
    volumes:
      - /var/run/docker.sock:/var/run/docker.sock:ro
    environment:
      PORT: 45876
      KEY: "PASTE_YOUR_PUBLIC_KEY_FROM_HUB"
      # Optional: if connecting via WebSocket instead of SSH
      # HUB_URL: "[https://your-beszel-hub.up.railway.app](https://your-beszel-hub.up.railway.app)"
