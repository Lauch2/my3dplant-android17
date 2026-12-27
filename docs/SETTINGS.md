# Settings — My 3D Plant (9 entries)

All preferences live in `apktool-src/res/xml/settings.xml`. Keys, defaults and effects:

| # | Setting | Pref key | Type | Default | Effect |
|---|---|---|---|---|---|
| 1 | Enable the daytime light | `enableLight` | SwitchPreference | `true` | Illuminates the 3D plant |
| 2 | Charging animation | `chargingAnim` | SwitchPreference | `true` | Visual feedback while charging |
| 3 | Rotate on swipe | `swipeSpin` | SwitchPreference | `true` | Spin the plant when swiping between home screens |
| 4 | Lock rotation | `lockRotation` | SwitchPreference | `false` | Freeze plant rotation |
| 5 | Night rest | `nightRest` | SwitchPreference | `false` | Suppress motion at night (22:00–06:00) |
| 6 | First-run hint | `firstRunHint` | SwitchPreference | `true` | One-time hint on first start |
| 7 | Double-tap bloom | `bloomDblTap` | SwitchPreference | `false` | Bloom effect on double-tap |
| 8 | Motion sensitivity | `motionSensitivity` | SeekBarPreference (float) | `1.0` | Strength of motion response |
| 9 | Background color | `bgColor` | BgListPreference | `gray` | Wallpaper background color |

## Notes

- Every feature introduced from 3.1 onward has an On/Off switch (per project rule).
- `swipeSpin` (S1), `lockRotation` (L2), `nightRest` (N1), `firstRunHint` (H1) and `bloomDblTap` (DBL1) were added as IDEA3 top-4 features.
- TR1 (3.7) removed the touch-gate settings (`touchGate`, `touchArea`, `touchAreaSize`) and their strings, leaving 9 settings.
- Hungarian translations exist in `apktool-src/res/values-hu/strings.xml`; locale selection is via `locales_config.xml` + system locale.
