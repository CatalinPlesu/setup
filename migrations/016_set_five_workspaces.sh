#!/usr/bin/env bash
set -euo pipefail

command -v kwriteconfig6 >/dev/null 2>&1 || exit 0

TAB=$'\t'
KG="$HOME/.config/kglobalshortcutsrc"

kwriteconfig6 --file "$KG" --group "services" --group "kitty.desktop" --key "_launch" --delete
for i in 1 2 3 4 5; do
  kwriteconfig6 --file "$KG" --group "plasmashell" --key "activate task manager entry $i" "none,none,Activate Task Manager Entry $i"
done
kwriteconfig6 --file "$KG" --group "plasmashell" --key "manage activities" "none,none,Activate Activity Manager"
kwriteconfig6 --file "$KG" --group "org_kde_powerdevil" --key "powerProfile" "none,none,Toggle Power Profile"

for i in 1 2 3 4 5; do
  kwriteconfig6 --file "$KG" --group "kwin" --key "Switch to Desktop $i" "Meta+$i,none,Switch to Desktop $i"
done

mv_entry() {
  kwriteconfig6 --file "$KG" --group "kwin" --key "Window to Desktop $1" \
    "Meta+Shift+$2${TAB}Meta+$2${TAB}Meta+Shift+$1${TAB}Meta+Alt+$1,none,Window to Desktop $1"
}
mv_entry 1 '!'
mv_entry 2 '@'
mv_entry 3 '#'
mv_entry 4 '$'
mv_entry 5 '%'
kwriteconfig6 --file "$KG" --group "kwin" --key "Window to Previous Desktop" \
  "Meta+Shift+{${TAB}Meta+{${TAB}Meta+Shift+[${TAB}Meta+Alt+[,none,Window to Previous Desktop"
kwriteconfig6 --file "$KG" --group "kwin" --key "Window to Next Desktop" \
  "Meta+Shift+}${TAB}Meta+}${TAB}Meta+Shift+]${TAB}Meta+Alt+],none,Window to Next Desktop"

kwriteconfig6 --file "$KG" --group "kwin" --key "Switch to Previous Desktop" "Meta+[,none,Switch to Previous Desktop"
kwriteconfig6 --file "$KG" --group "kwin" --key "Switch to Next Desktop" "Meta+],none,Switch to Next Desktop"

kwriteconfig6 --file "$KG" --group "kwin" --key "Window Close" "Meta+Q,none,Close Window"

kwriteconfig6 --file "$KG" --group "kitty.desktop" --key "_k_friendly_name" "kitty"
kwriteconfig6 --file "$KG" --group "kitty.desktop" --key "_launch" "Meta+Return,none,kitty"
kwriteconfig6 --file "$KG" --group "services" --group "kitty.desktop" --key "_launch" "Meta+Return,none,kitty"

kwriteconfig6 --file "$KG" --group "waterfox.desktop" --key "_k_friendly_name" "Waterfox"
kwriteconfig6 --file "$KG" --group "waterfox.desktop" --key "_launch" "Meta+B,none,Waterfox"
kwriteconfig6 --file "$KG" --group "services" --group "waterfox.desktop" --key "_launch" "Meta+B,none,Waterfox"
kwriteconfig6 --file "$KG" --group "app.zen_browser.zen.desktop" --key "_launch" "none,none,Zen Browser"

kwriteconfig6 --file "$HOME/.config/kdeglobals" --group "KDE" --key "AnimationDurationFactor" "0"
kwriteconfig6 --file "$HOME/.config/kwinrc" --group "Plugins" --key "slideEnabled" "false"

if [[ -n "${DBUS_SESSION_BUS_ADDRESS:-}" ]]; then
  call(){ gdbus call --session --dest org.kde.kglobalaccel --object-path /kglobalaccel \
          --method org.kde.KGlobalAccel."$1" "${@:2}" 2>&1; }
  mapfile -t MC < <(call allMainComponents | tr ')' '\n' | sed -n "s/.*('\([^']*\)', '\([^']*\)'.*/\1|\2/p")
  fr(){ local u=$1 e; for e in "${MC[@]}"; do [[ "${e%%|*}" == "$u" ]] && { echo "${e#*|}"; return; }; done; echo "$u"; }
  setsc(){ local t="['$1','$2','$1','$(fr "$1")']"
    call setShortcut "$t" "$3" 4 >/dev/null
    printf '%-32s %-30s %s\n' "$1" "$2" "$(call shortcut "$t")"; }

  for i in 1 2 3 4 5; do
    setsc kwin "Switch to Desktop $i" "[$((268435504+i))]"
  done
  setsc kwin "Window to Desktop 1" "[301989921,268435489,301989937,402653233]"
  setsc kwin "Window to Desktop 2" "[301989952,268435520,301989938,402653234]"
  setsc kwin "Window to Desktop 3" "[301989923,268435491,301989939,402653235]"
  setsc kwin "Window to Desktop 4" "[301989924,268435492,301989940,402653236]"
  setsc kwin "Window to Desktop 5" "[301989925,268435493,301989941,402653237]"
  setsc kwin "Window to Previous Desktop" "[301990011,268435579,301989979,402653275]"
  setsc kwin "Window to Next Desktop" "[301990013,268435581,301989981,402653277]"
  setsc kwin "Switch to Previous Desktop" "[268435547]"
  setsc kwin "Switch to Next Desktop" "[268435549]"
  setsc kwin "Window Close" "[268435537]"

  for i in 1 2 3 4 5; do setsc plasmashell "activate task manager entry $i" "[]"; done
  setsc plasmashell "manage activities" "[]"
  setsc org_kde_powerdevil "powerProfile" "[]"

  call doRegister "['kitty.desktop','_launch','kitty.desktop','kitty']" >/dev/null
  setsc kitty.desktop "_launch" "[285212676]"
  call doRegister "['waterfox.desktop','_launch','waterfox.desktop','Waterfox']" >/dev/null
  setsc waterfox.desktop "_launch" "[268435522]"
fi

kwriteconfig6 --file "$HOME/.config/kwinrc" --group "Desktops" --key "Number" "5"
kwriteconfig6 --file "$HOME/.config/kwinrc" --group "Desktops" --key "Rows" "1"

pick_qdbus() { for t in qdbus6 qdbus-qt6 qdbus; do command -v "$t" >/dev/null 2>&1 && { printf '%s' "$t"; return 0; }; done; return 1; }
QDBUS="$(pick_qdbus || true)"

vd_count() {
  if [[ -n "${QDBUS:-}" ]]; then
    "${QDBUS}" org.kde.KWin /VirtualDesktopManager org.kde.KWin.VirtualDesktopManager.count 2>/dev/null | grep -m1 -oE '[0-9]+'
  else
    gdbus call --session --dest org.kde.KWin --object-path /VirtualDesktopManager \
      --method org.freedesktop.DBus.Properties.Get org.kde.KWin.VirtualDesktopManager count 2>/dev/null \
      | sed -n 's/.*uint32 \([0-9]\+\).*/\1/p'
  fi
}
vd_uuids() {
  gdbus call --session --dest org.kde.KWin --object-path /VirtualDesktopManager \
    --method org.freedesktop.DBus.Properties.Get org.kde.KWin.VirtualDesktopManager desktops 2>/dev/null \
    | grep -oE '[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}'
}
vd_create() {
  if [[ -n "${QDBUS:-}" ]]; then
    "${QDBUS}" org.kde.KWin /VirtualDesktopManager org.kde.KWin.VirtualDesktopManager.createDesktop "$1" "$2" >/dev/null
  else
    gdbus call --session --dest org.kde.KWin --object-path /VirtualDesktopManager \
      --method org.kde.KWin.VirtualDesktopManager.createDesktop "uint32:$1" "$2" >/dev/null
  fi
}
vd_remove() {
  if [[ -n "${QDBUS:-}" ]]; then
    "${QDBUS}" org.kde.KWin /VirtualDesktopManager org.kde.KWin.VirtualDesktopManager.removeDesktop "$1" >/dev/null
  else
    gdbus call --session --dest org.kde.KWin --object-path /VirtualDesktopManager \
      --method org.kde.KWin.VirtualDesktopManager.removeDesktop "$1" >/dev/null
  fi
}

if [[ -n "${DBUS_SESSION_BUS_ADDRESS:-}" ]]; then
  count="$(vd_count || true)"
  [[ "$count" =~ ^[0-9]+$ ]] || count=0
  for ((i = count; i < 5; i++)); do
    vd_create "$i" "Desktop $((i + 1))"
  done
  while :; do
    count="$(vd_count || true)"
    [[ "$count" =~ ^[0-9]+$ ]] || break
    if (( count <= 5 )); then break; fi
    uuid="$(vd_uuids | tail -n 1)"
    [[ -n "$uuid" ]] || break
    vd_remove "$uuid"
  done

  if [[ -n "${QDBUS:-}" ]]; then
    "${QDBUS}" org.kde.KWin /KWin reconfigure 2>/dev/null || true
  else
    gdbus call --session --dest org.kde.KWin --object-path /KWin \
      --method org.kde.KWin.reconfigure >/dev/null 2>&1 || true
  fi
fi
