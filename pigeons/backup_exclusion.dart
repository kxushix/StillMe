import 'package:pigeon/pigeon.dart';

/// Native API that keeps a folder out of device backups.
///
/// iOS only. On Android the manifest excludes all app data from backups,
/// so no native call is needed there.
///
/// Generate the code again after a change:
/// `fvm dart run pigeon --input pigeons/backup_exclusion.dart`
@ConfigurePigeon(
  PigeonOptions(
    dartOut: 'lib/core/storage/backup_exclusion.g.dart',
    swiftOut: 'ios/Runner/BackupExclusion.g.swift',
    dartPackageName: 'stillme',
  ),
)
@HostApi()
abstract class BackupExclusionHostApi {
  /// Marks the folder at [path] as excluded from iCloud and device backups.
  ///
  /// The folder must be inside the app's Application Support directory.
  void excludeFromBackup(String path);
}
