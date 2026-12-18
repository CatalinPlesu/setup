#!/usr/bin/env bash
set -euo pipefail

REPO_URL="https://github.com/CatalinPlesu/dotfiles.git"
CONFIG="$HOME/.config"

mkdir -p "$CONFIG"

if [ -d "$CONFIG/.git" ]; then
  git -C "$CONFIG" remote set-url origin "$REPO_URL" 2>/dev/null || true
  git -C "$CONFIG" pull --ff-only || true
else
  tmp="$(mktemp -d)"
  trap 'rm -rf "$tmp"' EXIT
  git clone "$REPO_URL" "$tmp"
  cp -a "$tmp"/. "$CONFIG"/
fi
