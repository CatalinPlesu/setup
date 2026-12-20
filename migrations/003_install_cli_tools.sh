#!/usr/bin/env bash
set -euo pipefail

# COPRs for packages not in official Fedora repos
sudo dnf install -y dnf-plugins-core || true
sudo dnf copr enable -y atim/starship
sudo dnf copr enable -y jdxcode/mise

sudo dnf install -y \
  fish \
  fzf \
  bat \
  gh \
  starship \
  atuin \
  zoxide \
  mise \
  htop \
  btop \
  ugrep \
  tldr \
  yt-dlp \
  ffmpeg

