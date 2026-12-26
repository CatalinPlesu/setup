#!/usr/bin/env bash
set -euo pipefail

# Tailscale mesh VPN, accepting routes advertised by subnet routers.

if ! command -v tailscale >/dev/null 2>&1; then
  sudo dnf install -y tailscale
fi

sudo systemctl enable --now tailscaled.service

# No-op when already running with these prefs; when logged out it prints a
# login URL and waits for authentication to complete.
sudo tailscale up --accept-routes
