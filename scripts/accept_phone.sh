#!/usr/bin/env bash
# Abnahmetest am angeschlossenen Telefon (adb).
# Nutzung: coordination/scripts/accept_phone.sh <apk> [--set-wallpaper]
# Schreibt: coordination/cycles/testlog_<TIMESTAMP>.txt, shot_<TIMESTAMP>.png
set -uo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
ADB="$ROOT/tools/platform-tools/adb"
APK="${1:?APK fehlt}"; shift || true
SET_WP="${1:-}"
TS="$(date +%Y%m%d_%H%M%S)"
LOG="$ROOT/coordination/cycles/testlog_$TS.txt"
SHOT="$ROOT/coordination/cycles/shot_$TS.png"
PKG="com.mediatek.mage.my3dplant"
COMP="$PKG/$PKG.My3dPlantWallpaperService"
mkdir -p "$ROOT/coordination/cycles"
FAIL=0
say(){ echo "$@" | tee -a "$LOG"; }
chk(){ if [[ "$1" == "0" ]]; then say "[PASS] $2"; else say "[FAIL] $2"; FAIL=1; fi }

say "=== accept_phone $TS ==="
DEV="${ANDROID_SERIAL:-$("$ADB" devices | awk 'NR>1 && $2=="device"{print $1; exit}')}"
[[ -n "${DEV:-}" ]] || { say "Kein adb-Gerät (autorisiert). Wireless-Debugging: coordination/scripts/adb_wifi.sh connect ; USB: Kabel + Debug-Zustimmung."; exit 2; }
export ANDROID_SERIAL="$DEV"

say "device: $DEV"
say "$($ADB shell getprop ro.product.model | tr -d '\r') / Android $($ADB shell getprop ro.build.version.release | tr -d '\r') / SDK $($ADB shell getprop ro.build.version.sdk | tr -d '\r')"
say "page size: $($ADB shell getconf PAGE_SIZE | tr -d '\r')  (16384 = 16-KB-Gerät)"

say "== install"
OUT=$("$ADB" install -r "$APK" 2>&1); RC=$?
if grep -qiE 'INSTALL_FAILED_DEPRECATED_SDK_VERSION|low target' <<<"$OUT"; then
  say "Hinweis: alter targetSdk-Block -> versuche --bypass-low-target-sdk-block"
  OUT=$("$ADB" install -r --bypass-low-target-sdk-block "$APK" 2>&1); RC=$?
fi
say "$OUT"
chk "$(grep -q 'Success' <<<"$OUT"; echo $?)" "install"

DP=$("$ADB" shell dumpsys package "$PKG" | tr -d '\r')
tv=$(grep -o 'versionName=[^ ]*' <<<"$DP" | head -1 | cut -d= -f2); ts=$(grep -o 'targetSdk=[0-9]*' <<<"$DP" | head -1 | cut -d= -f2)
say "installed versionName=$tv targetSdk=$ts"
chk "$([[ "$ts" == "36" || "$ts" == "37" || "$ts" == "35" ]] && echo 0 || echo 1)" "targetSdk >= 35 ($ts)"

say "== crash-buffer leeren + App starten"
"$ADB" logcat -b crash -c >/dev/null 2>&1 || true
"$ADB" shell am start -n "$PKG/.My3dPlantActivity" >/dev/null 2>&1 || true
sleep 3
"$ADB" shell input keyevent KEYCODE_HOME >/dev/null 2>&1 || true

if [[ "$SET_WP" == "--set-wallpaper" ]]; then
  say "== live wallpaper setzen (A17: braucht --ecn (Parcelable) + 2 Bestätigungs-Taps)"
  "$ADB" shell am start -a android.service.wallpaper.CHANGE_LIVE_WALLPAPER \
    --ecn android.service.wallpaper.extra.LIVE_WALLPAPER_COMPONENT "$COMP" >/dev/null 2>&1 \
    || say "  (Intent fehlgeschlagen - manuell setzen)"
  sleep 4
  TAP="$ROOT/coordination/scripts/tap_text.py"
  /usr/bin/python3 "$TAP" "Set wallpaper" --contains 2>&1 | tee -a "$LOG" || say "  (kein 'Set wallpaper'-Button gefunden)"
  sleep 3
  /usr/bin/python3 "$TAP" "Home screen and lock screen" --contains 2>&1 | tee -a "$LOG" || \
    /usr/bin/python3 "$TAP" "Home screen" --contains 2>&1 | tee -a "$LOG" || say "  (kein Ziel-Auswahldialog gefunden)"
  sleep 6
fi

WP=$("$ADB" shell dumpsys wallpaper | tr -d '\r' | grep -i -c 'my3dplant' || true)
chk "$([[ "$WP" -gt 0 ]] && echo 0 || echo 1)" "Wallpaper registriert/aktiv (dumpsys wallpaper: $WP Treffer)"

CRASH=$("$ADB" logcat -b crash -d | tr -d '\r' | grep -cE 'FATAL EXCEPTION|UnsatisfiedLinkError|IllegalAccessError' || true)
say "crash-Einträge: $CRASH"
[[ "$CRASH" -gt 0 ]] && say "$("$ADB" logcat -b crash -d | tail -40)"
chk "$([[ "$CRASH" -eq 0 ]] && echo 0 || echo 1)" "keine FATAL/UnsatisfiedLinkError im Crash-Buffer"

say "== App-eigene Logzeilen (letzte)"
"$ADB" logcat -d -v brief 2>/dev/null | grep -iE "my3dplant|ja3m|j3m|ngin3d|AndroidRuntime" | tail -25 >>"$LOG" 2>/dev/null || true

"$ADB" exec-out screencap -p >"$SHOT" 2>/dev/null && say "Screenshot: $SHOT ($(stat -c%s "$SHOT" 2>/dev/null) Byte)"

say "=== RESULT: $( [[ $FAIL -eq 0 ]] && echo PASS || echo FAIL ) (log: $LOG) ==="
exit $FAIL
