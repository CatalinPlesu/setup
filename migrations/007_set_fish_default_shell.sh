#!/usr/bin/env bash
set -euo pipefail

fish_bin="$(command -v fish)"
if [ -z "$fish_bin" ]; then
  echo "fish not found" >&2
  exit 1
fi

if ! grep -qx "$fish_bin" /etc/shells; then
  echo "$fish_bin" | sudo tee -a /etc/shells >/dev/null
fi

target_user="${SUDO_USER:-$USER}"
current_shell="$(getent passwd "$target_user" | cut -d: -f7)"
if [ "$current_shell" != "$fish_bin" ]; then
  sudo usermod -s "$fish_bin" "$target_user"
fi
