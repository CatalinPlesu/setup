#!/usr/bin/env bash
set -euo pipefail

# kubectl from Fedora's own repos. Fedora ships per-minor client packages
# (kubernetes1.XX-client) that all provide /usr/bin/kubectl, so only one can
# be installed at a time. Bump KUBECTL_MINOR for a newer kubectl; the old
# minor is swapped out automatically (dnf upgrade only moves within the pin).
KUBECTL_MINOR="1.38"

old="$(rpm -qa 'kubernetes*-client' --qf '%{NAME}\n' | grep -vx "kubernetes${KUBECTL_MINOR}-client" || true)"
[[ -n "$old" ]] && sudo dnf remove -y $old

sudo dnf install -y "kubernetes${KUBECTL_MINOR}-client"
