#!/usr/bin/env bash
set -euo pipefail

sudo flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo

sudo flatpak install -y flathub \
  com.github.unrud.VideoDownloader \
  com.moonlight_stream.Moonlight \
  com.protonvpn.www \
  com.usebruno.Bruno \
  com.visualstudio.code \
  dev.zed.Zed \
  io.missioncenter.MissionCenter \
  io.podman_desktop.PodmanDesktop \
  md.obsidian.Obsidian \
  net.cozic.joplin_desktop \
  org.telegram.desktop
