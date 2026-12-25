# 0001 — Local storage

- **Status:** Accepted (2026-12-25). All recommendations below were approved.
- **Date:** 2026-12-25

## Context

Still Me stores private data on the device:

| Data | Size | Query need |
|---|---|---|
| Focus sessions (start, end, outcome) | Grows every day | Range queries by day and week |
| Android usage aggregates per app and day | Grows every day | Range queries, totals per app |
| Block lists, goals, schedules | Small | Read all |
| Simple settings (onboarding done, theme) | Tiny | Key lookup |

On iOS, raw per-app usage stays in the Screen Time report extension (see `.claude/rules/platform.md`). The Dart database on iOS holds only sessions, goals and settings.

## Options

| | drift (SQLite) | sqflite (SQLite) | shared_preferences only | Isar / Hive |
|---|---|---|---|---|
| Typed queries | Yes, checked when code is generated | No, raw SQL strings | No | Yes |
| Migrations | Built in, with schema versions and migration tests | By hand | None | Limited |
| Reactive streams | Yes | No | No | Yes |
| Unit tests | In-memory database, no device needed | Needs `sqflite_common_ffi` | Mock | Varies |
| Code generation | Yes (`build_runner`) | No | No | Yes |
| Maintenance | Active | Active | Flutter team | Original projects not maintained; community forks |
| Fits growing time-series data | Yes | Yes | No | Yes |

## Recommendation

- **drift** for sessions, usage aggregates, goals and schedules.
- **shared_preferences** for the small settings only.
- Reject Isar and Hive: their original maintainers stopped. Do not depend on a fork for the product's core data.
- Reject sqflite: hand-written SQL and migrations are where data-corruption bugs come from. Drift catches them when code is generated, and it tests migrations.
- Cost of drift: `build_runner` code generation and a longer build. Accept it.

## Product decisions (accepted)

1. **Backups.**
   - Android `allowBackup` is on by default. iOS backs up the app container to iCloud by default.
   - Option A: allow backups. The user keeps history on a new phone, but private usage data goes to Google or Apple backups.
   - Option B: exclude the database from backups (Android `dataExtractionRules`; iOS `isExcludedFromBackup`). Better privacy, but the history is lost when the user changes phone.
   - **Accepted: B.** Explain it in the privacy screen.
   - Implemented:
     - Android: `allowBackup="false"` plus `res/xml/data_extraction_rules.xml` exclude all app data from cloud backup and device-to-device transfer.
     - iOS: `Application Support/database/` gets `isExcludedFromBackup` through the Pigeon API `BackupExclusionHostApi` at every launch (`lib/core/storage/database_directory.dart`).
     - Known gap: on iOS, `shared_preferences` (NSUserDefaults) is still backed up. That is acceptable, because it holds settings only, never usage data.
2. **Retention (accepted).** Keep usage aggregates for 12 months, then delete them. Keep focus sessions until the user deletes them. Implement this with the first usage table.
3. **Delete all my data (accepted).** One action that deletes the database and settings. It is necessary for privacy and for store review. Implement this with the first feature that stores user data.
4. **Encryption.**
   - Facts: the OS encrypts app storage at rest (iOS Data Protection; Android file-based encryption). The database is not encrypted again by the app.
   - Do not claim "encrypted" in the UI beyond that.
   - **Accepted:** no app-level encryption. Add SQLCipher only if a product requirement asks for it.

## Consequences

- `drift`, `drift_flutter`, `shared_preferences`, `path_provider`, `drift_dev` and `build_runner` are added. `AppDatabase` (`lib/core/storage/app_database.dart`) has no tables yet.
- Each database table lives in the feature's `data/datasources/`. Domain entities never reference drift types.
- Every schema change needs a migration and a migration test.
