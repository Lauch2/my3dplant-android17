# Architecture — My 3D Plant port

## Layout

`apktool-src/` is the apktool-decoded base of `plant-2.6-original.apk` plus targeted patches. The repo keeps the decoded tree (no `build/` output):

```
apktool-src/
  AndroidManifest.xml        # patched (targetSdk 37, exported, perms reduced)
  apktool.yml                # sdkInfo + versionInfo (source of truth for build_apk.sh)
  res/                       # resources (settings.xml, strings en/hu, drawables, layouts, xml)
  assets/                    # 3D assets (leaf, floor, soil, textures, shaders, touch_box.png)
  lib/arm64-v8a/libja3m.so   # 16-KB-aligned native engine (only ABI kept)
  smali/                     # patched Smali code (com/mediatek/mage/my3dplant, ngin3d, j3m, ja3m, support-v4)
  original/                  # original AndroidManifest.xml + META-INF (reference only)
```

## Smali patches and purpose

| Area | What changed | Why |
|---|---|---|
| `AndroidManifest.xml` + `apktool.yml` | `targetSdkVersion 37`, `minSdkVersion 24`, version 3.8/14; `android:exported="true"` on `My3dPlantActivity` + `My3dPlantWallpaperService`, `"false"` on `PermissionActivity`; permissions reduced to `SET_WALLPAPER` | Installable on Android 15/16/17; exported required from targetSdk 31 |
| `My3dPlantWallpaperService$My3dPlantEngine.smali` | `CrashReport.initCrashReport(...)` → `nop`; microphone checks hard-disabled; dead `PermissionActivity` intent removed | Remove Bugly; disable mic feature (variant D); drop dead activity |
| `com/tencent/` (Bugly) | Deleted; `lib/*/libBugly.so` deleted | Dead HTTP crash-uploader, IMEI/IMSI, no arm64 lib; static-final reflection breaks on API 37 |
| `lib/` | Kept only `arm64-v8a/libja3m.so` (removed mips/x86/x86_64/armeabi-v7a) | ABI cleanup; arm64 lib is 16-KB-aligned |
| `J3mPresentationEngine.smali` | Fallback `System.load(cacheDir + "/libja3m.so")` removed | Safer Native DCL on API 37 |
| `res/xml/settings.xml` | Switches: `enableLight`, `chargingAnim`, `swipeSpin`, `lockRotation`, `nightRest`, `firstRunHint`, `bloomDblTap`; seekbar `motionSensitivity`; list `bgColor` (+ en/hu strings) | Feature toggles (IDEA3 top-4 + legacy) |
| `My3dPlantWallpaperService$My3dPlantEngine.smali` (behavior) | `bloomDblTap` double-tap impulse uses camera-rotated Y axis at scale 1.0 (BLOOM2 fix); `swipeSpin`/`lockRotation` gate `mXRot`; `nightRest` time window; `firstRunHint` one-time toast | Bloom no longer tilts into corner; rotation/time/first-run behavior |

## Version lineage

3.0 → 3.8: targetSdk 37 port → Bugly removal → mic removal (3.1) → swipe spin (3.2) → cleanup (3.3) → reduce motion / touch fix / touch gate UI (3.4) → IDEA3 toggles (3.5) → touch bugfixes + preview box (3.6) → TR1 gate-off + strings removed (3.7) → BLOOM2 bloom fix (3.8).

## Not in scope

No Gradle/Android Studio project; the original Gradle sources are unavailable. Rebuilding requires apktool + uber-apk-signer (see [docs/BUILD.md](BUILD.md)).
