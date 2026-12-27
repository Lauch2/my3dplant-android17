#!/usr/bin/env bash
# Baut apktool-src/ neu, signiert und verifiziert.
# ROOT = eine Ebene ueber scripts/; Tools in $ROOT/tools (via fetch_tools.sh geholt).
# Keystore: KS_PATH, KS_ALIAS (Default plant), KS_PASS per Env;
#           fehlt der Keystore -> automatisch erzeugen (keytool -genkeypair),
#           Passwort in $ROOT/keystore/.storepass (gitignored).
# Aufruf: scripts/build_apk.sh [OUT]   (default: build/out.apk)
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TOOLS="$ROOT/tools"
OUT="${1:-$ROOT/build/out.apk}"
WORK="$ROOT/build"
mkdir -p "$WORK"

echo "== 0/4 Build-Tools bereitstellen (fetch_tools.sh)"
bash "$TOOLS/fetch_tools.sh" >/dev/null 2>&1 || echo "  Hinweis: fetch_tools.sh konnte nicht alle Tools laden (siehe unten)"

APKTOOL_JAR="$TOOLS/apktool.jar"
SIGNER_JAR="$TOOLS/uber-apk-signer.jar"
[[ -f "$APKTOOL_JAR" ]] || { echo "FEHLER: $APKTOOL_JAR fehlt. Bash scripts/fetch_tools.sh ausfuehren."; exit 1; }
[[ -f "$SIGNER_JAR" ]] || { echo "FEHLER: $SIGNER_JAR fehlt. Bash scripts/fetch_tools.sh ausfuehren."; exit 1; }

# ---------- Keystore ----------
KS_PATH="${KS_PATH:-$ROOT/keystore/release.jks}"
KS_ALIAS="${KS_ALIAS:-plant}"
if [[ -z "${KS_PASS:-}" ]]; then
  if [[ -f "$ROOT/keystore/.storepass" ]]; then
    KS_PASS="$(cat "$ROOT/keystore/.storepass")"
  else
    KS_PASS="plant-local-$(date +%s)"
  fi
fi
if [[ ! -f "$KS_PATH" ]]; then
  echo "== Keystore fehlt -> auto-generiere (keytool -genkeypair)"
  mkdir -p "$ROOT/keystore"
  keytool -genkeypair -alias "$KS_ALIAS" -keyalg RSA -keysize 2048 \
    -keystore "$KS_PATH" -storepass "$KS_PASS" -keypass "$KS_PASS" \
    -dname "CN=My 3D Plant, O=Local Build, C=DE" -validity 10000 >/dev/null 2>&1 \
    || keytool -genkeypair -alias "$KS_ALIAS" -keyalg RSA -keysize 2048 \
      -keystore "$KS_PATH" -storepass "$KS_PASS" -keypass "$KS_PASS" \
      -dname "CN=My 3 D Plant" -validity 10000 >/dev/null
  printf '%s' "$KS_PASS" > "$ROOT/keystore/.storepass"
  echo "  Keystore erzeugt: $KS_PATH (alias $KS_ALIAS, Passwort in .storepass, gitignored)"
fi

echo "== 1/4 apktool build"
java -jar "$APKTOOL_JAR" b "$ROOT/apktool-src" -o "$WORK/unsigned.apk" -f

echo "== 2/4 signieren (uber-apk-signer)"
java -jar "$SIGNER_JAR" \
  --apks "$WORK/unsigned.apk" \
  --ks "$KS_PATH" --ksAlias "$KS_ALIAS" --ksPass "$KS_PASS" --ksKeyPass "$KS_PASS" \
  --allowResign --out "$WORK" >/dev/null

SIGNED="$(ls -t "$WORK"/unsigned-aligned-signed*.apk 2>/dev/null | head -1 || true)"
if [[ -z "$SIGNED" ]]; then echo "FEHLER: kein signiertes APK gefunden"; exit 1; fi
cp -f "$SIGNED" "$OUT"

echo "== 3/4 statische Verifikation (verify_apk.py)"
EXPECT_TARGET="$(grep -E '^[[:space:]]*targetSdkVersion:' "$ROOT/apktool-src/apktool.yml" | head -1 | awk '{print $2}')"
/usr/bin/python3 "$ROOT/scripts/verify_apk.py" "$OUT" "${EXPECT_TARGET:-37}"

echo "== 4/4 OK -> $OUT"
ls -l "$OUT"
