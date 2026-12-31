# Fedora

Personal Fedora setup, applied as ordered, idempotent migrations.

```sh
curl -fsSL https://raw.githubusercontent.com/CatalinPlesu/setup/master/install.sh | sh
```

- needs only `curl` (already present on Fedora) and a sudo-capable user; `git` is installed if missing
- shows what it will do and asks for Enter before running anything (auto-proceeds without a terminal); the sudo password is asked a few times during the dnf phases
- clones this repo to `~/prj/setup` and runs `./up`
- re-running it (or `~/prj/setup/up` later) applies only new or changed migrations

Requires Fedora (KDE Plasma for migrations 016/018/020; they no-op elsewhere).

## Migrations

| # | what |
|---|------|
| 001 | KeePassXC |
| 002 | dev tools (git, curl, ripgrep, fd, jq, neovim, helix, …) |
| 003 | CLI tools (fish, starship, atuin, zoxide, mise, fzf, bat, gh, …) |
| 004 | deploys `~/.config` from [CatalinPlesu/dotfiles](https://github.com/CatalinPlesu/dotfiles) |
| 005 | keyd (Alt↔Super swap), `/etc/keyd` → `~/.config/keyd` |
| 006 | Waterfox + Helium (Firefox removed) |
| 007 | fish as default shell |
| 008 | kitty |
| 009 | Syncthing (user service) |
| 010 | desktop apps (flameshot, qbittorrent, calibre, fonts, … — krita removed in 039) |
| 011 | Flathub + flatpak apps |
| 012 | git identity + aliases |
| 013 | nix + nixpkgs packages (gitu, forgejo-cli) |
| 014 | OpenCode |
| 015 | dust |
| 016 | 5 workspaces + Super-based shortcuts (Super+N switch, Super+Shift+N move, Super+[ ] , Super+Q, Super+Enter kitty, Super+B Waterfox) |
| 017 | yazi (COPR) |
| 018 | Print → Flameshot capture |
| 020 | KRunner on Super+Space |
| 022 | podman-restart service + linger (containers and user services survive reboot/logout) |
| 023 | RPM Fusion (free+nonfree) + full ffmpeg (replaces ffmpeg-free) + GStreamer H.264 codecs |
| 024 | RustDesk (latest release RPM) + `rustdesk.service` enabled at boot |
| 025 | Tailscale + `tailscaled` enabled, `up --accept-routes` (accepts subnet-router routes) |
| 026 | Handy dictation (nix profile) + `wtype` for Wayland typing; shortcut set in Handy's UI |
| 027 | Antigravity CLI (nix profile) |
| 028 | kubectl (Fedora `kubernetes1.XX-client`, minor pinned) |
| 029 | tokei |
| 030 | Supersonic music player (Flatpak) |
| 031 | ~~Godots game engine manager (Flatpak)~~ (removed in 033) |
| 032 | .NET SDK 11 |
| 033 | remove Godots (Flatpak) + its data |
| 034 | .NET SDK 10 (for Godot 4.8 C#, alongside 11) |
| 035 | Godot 4.8 stable (.NET/mono) from the official release (`~/.local/bin/godot`) |
| 036 | OpenBao CLI (`bao`) |
| 037 | Grafana Alloy (`nixpkgs#grafana-alloy`) |
| 038 | Pinta image editor (Flatpak) |
| 039 | remove Krita |
| 040 | remove helix + tree-sitter-cli, prune unused deps (dnf autoremove) |

## Workflow

Each migration runs once in filename order; its content hash is recorded in
`~/.local/state/dotfiles-up/applied_migrations` with a snapshot. Edit a
migration and `./up` shows the diff and re-applies just that one — migrations
are idempotent, so this is safe. A failed migration doesn't block the rest;
it is retried on the next run.

Step 0, before any migration, `./up` refreshes installed software on every
run: `dnf upgrade`, `flatpak update` and `nix profile upgrade '.*'`
(re-resolves past the nixpkgs lock) — then frees space: `dnf clean all`,
`flatpak uninstall --unused`, `nix-collect-garbage -d` (old profile
generations gone, so nix rollbacks don't survive a run). Each step only runs
when its tool is present, and a failure there is reported but doesn't fail
the run.
