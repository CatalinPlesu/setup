#!/bin/sh
set -eu

REPO_URL="https://github.com/CatalinPlesu/setup.git"
DEST="$HOME/prj/setup"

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

bash "$DEST/up"

echo "bootstrap complete — after editing migrations, re-run: $DEST/up"
