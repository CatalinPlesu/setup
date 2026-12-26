#!/bin/sh
set -eu

REPO_URL="https://github.com/CatalinPlesu/setup.git"
DEST="$HOME/prj/setup"

echo "setup — Fedora bootstrap"
echo "about to:"
echo "  1. clone $REPO_URL to $DEST (or git pull if already there)"
echo "  2. run $DEST/up — applies all migrations in order:"
echo "     - packages: dnf, COPRs, flatpaks (keepassxc, dev+cli tools, fish, waterfox,"
echo "       helium, kitty, syncthing, desktop apps, nix, opencode, dust, yazi,"
echo "       rustdesk, rpmfusion + h264 codecs)"
echo "     - dotfiles -> ~/.config (github.com/CatalinPlesu/dotfiles)"
echo "     - keyd Alt<->Super swap (system service)"
echo "     - fish as login shell"
echo "     - KDE: 5 workspaces + Super shortcuts (Super+N switch, Super+Shift+N move,"
echo "       Super+Q close, Super+Enter kitty, Super+B waterfox, Super+Space krunner,"
echo "       Print flameshot)"
echo "  your sudo password will be asked a few times (dnf phases); no other input"
printf 'proceed? [enter = go, ctrl-c = abort] '
if ! read _ < /dev/tty 2>/dev/null; then
  echo ""
  echo "no terminal attached — proceeding without confirmation"
fi

if ! command -v git >/dev/null 2>&1; then
  echo "installing git"
  sudo dnf install -y git
fi

if [ -d "$DEST/.git" ]; then
  BRANCH="$(git -C "$DEST" rev-parse --abbrev-ref HEAD)"
  git -C "$DEST" fetch origin "$BRANCH" 2>/dev/null \
    && git -C "$DEST" pull --ff-only origin "$BRANCH" \
    || echo "warn: could not update $DEST from origin, using local copy"
else
  git clone "$REPO_URL" "$DEST"
fi

echo "migrations ($(ls "$DEST"/migrations/*.sh | wc -l | tr -d ' ')):"
for m in "$DEST"/migrations/*.sh; do
  echo "  $(basename "$m")"
done

bash "$DEST/up"

echo "bootstrap complete — after editing migrations, re-run: $DEST/up"
