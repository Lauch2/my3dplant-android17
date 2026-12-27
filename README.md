# My 3D Plant — Android 17 Live Wallpaper (v3.8)

My 3D Plant (`com.mediatek.mage.my3dplant`) is a 3D live wallpaper originally built by MediaTek, ported to modern Android (targetSdk 37 / minSdk 24) via apktool decompilation + Smali patches. It runs as a live wallpaper on Android 17 (LineageOS 24 / Nothing Phone 1) and Android 16.

![My 3D Plant wallpaper after double-tap bloom](docs/screenshots/shot_REL38_after_bloom.png)

## Features

| Feature | Description |
|---|---|
| 3D animated plant | Procedural 3D plant that sways and reacts to home-screen swipes |
| Live wallpaper | Registered as `WallpaperService` protected by `BIND_WALLPAPER` |
| Daytime light | Toggleable plant illumination (`enableLight`, on by default) |
| Charging animation | Visual feedback while the device charges (`chargingAnim`, on by default) |
| Rotate on swipe | Spin the plant when swiping between home screens (`swipeSpin`, on by default) |
| Lock rotation | Freeze plant rotation (`lockRotation`) |
| Night rest | Disable motion at night (`nightRest`, 22:00–06:00) |
| First-run hint | One-time hint on first start (`firstRunHint`) |
| Double-tap bloom | Bloom effect on double-tap (`bloomDblTap`) |
| Motion sensitivity | Strength of motion response (`motionSensitivity`) |
| Background color | Choose the wallpaper background (`bgColor`) |
| Languages | English + Hungarian (`values-hu`) |
| Clean build | No Bugly, no `READ_PHONE_STATE`, no `READ_LOGS`, no `RECORD_AUDIO`, arm64-v8a only |

## Installation

1. Download the latest signed APK from the [Releases](https://github.com/Lauch2/my3dplant-android17/releases) page: `My3DPlant-3.8-targetSdk37-signed.apk`.
2. Install on your device: `adb install My3DPlant-3.8-targetSdk37-signed.apk`.
3. Set it as the live wallpaper: **Settings → Display → Wallpaper → Live wallpapers → My 3D Plant** (on Android 17 the wallpaper picker may require two confirmation taps).
4. Open the app to configure settings (daytime light, charging animation, rotate-on-swipe, lock rotation, night rest, first-run hint, double-tap bloom, motion sensitivity, background color).

> The original APK (`plant-2.6-original.apk`, v2.6) was obtained from [APKPure](https://apkpure.com/) and is **not** part of this repository. See [NOTICE.md](NOTICE.md) for provenance.

## Build

Build from source with `apktool` + `uber-apk-signer`:

```bash
# 1. Fetch build tools (apktool + uber-apk-signer) into tools/
./scripts/fetch_tools.sh

# 2. Build, sign and verify (auto-generates a keystore if none is configured)
./scripts/build_apk.sh

# 3. The signed APK lands in build/out.apk; verify_apk.py runs automatically
/usr/bin/python3 scripts/verify_apk.py build/out.apk 37
```

Full build documentation: [docs/BUILD.md](docs/BUILD.md).

### Settings table (9 entries, defaults)

| # | Setting | Pref key | Default | Effect |
|---|---|---|---|---|
| 1 | Enable the daytime light | `enableLight` | `true` | Illuminates the plant |
| 2 | Charging animation | `chargingAnim` | `true` | Animation while charging |
| 3 | Rotate on swipe | `swipeSpin` | `true` | Spin plant on home-screen swipe |
| 4 | Lock rotation | `lockRotation` | `false` | Freeze plant rotation |
| 5 | Night rest | `nightRest` | `false` | Suppress motion at night (22–06) |
| 6 | First-run hint | `firstRunHint` | `true` | One-time hint on first start |
| 7 | Double-tap bloom | `bloomDblTap` | `false` | Bloom effect on double-tap |
| 8 | Motion sensitivity | `motionSensitivity` | `1.0` | Strength of motion response |
| 9 | Background color | `bgColor` | `gray` | Wallpaper background color |

Details: [docs/SETTINGS.md](docs/SETTINGS.md).

## Project structure

```
my3dplant-android17/
├── README.md                 # this file
├── CHANGELOG.md              # release history (3.0 → 3.8)
├── NOTICE.md                 # provenance / third-party notice
├── LICENSE                   # MIT (own scripts & docs only)
├── .gitignore
├── docs/
│   ├── BUILD.md              # build instructions
│   ├── SETTINGS.md           # all 9 settings (key, default, effect)
│   ├── ANDROID-17.md         # Android 17 analysis & limits
│   ├── ARCHITECTURE.md       # how the port is built
│   ├── TESTING.md            # verify_apk.py + TESTALL matrix
│   └── screenshots/          # max 4 PNGs
├── scripts/
│   ├── build_apk.sh          # build + sign + verify
│   ├── verify_apk.py         # static APK verification (16 checks)
│   ├── fetch_tools.sh        # download apktool + uber-apk-signer
│   └── accept_phone.sh       # device acceptance test (adb, optional)
└── apktool-src/              # decoded APK base + Smali patches (no build/)
```

## Releases

- **v3.8** — Android 17 port, bloom fix (BLOOM2). `versionName 3.8`, `versionCode 14`, targetSdk 37.
- Previous releases: 3.0 … 3.7 (see [CHANGELOG.md](CHANGELOG.md)).

## Credits / Provenance

- Original app: **My 3D Plant** (`com.mediatek.mage.my3dplant`, v2.6), MediaTek — APK sourced from APKPure.
- Porting: apktool decompilation + targeted Smali/Manifest patches (targetSdk 37, `android:exported`, Bugly removal, ABI cleanup, feature switches).
- Build tooling: [apktool](https://ibotpeaches.github.io/Apktool/), [uber-apk-signer](https://github.com/patrickfav/uber-apk-signer).
- This repository (scripts, docs, patches) is licensed under [MIT](LICENSE). Original code/assets are **not** MIT and remain with their respective rights holders — see [NOTICE.md](NOTICE.md).
