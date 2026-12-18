#!/usr/bin/env bash
set -euo pipefail

sudo dnf copr enable -y alternateved/keyd
sudo dnf install -y keyd

# Link entire keyd config folder so it can be edited from user space.
if [ -e /etc/keyd ] && [ ! -L /etc/keyd ]; then
  sudo rm -rf /etc/keyd.backup
  sudo mv /etc/keyd /etc/keyd.backup
fi
sudo ln -sfn "$HOME/.config/keyd" /etc/keyd

sudo systemctl enable --now keyd
sudo systemctl restart keyd
