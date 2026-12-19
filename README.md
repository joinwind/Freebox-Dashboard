# Freebox-Dashboard

<div align="center">

![Freebox Ultra](https://img.shields.io/badge/Freebox-Ultra-red?style=for-the-badge)
![Freebox Delta](https://img.shields.io/badge/Freebox-Delta-red?style=for-the-badge)
![Freebox Pop](https://img.shields.io/badge/Freebox-Pop-red?style=for-the-badge)
![iliadbox](https://img.shields.io/badge/iliadbox-Supported-red?style=for-the-badge)
![Home Assistant](https://img.shields.io/badge/Home%20Assistant-Add--on-41BDF5?style=for-the-badge&logo=homeassistant&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-Node%2024-blue?style=for-the-badge&logo=docker)
![Languages](https://img.shields.io/badge/i18n-FR%20%7C%20IT%20%7C%20EN-brightgreen?style=for-the-badge)
![License](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)

**A modern, multilingual web dashboard for Freebox & iliadbox — ready to run as a Home Assistant Add-on or standalone Docker container.**

[Acknowledgements](#acknowledgements) | [Home Assistant Integration](#home-assistant-add-on) | [Features](#features) | [Compatibility](#compatibility) | [Docker](#docker-deployment) | [Development](#local-development)

</div>

---

![Freebox-Dashboard running inside Home Assistant](img-capture/ha-dashboard.png)

## Acknowledgements

This project started from the great work of **[HGHugo](https://github.com/HGHugo)** on **[FreeboxOS-Ultra-Dashboard](https://github.com/HGHugo/FreeboxOS-Ultra-Dashboard)**.  
A huge thank you to him for creating the original dashboard architecture, UI, and Freebox API integration!

Building on top of that foundation, **Freebox-Dashboard** introduces:
- Full **multilingual support (French, Italian, English)** with a zero-dependency i18n system and automatic browser language detection
- **iliadbox (r1)** model detection and compatibility fixes (Wi-Fi networks list & connection history formatting)
- **Home Assistant Add-on packaging** with **Ingress** and sidebar access, published as a multi-arch (`amd64` / `arm64`) image on GitHub Container Registry
- **Node.js 24** runtime, Docker optimizations, and updated GitHub Actions workflows
- Removal of the broken nested `mcp-server` submodule so Home Assistant can clone the repository cleanly

---

## Overview

**Freebox-Dashboard** is an alternative, real-time web interface for managing your **Freebox** or **iliadbox**. Built with **React 19**, **TypeScript**, **Express 5**, **WebSockets**, and **Zustand**, it connects directly to your router's local API and stores its session token persistently.

### Compatibility

| Model | Support | VMs |
|-------|---------|-----|
| **Freebox Ultra** | Full | Yes |
| **Freebox Delta** | Full | Yes |
| **Freebox Pop** | Full | No |
| **iliadbox (r1)** | Full | No |
| **Freebox Mini 4K** | Testing | No |
| **Freebox Revolution** | Testing | No |

---

## Features

- **Real-time Dashboard** — Live download/upload throughput via WebSocket, CPU/switch temperatures, fan speed, uptime grid, and speedtest widget
- **Multilingual UI (FR / IT / EN)** — Switch languages instantly from the header switcher; dates, numbers, and event logs adapt automatically
- **Wi-Fi Management** — View and toggle 2.4 GHz / 5 GHz / 6 GHz networks (including iliadbox BSS handling), guest Wi-Fi, WPS, planning, MAC filtering, and MLO settings where supported
- **LAN & Devices** — Connected devices list, host details, static DHCP leases, Wake-on-LAN (WoL), and network visualization
- **Downloads & Files** — Monitor and manage downloads, browse Freebox storage directories, upload/manage files
- **Virtual Machines** — Manage VMs on supported models (Freebox Ultra & Delta)
- **Phone & Contacts** — Call log history (missed, received, outgoing) and contact list
- **TV** — Channels and TV interface integration
- **Network & Security** — Port forwarding, VPN client/server settings, parental control, and DNS/DHCP configuration
- **Analytics & History** — Traffic history modal, temperature history, and localized network/call event log
- **System Controls** — Reboot and scheduled automatic reboot manager
- **Home Assistant Ingress** — Native base-path support for both API requests and WebSockets so the app works seamlessly inside the Home Assistant UI

<details>
<summary>View screenshots</summary>

![Screenshot 01](img-capture/02.png)
![Screenshot 02](img-capture/01.png)
![Screenshot 03](img-capture/03.png)
![Screenshot 04](img-capture/04.png)
![Screenshot 05](img-capture/05.png)
![Screenshot 06](img-capture/06.png)
![Screenshot 07](img-capture/07.png)
![Screenshot 08](img-capture/08.png)
![Screenshot 09](img-capture/09.png)
![Screenshot 10](img-capture/10.png)
![Screenshot 11](img-capture/11.png)
![Screenshot 12](img-capture/12.png)
![Screenshot 13](img-capture/13.png)
![Screenshot 14](img-capture/14.png)
![Screenshot 15](img-capture/15.png)
![Network Visualization](img-capture/16.png)
![Network Visualization - Logos](img-capture/17.png)
</details>

---

## Home Assistant Add-on

> **Note:** Because **Freebox-Dashboard** is a full-stack **Node.js + Express + React** application (Docker container), it is installed through the **Home Assistant Add-on Store** (not HACS).

### Pre-built Image

Multi-arch images (`linux/amd64` and `linux/arm64`) are automatically built and published via GitHub Actions on **Node.js 24**:

```text
ghcr.io/joinwind/freeboxos-ultra-dashboard-addon
```

### Installation Steps

1. In Home Assistant, go to **Settings → Add-ons → Add-on Store → ⋮ → Repositories**.
2. Add this repository URL:
   ```text
   https://github.com/joinwind/Freebox-Dashboard
   ```
3. Reload the store, select **Freebox-Dashboard**, and click **Install**.
4. Open the **Configuration** tab and set `freebox_host`:
   - Freebox default: `mafreebox.freebox.fr`
   - iliadbox (Italy) typical local IP: `192.168.1.254`
5. Click **Start**.
6. On the **Info** tab, enable **Show in sidebar** to add **Freebox-Dashboard** to the left Home Assistant menu via **Ingress**.

*(You can also access the web UI directly on port `3000` if needed.)*

### Add-on Configuration

| Option | Default | Description |
|--------|---------|-------------|
| `freebox_host` | `mafreebox.freebox.fr` | Hostname or local IP address of your Freebox or iliadbox |

### Persistent Data & First-Time Pairing

- The add-on stores your authorization token persistently at `/data/freebox_token.json`.
- On first launch, enter your router address (if not already set), click **Register Application**, and **approve the request directly on your Freebox/iliadbox physical screen**.

---

## Docker Deployment

For standalone deployment on a NAS, Raspberry Pi, or Linux server:

```bash
docker compose up -d
```

To build locally from source:

```bash
docker compose -f docker-compose.local.yml up -d --build
```

Key environment variables:
- `PORT` — Web server port (default: `3000`)
- `FREEBOX_HOST` — Router hostname or IP (default: `mafreebox.freebox.fr`)
- `FREEBOX_TOKEN_FILE` — Path to persistent token JSON (default: `/app/data/freebox_token.json`)

---

## Local Development

```bash
# Install dependencies
npm install

# Run frontend (Vite) and backend (Express + tsx) in dev mode
npm run dev

# Type-check and build production bundles
npx tsc --noEmit
npm run build
```

- **Frontend:** `http://localhost:3000` (proxies `/api` and `/ws` to backend)
- **Backend API:** `http://localhost:3001`

---

## License

This project is released under the [MIT License](LICENSE), inheriting the license of the original [FreeboxOS-Ultra-Dashboard](https://github.com/HGHugo/FreeboxOS-Ultra-Dashboard) repository by [HGHugo](https://github.com/HGHugo).
