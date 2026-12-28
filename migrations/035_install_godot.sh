#!/usr/bin/env bash
set -euo pipefail

# Godot 4.8 stable (.NET/mono) from the official release, using host .NET SDK 10
GODOT_VERSION="4.8-stable"
GODOT_DIR="$HOME/.local/opt/Godot_v${GODOT_VERSION}_mono_linux_x86_64"
GODOT_BIN="$GODOT_DIR/Godot_v${GODOT_VERSION}_mono_linux.x86_64"
GODOT_URL="https://downloads.godotengine.org/?version=4.8&flavor=stable&slug=mono_linux_x86_64.zip&platform=linux.64"

if [[ ! -x "$GODOT_BIN" ]]; then
  tmp="$(mktemp -d)"
  trap 'rm -rf "$tmp"' EXIT
  curl -fsSL "$GODOT_URL" -o "$tmp/godot.zip"
  unzip -q "$tmp/godot.zip" -d "$tmp"
  mkdir -p "$HOME/.local/opt"
  rm -rf "$GODOT_DIR"
  mv "$tmp/Godot_v${GODOT_VERSION}_mono_linux_x86_64" "$GODOT_DIR"
fi

mkdir -p "$HOME/.local/bin"
ln -sfn "$GODOT_BIN" "$HOME/.local/bin/godot"
