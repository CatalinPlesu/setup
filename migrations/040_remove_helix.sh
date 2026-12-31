#!/usr/bin/env bash
set -euo pipefail

# helix is not wanted; tree-sitter-cli (recommended by neovim) was what pulled
# in the nodejs/npm weak-dep chain. Let dnf prune the now-unused packages.
pkgs=()
rpm -q helix >/dev/null 2>&1 && pkgs+=(helix)
rpm -q tree-sitter-cli >/dev/null 2>&1 && pkgs+=(tree-sitter-cli)
if ((${#pkgs[@]})); then
  sudo dnf remove -y "${pkgs[@]}"
fi
sudo dnf autoremove -y
