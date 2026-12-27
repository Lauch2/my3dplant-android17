#!/usr/bin/env bash
# Laedt Build-Tools nach tools/ (version-piniert, idempotent).
# Nicht committen (tools/ ist .gitignored).
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TOOLS="$ROOT/tools"
mkdir -p "$TOOLS"

APKTOOL_VER="3.0.3"                    # getestet/gleich zur Installation im Arbeitsklon (2.11.x-Tag loest 404 aus)
APKTOOL_URL="https://github.com/iBotPeaches/Apktool/releases/download/v${APKTOOL_VER}/apktool_${APKTOOL_VER}.jar"
SIGNER_VER="1.3.0"
SIGNER_URL="https://github.com/patrickfav/uber-apk-signer/releases/download/v${SIGNER_VER}/uber-apk-signer-${SIGNER_VER}.jar"

download() {
  local url="$1" out="$2"
  if [[ -f "$out" && -s "$out" ]]; then
    echo "  (skip, bereits vorhanden) $out"
    return 0
  fi
  echo "  lade $url -> $out"
  if command -v curl >/dev/null 2>&1; then
    curl -fsSL --retry 3 -o "$out" "$url"
  else
    wget -q -O "$out" "$url"
  fi
}

echo "fetch_tools: apktool ${APKTOOL_VER} + uber-apk-signer ${SIGNER_VER}"
download "$APKTOOL_URL"  "$TOOLS/apktool.jar"
download "$SIGNER_URL"   "$TOOLS/uber-apk-signer.jar"
echo "OK tools/ bereit: $(ls -1 "$TOOLS" | tr '\n' ' ')"
