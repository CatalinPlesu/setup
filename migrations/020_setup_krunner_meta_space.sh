#!/usr/bin/env bash
set -euo pipefail

command -v kwriteconfig6 >/dev/null 2>&1 || exit 0

kwriteconfig6 --file ~/.config/kglobalshortcutsrc --group "org.kde.krunner.desktop" --key "_launch" "Meta+Space"$'\t'"Meta,Alt+Space"$'\t'"Meta,KRunner"

if [[ -n "${DBUS_SESSION_BUS_ADDRESS:-}" ]]; then
  gdbus call --session --dest org.kde.kglobalaccel --object-path /kglobalaccel \
    --method org.kde.KGlobalAccel.setShortcut \
    "['org.kde.krunner.desktop','_launch','org.kde.krunner.desktop','KRunner']" \
    "[268435488,268435456]" 4 >/dev/null
  qdbus-qt6 org.kde.KWin /KWin reconfigure 2>/dev/null \
    || gdbus call --session --dest org.kde.KWin --object-path /KWin \
         --method org.kde.KWin.reconfigure >/dev/null 2>&1 || true
fi
