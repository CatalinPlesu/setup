#!/usr/bin/env bash
set -euo pipefail

sudo dnf install -y nix

sudo systemctl enable --now nix-daemon.service

for pkg in gitu forgejo-cli; do
  nix profile list 2>/dev/null | grep -qw "$pkg" || nix profile add "nixpkgs#$pkg"
done

if ! grep -q 'nix-profile' ~/.config/fish/config.fish 2>/dev/null; then
  echo 'fish_add_path ~/.nix-profile/bin' >> ~/.config/fish/config.fish
fi
