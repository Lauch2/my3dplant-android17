# Android 17 — Analysis & Limits

## Basis

Original APK `plant-2.6-original.apk` (v2.6 / versionCode 8, ~7.0 MB):
- package `com.mediatek.mage.my3dplant`, minSdk 16 / targetSdk 23 / compileSdk 23
- components: `My3dPlantActivity` (LAUNCHER, no `exported`), `My3dPlantSettings` (exported=true), `PermissionActivity` (no exported), `My3dPlantWallpaperService` (BIND_WALLPAPER, no exported)
- permissions: `RECORD_AUDIO`, `SET_WALLPAPER`, `READ_PHONE_STATE`, `INTERNET`, `ACCESS_NETWORK_STATE`, `ACCESS_WIFI_STATE`, `READ_LOGS`
- native: `libja3m.so` (arm64-v8a 16-KB-aligned ✅; 32-bit 4-KB ❌), `libBugly.so` (armeabi/x86 only)
- code: 1 dex, ~1 572 classes; Bugly 2016 crash-uploader (HTTP, IMEI/IMSI) present

## Blockers on Android 17 (API 37), staged by targetSdk

**B1 — Install block.** targetSdk < 24 → `INSTALL_FAILED_DEPRECATED_SDK_VERSION` on Android 15/16/17. Fixed: targetSdk 37 (≥ 24).

**B2 — `android:exported` (targetSdk ≥ 31).** `My3dPlantActivity` and `My3dPlantWallpaperService` lacked `exported`. Fixed: Activity `true`, Service `true` (protected by `BIND_WALLPAPER`), `PermissionActivity` `false`.

**B3 — `registerReceiver` flag (targetSdk ≥ 34).** `BATTERY_CHANGED` registered without flag. Formally exempt (protected system broadcast).

**B4 — Edge-to-Edge (targetSdk ≥ 34/35).** Cosmetic only for `My3dPlantSettings` (PreferenceLayout under status bar); the wallpaper engine is unaffected. Not visually verified.

**B5 — targetSdk 35/36.** 16-KB pages (arm64 `libja3m.so` already `p_align 0x10000` ✅); `libBugly.so` missing for arm64 → removed with Bugly.

**B6 — targetSdk 37.** Static-final reflection (`IllegalAccessException`) — Bugly used `setAccessible`/`set` → Bugly removed. Safer Native DCL — fallback `System.load(cacheDir/libja3m.so)` removed. Background-audio hardening — app only reads volume/music state.

## What was removed (port)

- Bugly crash-reporting (dead HTTP uploader, IMEI/IMSI, no arm64 lib) + `CrashReport.initCrashReport(...)`
- Permissions: `READ_PHONE_STATE`, `READ_LOGS`, `INTERNET`, `ACCESS_NETWORK_STATE`, `ACCESS_WIFI_STATE`, `RECORD_AUDIO`
- `PermissionActivity` + its strings (dead code)
- Microphone feature (`MediaRecorder` → `start failed: -1004` on Android 17 even with foreground-service microphone; variant D)
- Fallback `System.load(cacheDir/libja3m.so)`

## Limits (not fixed in this port)

- **No system gestures** can be intercepted from a wallpaper engine (Kontrollzentrum/seitenwechsel).
- **No microphone** on Android 17 (AudioFlinger rejects record start, `-1004`).
- **Edge-to-Edge** in `My3dPlantSettings` not visually verified (vision service returned HTTP 503; `uiautomator` texts OK, layout offset under status bar unclear).
- **16-KB page test** not runnable on the test device (`CONFIG_ARM64_16K_PAGES=n`, `PAGE_SIZE=4096`); only static proof (`p_align 0x10000`).
- No crash reporting remains (Bugly removed intentionally).

## Test device (reference)

Nothing Phone (1) "Spacewar", LineageOS 24.0 = Android 17 (SDK 37), serial `844d3bc7`, wireless debugging, arm64-v8a.
