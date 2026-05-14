# inspector #26 — minimal repro

Repro for [kekland/inspector#26](https://github.com/kekland/inspector/issues/26):
in apps containing a Material 3 `NavigationBar`, the inspector overlay always
selects the hidden `NavigationIndicator` (`RenderAnimatedOpacity`, opacity 0.0)
instead of the tapped widget. The highlight renders with `Infinity` /
`-Infinity` padding and covers the entire screen.

## Run

```sh
flutter pub get
flutter run
```

Activate the inspector overlay (`format_shapes` icon in the floating panel),
then tap any widget in the body. Tested on Flutter 3.35.4, Android 14 emulator.

## Switching between inspector sources

Open [`pubspec.yaml`](pubspec.yaml) — there are three switchable sources at the
bottom. Uncomment exactly one block, then `flutter pub get`.

| Block | Source | Result |
| --- | --- | --- |
| A (default) | `inspector: ^4.0.0` from pub.dev, no override | bug REPRODUCES |
| B | PR #29 `EArminjon:fix/improve-hit-test-precision` @ `a3b495a` | bug still reproduces |
| C | PR #27 `zoskar:fix/render-object-traversal-filter` @ `8f223b8` | FIXED |

Tested manually: A and B reproduce, C does not.
