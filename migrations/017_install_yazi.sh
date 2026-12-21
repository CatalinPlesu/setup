#!/usr/bin/env bash
set -euo pipefail

command -v yazi >/dev/null 2>&1 || {
  sudo dnf copr enable -y lihaohong/yazi
  sudo dnf install -y yazi
}
