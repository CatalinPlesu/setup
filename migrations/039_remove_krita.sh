#!/usr/bin/env bash
set -euo pipefail

if rpm -q krita >/dev/null 2>&1; then
  sudo dnf remove -y krita
fi
