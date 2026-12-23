#!/usr/bin/env bash
set -euo pipefail

# RPM Fusion (free + nonfree) — no `dnf copr enable` shortcut exists, it is an
# independent third-party repo, so register its release packages from the mirror
FEDORA="$(rpm -E %fedora)"

rpm -q rpmfusion-free-release >/dev/null 2>&1 || sudo dnf install -y \
  "https://mirrors.rpmfusion.org/free/fedora/rpmfusion-free-release-${FEDORA}.noarch.rpm"

rpm -q rpmfusion-nonfree-release >/dev/null 2>&1 || sudo dnf install -y \
  "https://mirrors.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-${FEDORA}.noarch.rpm"

# swap the restricted ffmpeg-free for full ffmpeg (H.264 encode/decode)
if rpm -q ffmpeg-free >/dev/null 2>&1 && ! rpm -q ffmpeg >/dev/null 2>&1; then
  sudo dnf swap -y ffmpeg-free ffmpeg --allowerasing
else
  sudo dnf install -y ffmpeg
fi

# GStreamer plugins so players using gstreamer can decode H.264
sudo dnf install -y \
  gstreamer1-libav \
  gstreamer1-plugins-bad-freeworld \
  gstreamer1-plugins-ugly
