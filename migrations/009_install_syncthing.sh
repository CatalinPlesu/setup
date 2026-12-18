#!/usr/bin/env bash
set -euo pipefail

sudo dnf install -y syncthing
systemctl --user enable --now syncthing.service
