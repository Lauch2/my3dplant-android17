# Notice — Provenance & Third-Party Rights

## Origin

"My 3D Plant" (`com.mediatek.mage.my3dplant`, version 2.6 / versionCode 8) is an Android live wallpaper originally published by **MediaTek**. The original APK (`plant-2.6-original.apk`, ~7.0 MB, MD5 `c69a62f814a5f9ce97fa4bb48528fea2`) was obtained from **APKPure** and is **not** included in this repository.

## What this repository is

This repository is an **independent port** of the original app:

- The APK was decoded with [apktool](https://ibotpeaches.github.io/Apktool/) into `apktool-src/`.
- Targeted patches were applied (AndroidManifest + Smali): raised `targetSdkVersion` to 37, added `android:exported`, removed Bugly crash-reporting, removed unneeded permissions, reduced ABIs to `arm64-v8a`, and added feature switches (see [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md)).
- The patched sources are rebuilt, aligned and re-signed with a locally generated keystore.

## Rights

- **Original code, resources and assets** (graphics, sounds, native libraries, the `com.mediatek.*` and `ngin3d`/`j3m` code) remain the property of their respective rights holders (MediaTek and contributors). This repository grants **no rights** to the original app or its assets.
- **This repository's own files** (build scripts, documentation, patch descriptions, CI configuration) are licensed under the [MIT License](LICENSE).
- Original assets are **not** covered by the MIT license.

## Trademarks

"My 3D Plant" and associated marks are used only to identify the original application; no endorsement or affiliation is implied.
