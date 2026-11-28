# MINDVERSE

**Think. Solve. Explore.**

MINDVERSE is an offline-first collection of seven brain and strategy puzzle games, built with Flutter. Progress, stars, coins, achievements, and daily challenges are stored locally on the device — no account, network connection, ads, analytics, or tracking required.

---

## Games

| Game | Levels | Focus |
|---|---:|---|
| Cube Logic | 20 | 3D spatial reasoning |
| Bridge Master | 15 | Structural engineering and budgeting |
| Maze Architect | 15 | Route planning and spatial logic |
| Gear Theory | 10 | Mechanical sequencing |
| Tiny Kingdom | 10 | Placement and adjacency strategy |
| Perspective | 10 | Visual projection |
| Memory Matrix | 10 | Pattern memory |

All 90 campaign levels are covered by a solvability sweep and per-game domain tests.

## Features

- Seven complete puzzle games with level progression, star ratings, and replays
- Transactional local persistence with migration, rollback, and idempotent rewards
- Coin economy, XP/leveling, achievements, hints, and best-score preservation
- Daily challenges with capped streak rewards
- Light, dark, and system themes
- Responsive layouts with explicit accessibility semantics
- Fully offline: no internet permission, no third-party SDKs, no data collection
- Android phone/tablet release build and iOS/iPadOS project configuration

## Tech stack

- Flutter + Dart
- Riverpod for state management
- GoRouter for navigation
- Sembast for transactional local storage
- SharedPreferences for lightweight settings
- CustomPainter-based game rendering
- Flutter Swift Package Manager integration on iOS (no CocoaPods)

## Getting started

### Prerequisites

- Flutter SDK with Dart `^3.14.0`
- Android SDK for Android builds
- macOS + Xcode 15+ for iOS builds

### Install and run

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```

### Android release

Place your upload keystore at `android/app/upload-keystore.jks`, copy `android/key.properties.example` to the gitignored `android/key.properties`, and fill in the real credentials.

```bash
flutter build apk --release
flutter build appbundle --release
```

Release tasks fail closed when signing material is missing.

### iOS release

iOS builds require macOS. See [`documentation/APP_STORE_GUIDE.md`](documentation/APP_STORE_GUIDE.md) and [`documentation/IOS_GAP_REGISTER.md`](documentation/IOS_GAP_REGISTER.md).

```bash
flutter config --enable-swift-package-manager
flutter pub get
flutter build ios --release --no-codesign
cp ios/ExportOptions.plist.example ios/ExportOptions.plist
# set teamID in ios/ExportOptions.plist
flutter build ipa --release --export-options-plist=ios/ExportOptions.plist
```

## Project structure

```text
lib/
  app/          # Application shell, routing, theme, constants
  core/         # Shared widgets, storage, services, utilities
  features/     # Seven games plus hub, profile, settings, daily challenge
  shared/       # Domain models, repositories, providers
test/
  unit/         # Domain, persistence, notifier, and solvability tests
  widget/       # Screen, navigation, accessibility, and integration tests
ios/            # Runner project, privacy manifest, assets, export template
android/        # Application module and release signing configuration
documentation/  # Requirements, design, status, gap registers, release guides
```

## Verification baseline

| Check | Result |
|---|---|
| `flutter analyze` | No issues found |
| `flutter test` | 198 passed, 0 failed |
| Accessibility suite | 6/6 passed |
| Android release APK | Signed, 16 KB aligned |
| Android Play AAB | Signed and built |
| iOS build/signing | Blocked: requires macOS + Apple Developer account |

## Documentation

- [Product requirements](documentation/PRODUCT_REQUIREMENTS.md)
- [Game design](documentation/GAME_DESIGN_DOCUMENT.md)
- [Architecture](documentation/SOFTWARE_ARCHITECTURE.md)
- [Development status](documentation/DEVELOPMENT_STATUS.md)
- [Gap register](documentation/KNOWN_ISSUES.md)
- [iOS gap register](documentation/IOS_GAP_REGISTER.md)
- [Release checklist](documentation/RELEASE_CHECKLIST.md)
- [Play Store guide](documentation/PLAY_STORE_GUIDE.md)
- [App Store guide](documentation/APP_STORE_GUIDE.md)
- [Privacy policy](documentation/PRIVACY_POLICY.md)

## Privacy

MINDVERSE does not collect or share personal data. Game progress and settings stay on the device and can be cleared with **Reset All Progress** in Settings. The hosted policy is available at [masum79cse.github.io/MINDVERSES/privacy.html](https://masum79cse.github.io/MINDVERSES/privacy.html).

## Publisher

**Mir Md. Masum**  
Email: [mirmasum@mail.com](mailto:mirmasum@mail.com)  
Instagram: [@mirmd_masum](https://instagram.com/mirmd_masum)  
Discord: `mir_masum`
