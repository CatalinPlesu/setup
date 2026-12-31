#!/usr/bin/env bash
set -euo pipefail

sudo flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
if ! flatpak list --app --columns=application 2>/dev/null | grep -qx 'com.github.PintaProject.Pinta'; then
  sudo flatpak install -y flathub com.github.PintaProject.Pinta
fi
