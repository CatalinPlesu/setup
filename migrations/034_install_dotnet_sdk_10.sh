#!/usr/bin/env bash
set -euo pipefail

# .NET SDK 10 from Fedora repos, required by Godot 4.8 .NET (can coexist with 11)
sudo dnf install -y dotnet-sdk-10.0
