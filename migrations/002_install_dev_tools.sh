#!/usr/bin/env bash
set -euo pipefail

sudo dnf install -y \
  @development-tools \
  git \
  curl \
  wget \
  unzip \
  zip \
  p7zip \
  p7zip-plugins \
  unar \
  ripgrep \
  fd-find \
  jq \
  tmux \
  btop \
  eza \
  neovim \
  helix
