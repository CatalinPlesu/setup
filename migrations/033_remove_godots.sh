#!/usr/bin/env bash
set -euo pipefail

# Godots ships .NET 8 inside its Flatpak sandbox, too old for Godot 4.8 .NET.
# Godot is now installed manually from the official build with host .NET SDK 11.
if command -v flatpak >/dev/null 2>&1 \
  && flatpak list --app --columns=application 2>/dev/null | grep -qx 'io.github.MakovWait.Godots'; then
  sudo flatpak uninstall -y io.github.MakovWait.Godots
fi

rm -rf "$HOME/.var/app/io.github.MakovWait.Godots"
