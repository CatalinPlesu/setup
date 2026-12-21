#!/usr/bin/env bash
set -euo pipefail

command -v kwriteconfig6 >/dev/null 2>&1 || exit 0

KG="$HOME/.config/kglobalshortcutsrc"

kwriteconfig6 --file "$KG" --group "org.kde.spectacle.desktop" --key "RectangularRegionScreenShot" "none,none,Capture Rectangular Region"
kwriteconfig6 --file "$KG" --group "org.kde.spectacle.desktop" --key "_launch" "none,none,Spectacle"
kwriteconfig6 --file "$KG" --group "org.flameshot.Flameshot.desktop" --key "_k_friendly_name" "Flameshot"
kwriteconfig6 --file "$KG" --group "org.flameshot.Flameshot.desktop" --key "_launch" "none,none,Flameshot"
kwriteconfig6 --file "$KG" --group "org.flameshot.Flameshot.desktop" --key "Capture" "Print,none,Take screenshot"

if [[ -n "${DBUS_SESSION_BUS_ADDRESS:-}" ]]; then
  call(){ gdbus call --session --dest org.kde.kglobalaccel --object-path /kglobalaccel \
          --method org.kde.KGlobalAccel."$1" "${@:2}" 2>&1; }
  call doRegister "['org.flameshot.Flameshot.desktop','Capture','org.flameshot.Flameshot.desktop','Flameshot']" >/dev/null
  call setShortcut "['org.flameshot.Flameshot.desktop','Capture','org.flameshot.Flameshot.desktop','Flameshot']" "[16777225]" 4 >/dev/null
  call setShortcut "['org.flameshot.Flameshot.desktop','_launch','org.flameshot.Flameshot.desktop','Flameshot']" "[]" 4 >/dev/null
  call setShortcut "['org.kde.spectacle.desktop','_launch','org.kde.spectacle.desktop','Spectacle']" "[]" 4 >/dev/null
  qdbus-qt6 org.kde.KWin /KWin reconfigure 2>/dev/null \
    || gdbus call --session --dest org.kde.KWin --object-path /KWin \
         --method org.kde.KWin.reconfigure >/dev/null 2>&1 || true
fi
