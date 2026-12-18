#!/usr/bin/env bash
set -euo pipefail

# Remove Firefox
sudo dnf remove -y firefox || true

# Waterfox (keep Fedora_44 for fc45 compatibility; add --overwrite for reruns)
sudo dnf config-manager addrepo --from-repofile="https://download.opensuse.org/repositories/isv:/BrowserWorks/Fedora_44/isv:BrowserWorks.repo" --overwrite
sudo dnf install -y waterfox

# Helium (force fedora-44 chroot if needed on fc45)
if ! sudo dnf copr enable -y imput/helium; then
  sudo dnf copr enable -y imput/helium fedora-44-x86_64
fi
sudo dnf install -y helium-bin
