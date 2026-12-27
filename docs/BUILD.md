# Build Guide — My 3D Plant (Android 17 port)

This document explains how to rebuild, sign and verify the My 3D Plant APK from `apktool-src/`.

## Prerequisites

| Tool | Minimum | Notes |
|---|---|---|
| JDK / Java | 11+ | `java -jar` for apktool and uber-apk-signer |
| Python 3 | 3.x | `verify_apk.py` (uses `androguard` — `/usr/bin/python3`, not the venv) |
| Bash | 4.x | `build_apk.sh`, `fetch_tools.sh` |
| Internet | — | Needed once to fetch `apktool.jar` + `uber-apk-signer.jar` via `fetch_tools.sh` |
| `keytool` | — | Only if a keystore must be auto-generated |

## Overview

```
fetch_tools.sh     → downloads apktool.jar + uber-apk-signer.jar into tools/
build_apk.sh       → apktool build → sign → verify_apk.py → build/out.apk
verify_apk.py      → static checks (minSdk/targetSdk, exported, perms, ABIs, Bugly, 16-KB alignment)
```

## Step 1 — Fetch build tools

```bash
./scripts/fetch_tools.sh
```

Downloads (pinned versions, idempotent — re-running is safe):
- `tools/apktool.jar` — apktool 3.0.3 (latest stable; the brief's `2.11.x` tag 404s, so the tested 3.0.3 is used)
- `tools/uber-apk-signer.jar` — uber-apk-signer 1.3.0 (patrickfav/uber-apk-signer)

`tools/` is gitignored and must **not** be committed.

## Step 2 — Build, sign, verify

```bash
./scripts/build_apk.sh
```

`build_apk.sh` (ROOT = one level above `scripts/`):
1. Calls `fetch_tools.sh` so `tools/` exists.
2. Runs `apktool b apktool-src` → unsigned APK.
3. Signs with `uber-apk-signer` using a keystore:
   - `KS_PATH`, `KS_ALIAS` (default `plant`), `KS_PASS` from environment, **or**
   - auto-generates a new keystore into `keystore/` (`keytool -genkeypair`, RSA 2048, alias `plant`, password written to `keystore/.storepass`, gitignored) when none is configured.
4. Runs `verify_apk.py <out.apk> <targetSdk>` (targetSdk read from `apktool-src/apktool.yml`, default 37).

Output: `build/out.apk` (signed, v1+v2+v3, zipaligned).

## Step 3 — Verify manually

```bash
/usr/bin/python3 scripts/verify_apk.py build/out.apk 37
```

Expect **PASS** for versionName `3.8` / versionCode `14` / targetSdk `37`.

## Changing version / targetSdk

Edit `apktool-src/apktool.yml`:

```yaml
sdkInfo:
  minSdkVersion: 24
  targetSdkVersion: 37
versionInfo:
  versionCode: 14
  versionName: 3.8
```

Then re-run `./scripts/build_apk.sh`. targetSdk must stay ≥ 24 (install block on Android 15+) and 37 for Android 17 behavior.

## Troubleshooting

| Problem | Cause / Fix |
|---|---|
| `apktool` fails | Ensure JDK 11+ and `tools/apktool.jar` present; re-run `fetch_tools.sh` |
| Signing fails | Set `KS_PATH`/`KS_PASS` or let `build_apk.sh` auto-generate a keystore |
| `verify_apk.py` fails on targetSdk | `build_apk.sh` reads targetSdk from `apktool.yml`; make sure it matches the arg |
| `ImportError: androguard` | Use `/usr/bin/python3` (androguard installed there), not a venv |
| Install blocked on device | targetSdk < 24 → use `adb install --bypass-low-target-sdk-block`, or raise targetSdk ≥ 24 |

## What is NOT rebuilt here

The original `plant-2.6-original.apk` and any release APKs/keystores are not part of this repo (see [NOTICE.md](../NOTICE.md)).
