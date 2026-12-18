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

# tea (Forgejo/Gitea CLI) - not packaged in Fedora repos
if ! command -v tea >/dev/null 2>&1; then
  arch="$(uname -m)"
  case "$arch" in
    x86_64) tea_arch=amd64 ;;
    aarch64) tea_arch=arm64 ;;
    *) echo "unsupported arch for tea: $arch" >&2; exit 1 ;;
  esac
  tmp="$(mktemp -d)"
  trap 'rm -rf "$tmp"' EXIT
  ver="$(curl -fsSLI -o /dev/null -w '%{url_effective}' https://gitea.com/gitea/tea/releases/latest | grep -oE '[0-9]+\.[0-9]+\.[0-9]+' | tail -n1)"
  [ -n "$ver" ] || { echo "could not determine tea version" >&2; exit 1; }
  curl -fsSL "https://dl.gitea.com/tea/${ver}/tea-${ver}-linux-${tea_arch}" -o "$tmp/tea"
  sudo install -m 0755 "$tmp/tea" /usr/local/bin/tea
fi
