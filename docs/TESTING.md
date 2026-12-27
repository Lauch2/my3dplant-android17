# Testing — My 3D Plant

## Static verification — `verify_apk.py`

`scripts/verify_apk.py <apk> <targetSdk>` runs 16 static checks (no `aapt2`, uses `androguard` on `/usr/bin/python3`):

1. APK loads / package + versionName/versionCode printed
2. minSdk ≥ 24
3. targetSdk == expected (e.g. 37)
4. `My3dPlantActivity` in manifest
5. `My3dPlantActivity` exported == true
6. `My3dPlantSettings` in manifest
7. `My3dPlantSettings` exported == true
8. `My3dPlantWallpaperService` in manifest
9. `My3dPlantWallpaperService` exported == true
10. No `READ_PHONE_STATE` / `READ_LOGS` (Bugly removed)
11. No `RECORD_AUDIO` (microphone disabled, variant D)
12. `SET_WALLPAPER` present
13. `arm64-v8a` ABI present
14. No mips/mips64/x86/x86_64 legacy ABIs
15. `libBugly.so` absent
16. `lib/arm64-v8a/*.so` 16-KB-aligned (`p_align 0x10000`)
17. No `com/tencent/bugly` in dex

Expected result for `build/out.apk 37`: **PASS** — versionName `3.8`, versionCode `14`, targetSdk `37`.

Run:

```bash
/usr/bin/python3 scripts/verify_apk.py build/out.apk 37
```

## Device acceptance — `accept_phone.sh` (optional)

`scripts/accept_phone.sh <apk> [--set-wallpaper]` needs `adb` + an authorized device (wireless debugging supported). It installs the APK, checks version/targetSdk, optionally sets the live wallpaper (Android 17 needs `--ecn` Parcelable + 2 confirmation taps), verifies the wallpaper is active via `dumpsys wallpaper`, and checks the crash buffer for `FATAL`/`UnsatisfiedLinkError`/`IllegalAccessError`. Writes `testlog_<ts>.txt` + `shot_<ts>.png`.

Marked as a **dev tool** — not part of CI, requires a physical/emulated device.

## TESTALL matrix (26 points)

Executed for release 3.8 (summary from `coordination/cycles/TESTALL.md`): **26/26 PASS, 0 bugs**.

A–I cover:
- A Gestures 1–11 (swipe left/right/up/down, tap center, edge taps, double-tap)
- B Toggles (all 9 settings switch on/off and persist)
- C Night rest active/inactive by time window
- D Preview gate (`showTouchArea`, gate=false outside preview)
- E hu ↔ en locale switch
- F Preference persistence across engine onResume (HOME)
- G Dead log `showTouchArea=true` (informational only)
- H Double-tap timing (< ~0.2 s)
- I Crash buffer = 0 (no FATAL / UnsatisfiedLinkError / IllegalAccessError)

## Screenshots

`docs/screenshots/` (max 4 PNGs):
- `shot_REL38_after_bloom.png` — bloom smoke test after double-tap
- `shot_TR1_settings.png` — settings after TR1 (9 entries)
- `shot_U1_settings.png` — settings UI (Material theme, switches)
- `shot_TESTALL_wallpaper.png` — live wallpaper on home screen
