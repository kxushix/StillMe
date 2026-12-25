import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:stillme/core/storage/database_directory.dart';

part 'app_database.g.dart';

/// The app's single SQLite database.
///
/// Feature tables are added here when a feature needs them. Every schema
/// change increases [schemaVersion] and needs a migration and a migration
/// test (`docs/decisions/0001-local-storage.md`).
@DriftDatabase()
class AppDatabase extends _$AppDatabase {
  /// Opens the database file. Pass [executor] in tests, for example
  /// `NativeDatabase.memory()`.
  new([QueryExecutor? executor]) : super(executor ?? _open());

  @override
  int get schemaVersion => 1;

  static QueryExecutor _open() => driftDatabase(
    name: 'still_me',
    native: const DriftNativeOptions(
      databaseDirectory: prepareDatabaseDirectory,
    ),
  );
}
