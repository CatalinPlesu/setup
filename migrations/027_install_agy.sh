#!/usr/bin/env bash
set -euo pipefail

nix profile list 2>/dev/null | grep -qw antigravity-cli || \
    NIXPKGS_ALLOW_UNFREE=1 nix profile add --impure --accept-flake-config github:numtide/llm-agents.nix#antigravity-cli
