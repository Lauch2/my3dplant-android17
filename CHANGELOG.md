# Changelog — My 3D Plant (Android 17 port)

## 3.8 — 2026-12-27 (REL38)
- versionName 3.8 / versionCode 14, targetSdk 37 / minSdk 24
- **BLOOM2 bloom fix**: double-tap impulse now uses camera-rotated Y axis at scale 1.0 (like a touch tap); plant no longer tilts into the corner after double-tap
- verify_apk.py 16/16 PASS, device test PASS (wallpaper active, 0 crashes)

## 3.7 — 2026-12-27 (REL37, TR1)
- versionName 3.7 / versionCode 13, targetSdk 37
- **TR1**: touch gate permanently off (`mTouchGate` = false); removed 3 settings entries + 6 strings (en/hu) → 9 settings remain
- verify_apk.py 16/16 PASS, device test PASS

## 3.6 — 2026-12-27 (REL36)
- versionName 3.6 / versionCode 12, targetSdk 37
- Touch bugfixes (gate branch T3, bloom impulse 3.0f, touchArea units T3b), preview box (BOX1), "Reduce motion" removed; 12 settings entries
- verify_apk.py 16/16 PASS, device test PASS

## 3.5 — 2026-12-27 (REL35)
- versionName 3.5 / versionCode 11, targetSdk 37
- IDEA3 top-4 features with toggles: double-tap bloom (bloomDblTap), night rest (nightRest), first-run hint (firstRunHint), lock rotation (lockRotation)
- verify_apk.py 16/16 PASS, device test PASS

## 3.4 — 2026-12-27 (REL34)
- versionName 3.4 / versionCode 10, targetSdk 37
- Reduce motion (R1), touch-rotation fix (T2), touch gate per UI (G1: touchGate + touchArea 20–100 %)
- verify_apk.py 16/16 PASS, device test PASS (all 8 settings entries)

## 3.3 — 2026-12-27 (X1)
- versionName 3.3 / versionCode 9, targetSdk 37
- Removed dead `PermissionActivity` + strings; version bump only otherwise
- verify_apk.py PASS, device test PASS (wallpaper active, 0 crashes)

## 3.2 — 2026-12-27 (S1)
- versionName 3.2 / versionCode 8, targetSdk 37
- New switch "Rotate on swipe" (`swipeSpin`, default true); `build_apk.sh` now reads targetSdk from `apktool.yml`
- verify_apk.py PASS, device test PASS

## 3.1 — 2026-12-27 (D1)
- versionName 3.1 / versionCode 7, targetSdk 37
- Microphone feature removed (variant D): `RECORD_AUDIO` + foreground-service perms dropped, mic detection hard-disabled
- verify_apk.py 18/18 PASS, device test PASS

## 3.0 — 2026-12-26 (baseline port)
- versionName 3.0 / versionCode 6, targetSdk 37 / minSdk 24
- targetSdk raised ≥ 24 (installable on Android 15/16/17), `android:exported` set, Bugly removed, permissions reduced to `SET_WALLPAPER`, ABIs → arm64-v8a only, libja3m.so 16-KB-aligned
- Signed with local keystore (v1+v2+v3, zipalign)
