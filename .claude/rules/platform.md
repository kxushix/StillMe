---
paths:
  - "android/**"
  - "ios/**"
  - "lib/**/datasources/**"
  - "pigeons/**"
---

# Platform Capability Rules (Android and iOS)

Usage tracking and app blocking are OS features, not Flutter features.
The two platforms give very different capabilities. Design for each platform separately.

## 1. Known platform facts

Verify these facts again in a spike before you design a feature on them. Apple and Google change them often.

### iOS (Screen Time APIs: FamilyControls, DeviceActivity, ManagedSettings)
- The Family Controls entitlement is necessary. Apple must approve the Distribution entitlement before App Store release. Each app extension also needs the entitlement in its provisioning profile.
- Blocking (shields) and usage monitoring run in Swift app extensions: `DeviceActivityMonitor`, `ShieldConfiguration`, `ShieldAction`, `DeviceActivityReport`.
- The user selects apps through `FamilyActivityPicker`. The app gets opaque tokens, not bundle IDs or app names.
- Usage data shown in a `DeviceActivityReport` extension cannot leave the extension sandbox. The Flutter side cannot read per-app usage minutes.
- Consequence: on iOS, usage history and insights screens are native SwiftUI views from the report extension, not Flutter widgets that read a Dart repository.

### Android
- Usage data needs `PACKAGE_USAGE_STATS`. The user must turn it on in system settings (special app access). It is not a runtime permission dialog.
- Blocking needs an AccessibilityService or an overlay with a foreground service. Each has background-execution and battery restrictions.
- Google Play requires a declaration and a prominent-disclosure video for AccessibilityService use by apps that are not accessibility tools. Undeclared use can cause app suspension.
- Do not use `QUERY_ALL_PACKAGES` without a Play policy reason.

## 2. Rules

- Before you design a feature, write down for each platform: what is possible, what permission or entitlement it needs, and what the fallback is.
- Do not promise the same feature on both platforms. A domain contract can say "not supported on this platform" with a typed result.
- Model capability state explicitly: `available`, `notGranted`, `denied`, `revoked`, `unsupported`. Check it again when the app resumes. Permissions can be revoked at any time.
- Use Pigeon for all calls to native code. Never write a `MethodChannel` or `EventChannel` by hand.
  - One definition file per API in `pigeons/`, for example `pigeons/backup_exclusion.dart`.
  - Dart output goes next to the Dart code that uses it, as `*.g.dart`. Swift output goes in `ios/Runner/` as `*.g.swift`. Kotlin output goes in `android/app/src/main/kotlin/...` as `*.g.kt`.
  - A new Swift file must be added to the Runner target in Xcode, or the build fails.
  - Generate again after every change: `fvm dart run pigeon --input pigeons/<file>.dart`. Commit the output.
  - Native implementations validate their inputs. Example: `BackupExclusionApi.swift` accepts only paths inside Application Support.
  - Mock the generated Dart API class with mocktail in tests.
- Only data sources in the data layer call platform channels. Blocs and widgets never call them.
- Validate every value that comes from native code. Map native errors to typed failures.
- Native code (Kotlin, Swift) follows the same quality bar as Dart: small classes, no silent catch, unit tests where practical.
- Plan for process death, device reboot and OS-killed services. Blocking state must survive a restart, or the app must tell the user that it stopped.
- Blocking must support user agency. The user must always be able to stop a session or remove a restriction.

## 3. Review checklist

- [ ] Platform facts verified for the current OS versions.
- [ ] Per-platform capability table written.
- [ ] Capability state handled, including revocation on resume.
- [ ] Store policy (App Store entitlement, Play declaration) checked.
- [ ] Fallback behavior defined and tested.
