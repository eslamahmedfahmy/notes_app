# notes_app

A notes app: a list of notes, a colour picker per note, a search screen, and an add/edit form in a bottom
sheet. Notes are stored on the device with Hive, so there is no account, no network and no key.

![Notes](docs/screenshots/home.png)

## Run it

```bash
flutter pub get
flutter run            # or: flutter run -d chrome
```

## Project layout

```
lib/main.dart              app entry point and Hive setup
lib/models/                the note model and its Hive adapter
lib/cubits/                the notes and add-note cubits
lib/views/                 the notes list, the search and the edit screen
lib/widgets/               the app bar, the note item, the colour list, the add form
lib/utils/                 constants and the bloc observer
test/                      widget test for the notes screen
web/                       web target, used for the screenshot above
```

## Verification

| Check | Command | Result |
| --- | --- | --- |
| Static analysis | `flutter analyze` | No issues found (42 before) |
| Widget test | `flutter test` | 1 test passed |
| Web build | `flutter build web --release` | Built `build/web` |
| Screenshot | headless Chrome at 390x844 against that build | `docs/screenshots/home.png` |
| Android APK | `flutter build apk --debug` | Run by GitHub Actions on every push and pull request |

What the branch changed to get there:

- The Material import moved to `material_ui` in 14 files, `withOpacity` became `withValues(alpha:)`, `print`
  became `debugPrint`, and the deprecated `Color.value` uses became `toARGB32()`.
- A real bug fixed: in `lib/utils/bloc_observer.dart`, `onClose` was written inside `onError`, so it was never
  an override and never ran. It is its own method now.
- `intl` moved from 0.18 to 0.20.2, which `material_ui` requires, and a `[Color]` parameter in
  `custom_text_feild.dart` (a type used as a parameter name) became `[Color? color]`.
- The default counter test tapped a counter this app does not have, so it could never pass. It is replaced by a
  widget test that opens the app on a phone-sized surface with the Hive box opened in a temporary directory.
- `win32` is pinned to 5.15.0 in `dependency_overrides`: the 3.1.3 that `path_provider_windows` pulls in
  through `hive_flutter` uses `UnmodifiableUint8ListView`, which this Dart SDK removed, and the Android build
  compiles the Dart code, so the APK step failed on a Windows-only package.
- Android was on the 2022 Gradle setup, which current Flutter refuses to build, so the APK step would have
  failed. Moved to Gradle 9.5.0 / AGP 9.3.1 / Kotlin 2.4.20 with the same applicationId and namespace.
- MIT LICENSE, the CI workflow and a `.gitignore`.

Known issues: the search screen is a route of its own with no state, so a query is not kept when you leave it;
and there is no confirmation before a note is deleted.

Not verified: the Android APK beyond what CI runs, and nothing was tested on a physical device.
