#!/usr/bin/env bash
set -euo pipefail

nix profile list 2>/dev/null | grep -qw grafana-alloy || nix profile add nixpkgs#grafana-alloy
