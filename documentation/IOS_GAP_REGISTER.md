# MINDVERSE — iOS Evidence-Based Gap Register

**Audit date:** 2026-11-24  
**Scope:** iOS/iPadOS project configuration, privacy compliance, build/signing readiness, App Store assets, and submission prerequisites.  
**Classification:** Confirmed = verified by repository inspection or command output; Ready = code/configuration complete but not yet executed on Apple tooling; Blocked = requires macOS, an Apple Developer account, or Apple-side action.

**Overall disposition:** **CODE-READY, PLATFORM-BLOCKED.** The iOS project is configured, documented, and covered by an unsigned-build CI job. It cannot be built, signed, tested on a simulator/device, or submitted from Windows. All remaining P0 items require macOS + Apple Developer credentials.

## Prioritized Gaps

| ID | Priority / status | Evidence and impact | Acceptance / remediation |
|---|---|---|---|
| IOS-001 | P0 — **Blocked (environment)** | This workstation runs Windows; `flutter build -h` lists only `apk` and `appbundle` (no `ios`/`ipa`), and Xcode is unavailable. No iOS build, archive, or IPA has been produced. | On macOS with Xcode 15+: run `flutter build ios --release --no-codesign`, then `flutter build ipa --release`. Record command output and artefact paths. |
| IOS-002 | P0 — **Blocked (credentials)** | `ios/Runner.xcodeproj/project.pbxproj` has automatic signing but no `DEVELOPMENT_TEAM`. No Apple Distribution certificate or App Store provisioning profile exists locally. | Enroll in the Apple Developer Program, select the Team in Xcode, and let Xcode manage signing. Do not commit team-specific `ExportOptions.plist`. |
| IOS-003 | P0 — **Ready** | Bundle identifier is consistently `com.mindverse.app`; display name `MINDVERSE`; deployment target 15.0; device family `1,2` (iPhone + iPad). The App ID is not yet registered in the developer portal. | Register `com.mindverse.app` in Certificates, Identifiers & Profiles; create the App Store Connect record with the same bundle ID. |
| IOS-004 | P0 — **Ready** | `ios/Runner/PrivacyInfo.xcprivacy` declares no tracking, no collected data, and the UserDefaults reason `CA92.1`. It is now a member of the Runner target and is copied by the Resources build phase. `shared_preferences_foundation` is the only protected-API plugin; `path_provider_foundation` uses non-protected path APIs. | After the first macOS build, open Xcode's privacy report and confirm the manifest is embedded at the app bundle root. Re-audit if a plugin using file timestamps, disk space, or active keyboards is added. |
| IOS-005 | P1 — **Ready** | `Info.plist` now sets `ITSAppUsesNonExemptEncryption=false`, `LSApplicationCategoryType=public.app-category.puzzle-games`, portrait/landscape orientations for iPhone and iPad, and version values from `FLUTTER_BUILD_NAME`/`FLUTTER_BUILD_NUMBER` (`1.0.0`/`1`). | Keep the version in `pubspec.yaml` as the single source of truth. Complete the export-compliance question in App Store Connect using the same answer. |
| IOS-006 | P1 — **Ready, unexecuted** | `.github/workflows/ci.yml` has a `macos-latest` job that enables Swift Package Manager and runs `flutter build ios --release --no-codesign`. The job has not run because the working tree is uncommitted. | Commit/push when the user approves, confirm the `ios-build` job passes, and keep it as the iOS merge gate. |
| IOS-007 | P1 — **Ready** | `ios/ExportOptions.plist.example` documents the App Store Connect export method; the real `ios/ExportOptions.plist` is gitignored. | Copy the example to `ios/ExportOptions.plist`, set `teamID`, and build the IPA with `--export-options-plist`. |
| IOS-008 | P1 — **Pending assets** | App Store screenshots are absent. Because `TARGETED_DEVICE_FAMILY = "1,2"`, iPad screenshots are mandatory. Required sizes: iPhone 6.9" 1320×2868, iPhone 6.5" 1242×2688, iPad 13" 2064×2752, iPad 12.9" 2048×2732. | Capture at least three screens per required device class from a simulator/device (hub, gameplay, level select/daily challenge) and upload them in App Store Connect. |
| IOS-009 | P1 — **Pending validation** | No iOS simulator, iPhone, or iPad run exists. The Flutter UI is responsive and the Android accessibility suite passes, but iPad layout, safe areas, rotation, and text scaling are unverified on iOS. | Run on an iPhone and iPad simulator at default and 1.5× text scale; verify the hub, level select, all seven games, settings, and reset flow. |
| IOS-010 | P1 — **Pending submission** | App Store Connect submission is not started: no app record, App Privacy answers, age rating, or TestFlight build. | Create the record, declare **No Data Collected**, set age rating **13+**, confirm **no in-app purchases**, upload the build, and complete TestFlight review. |
| IOS-011 | P2 — **Ready, needs republish** | The privacy policy documents are now consistent (no IAP, 13+ audience, Apple App Privacy). The live GitHub Pages `privacy.html` still contains the older IAP text because the updated file is uncommitted. | Commit/push `privacy.html` and re-verify `https://masum79cse.github.io/MINDVERSES/privacy.html` before submission. |
| IOS-012 | P2 — **Ready** | The app has no StoreKit/Billing dependency and no paid content; the App Store listing and privacy policy now state that no in-app purchases are offered. | Do not add IAP metadata. If purchases are added later, implement StoreKit, update the privacy manifest/policy, and add the App Store IAP declaration. |
| IOS-013 | P2 — **Pending TestFlight** | No TestFlight internal/external test has run. Crash-free launch, offline persistence, and daily-challenge behaviour are unverified on iOS. | Run internal TestFlight on at least one iPhone and one iPad; record launch, gameplay, persistence, rotation, and offline results. |
| IOS-014 | P3 — **N/A** | No watchOS, tvOS, visionOS, widgets, extensions, or App Clips are present. Only the Runner and RunnerTests targets are configured. | Revisit only if new targets are added; each new target needs its own privacy manifest review. |

## Verification Already Completed (2026-11-24)

- `flutter analyze` → **No issues found!**
- `flutter test --timeout 60s` → **198 passed, 0 failed**
- Accessibility suite → **6/6 passed**, including 320 px width at 1.5× text
- Android release APK and Play AAB → signed by `CN=MINDVERSE Upload Key`, SHA-256 `7fd7d153da9ea015f98e204e7cc28d85c3f96c53bd5463c0b86ed4350eef4933`
- 16 KB alignment → `zipalign -c -P 16 -v 4 app-release.apk` → **Verification successful**
- iOS launcher icons → 19 manifest entries, all files present, 1024×1024 icon has no alpha channel
- iOS privacy manifest → present, bundled in Runner Resources, `NSPrivacyTracking=false`, empty collected-data list, UserDefaults reason `CA92.1`
- iOS project → SPM integration (no Podfile), `com.mindverse.app`, iOS 15.0 minimum, iPhone + iPad, App Store export template and macOS CI job added

## Reproduction Commands (macOS)

```bash
flutter config --enable-swift-package-manager
flutter pub get
flutter analyze
flutter test
flutter build ios --release --no-codesign
cp ios/ExportOptions.plist.example ios/ExportOptions.plist
# edit teamID in ios/ExportOptions.plist
flutter build ipa --release --export-options-plist=ios/ExportOptions.plist
```

## Notes

- `ios/Flutter/ephemeral/` and generated SPM packages are build outputs; do not commit them.
- `ios/ExportOptions.plist` and all signing material must stay out of version control.
- The Windows Application Control block on `impellerc.exe` affects local debug device runs; it does not affect the verified release APK.
