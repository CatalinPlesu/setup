#!/usr/bin/env bash
set -euo pipefail

# Handy needs wtype on the host to type into focused windows on Wayland
command -v wtype >/dev/null 2>&1 || sudo dnf install -y wtype

nix profile list 2>/dev/null | grep -qw handy || nix profile add nixpkgs#handy
