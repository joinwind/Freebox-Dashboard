# FreeboxOS Ultra Dashboard (Home Assistant Add-on)

Multilingual (**FR / IT / EN**) dashboard for **Freebox** and **iliadbox** with real-time monitoring, Wi-Fi management, LAN devices, downloads, VMs, and more.

## Installation

1. In Home Assistant, go to **Settings → Add-ons → Add-on Store → ⋮ → Repositories**.
2. Add this repository URL:
   ```
   https://github.com/joinwind/FreeboxOS-Ultra-Dashboard
   ```
   *(Make sure Home Assistant fetches the `ha-addon` branch — or install via the repository's default branch if merged.)*
3. Install **FreeboxOS Ultra Dashboard** and start the add-on.
4. On the add-on **Info** page, enable **Show in sidebar** (*Mostra nella barra laterale*) so **Freebox** appears in the left menu of Home Assistant (via Ingress). You can also access it directly on port `3000`.

## Configuration

- **`freebox_host`**: Hostname or local IP address of your Freebox / iliadbox (default: `mafreebox.freebox.fr`, for iliadbox in Italy typically `192.168.1.254`).

Your app token is stored persistently inside `/data/freebox_token.json`.
