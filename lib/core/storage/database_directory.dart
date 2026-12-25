import 'dart:developer' as developer;
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:stillme/core/storage/backup_exclusion.g.dart';

const databaseFolderName = 'database';

void _developerLog(String message) => developer.log(message);

/// Returns the folder for the app database and keeps it out of backups.
///
/// See `docs/decisions/0001-local-storage.md`.
/// - Android: the manifest excludes all app data from backups and from
///   device-to-device transfer. No call is needed here.
/// - iOS: the folder gets `isExcludedFromBackup` through Pigeon. This runs
///   at every launch, so a flag that is missing is set again.
///
/// If the iOS call fails, the app still starts. Blocking the app would hurt
/// the user more than one launch with the flag missing. The failure is
/// logged and the call runs again at the next launch.
Future<Directory> prepareDatabaseDirectory({
  Future<Directory> Function() baseDirectory = getApplicationSupportDirectory,
  BackupExclusionHostApi? backupExclusionApi,
  TargetPlatform? platform,
  void Function(String message) log = _developerLog,
}) async {
  final base = await baseDirectory();
  final directory = Directory(
    '${base.path}${Platform.pathSeparator}$databaseFolderName',
  );
  await directory.create(recursive: true);

  if ((platform ?? defaultTargetPlatform) == TargetPlatform.iOS) {
    try {
      await (backupExclusionApi ?? BackupExclusionHostApi()).excludeFromBackup(
        directory.path,
      );
    } on PlatformException catch (error) {
      log('Backup exclusion failed: ${error.code}');
    }
  }
  return directory;
}
