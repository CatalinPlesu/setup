#!/usr/bin/env bash
set -euo pipefail

# RustDesk remote desktop + system service, so it answers unattended after boot.

if ! command -v rustdesk >/dev/null 2>&1; then
  tmp="$(mktemp -d)"
  trap 'rm -rf "$tmp"' EXIT
  url="$(curl -fsSL https://api.github.com/repos/rustdesk/rustdesk/releases/latest \
    | grep -oE '"browser_download_url": *"[^"]*x86_64\.rpm"' \
    | cut -d'"' -f4 | head -n1)"
  [[ -n "$url" ]] || { echo "could not find latest rustdesk x86_64 rpm" >&2; exit 1; }
  curl -fsSL "$url" -o "$tmp/rustdesk.rpm"
  sudo dnf install -y "$tmp/rustdesk.rpm"
fi

sudo systemctl enable --now rustdesk.service
