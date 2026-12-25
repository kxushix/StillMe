# Spike 0001 — Platform capabilities

- **Status:** Not started. Needs a physical iPhone, an Android phone or emulator, and an Apple Developer account.
- **Time box:** 3 working days. Stop at the time box and record what is known.
- **Output:** a filled capability table in `.claude/rules/platform.md` and a go/no-go for each product feature.

Throw away the spike code. Do not merge it into `lib/`.

## Start now (long lead time)

- [ ] **Request the Family Controls (Distribution) entitlement** from Apple for the app and for each extension. The Development entitlement works for the spike. App Store release needs the Distribution entitlement, and Apple's review can take weeks.

## Questions for iOS

Use a physical iPhone. Screen Time APIs do not behave fully in the simulator.

| # | Question | Pass criterion |
|---|---|---|
| I1 | Can the app get `FamilyControls` authorization for an individual (not a child account)? | `AuthorizationCenter.requestAuthorization(for: .individual)` succeeds. Denial is handled. |
| I2 | Can the user select apps, and can the app store the selection? | `FamilyActivitySelection` is saved and restored after the app restarts. |
| I3 | Does a shield block the selected apps, and stop at the end of the session? | `ManagedSettingsStore` shields them; `DeviceActivityMonitor.intervalDidEnd` removes the shield, also after the app is killed. |
| I4 | What can the `DeviceActivityReport` extension show? Can Flutter show any of it? | Record what data is visible and what can reach the app (expected: nothing beyond derived signals). |
| I5 | How does the Flutter app talk to the extensions? | A Pigeon API plus an App Group works for the selection and the session state. |
| I6 | What happens when the user revokes Screen Time access in Settings? | The app detects it on resume. The shield behavior is recorded. |

## Questions for Android

| # | Question | Pass criterion |
|---|---|---|
| A1 | Can the app read per-app foreground time for a day? | `UsageStatsManager.queryEvents` gives correct minutes, compared with the system Digital Wellbeing screen. |
| A2 | How does the app detect that `PACKAGE_USAGE_STATS` was granted or revoked? | `AppOpsManager` check on resume works. |
| A3 | Which blocking method passes Play policy and works reliably? | Compare an overlay with a foreground service against an AccessibilityService. Record latency, battery use, and survival after reboot and after a force-stop. |
| A4 | What do OEM battery savers (Samsung, Xiaomi) do to the blocking service? | Record the behavior on at least one OEM device, if one is available. |
| A5 | Can the app list installed apps without `QUERY_ALL_PACKAGES`? | A `<queries>` launcher intent filter returns the user's launchable apps. |

## Result

Fill this in when the spike is done:

| Feature | Android | iOS | Notes |
|---|---|---|---|
| Per-app usage time in Flutter UI | | | |
| Usage history and insights | | | |
| Block selected apps during a focus session | | | |
| Scheduled blocking | | | |
| Detect permission revocation | | | |
| Survive reboot and process death | | | |

## Before the spike can run

- [ ] Fix the Android build: upgrade the Gradle wrapper from 9.0.0 to 9.3.1 or newer.
- [ ] Connect an iPhone with Developer Mode on, by cable.
- [ ] Create an Android emulator (API 34 or newer), or connect an Android phone.
