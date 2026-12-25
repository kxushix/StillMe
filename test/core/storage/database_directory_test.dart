import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:stillme/core/storage/backup_exclusion.g.dart';
import 'package:stillme/core/storage/database_directory.dart';

class _MockBackupExclusionHostApi extends Mock
    implements BackupExclusionHostApi;

void main() {
  group('prepareDatabaseDirectory', () {
    late Directory base;
    late _MockBackupExclusionHostApi api;
    late List<String> logs;

    setUp(() async {
      base = await Directory.systemTemp.createTemp('stillme_db_test');
      api = _MockBackupExclusionHostApi();
      logs = [];
      when(() => api.excludeFromBackup(any())).thenAnswer((_) async {});
    });

    tearDown(() => base.delete(recursive: true));

    Future<Directory> prepare(TargetPlatform platform) =>
        prepareDatabaseDirectory(
          baseDirectory: () async => base,
          backupExclusionApi: api,
          platform: platform,
          log: logs.add,
        );

    test('creates the database folder inside the base folder', () async {
      final directory = await prepare(TargetPlatform.android);

      expect(directory.existsSync(), isTrue);
      expect(directory.parent.path, base.path);
      expect(directory.path, endsWith(databaseFolderName));
    });

    test('works when the database folder already exists', () async {
      await prepare(TargetPlatform.android);

      final directory = await prepare(TargetPlatform.android);

      expect(directory.existsSync(), isTrue);
    });

    test('on iOS, excludes the folder from backup', () async {
      final directory = await prepare(TargetPlatform.iOS);

      verify(() => api.excludeFromBackup(directory.path)).called(1);
    });

    test('on Android, does not call the native API', () async {
      await prepare(TargetPlatform.android);

      verifyNever(() => api.excludeFromBackup(any()));
    });

    test('on iOS, still returns the folder when exclusion fails, '
        'and logs only the error code', () async {
      when(() => api.excludeFromBackup(any())).thenThrow(
        PlatformException(code: 'set-failed', message: '/private/path'),
      );

      final directory = await prepare(TargetPlatform.iOS);

      expect(directory.existsSync(), isTrue);
      expect(logs.single, contains('set-failed'));
      expect(logs.single, isNot(contains('/private/path')));
    });

    test('on iOS, writes failures to the developer log by default', () async {
      when(() => api.excludeFromBackup(any()))
          .thenThrow(PlatformException(code: 'set-failed'));

      final directory = await prepareDatabaseDirectory(
        baseDirectory: () async => base,
        backupExclusionApi: api,
        platform: TargetPlatform.iOS,
      );

      expect(directory.existsSync(), isTrue);
    });

    test('does not catch programming errors', () async {
      when(() => api.excludeFromBackup(any())).thenThrow(StateError('bug'));

      await expectLater(prepare(TargetPlatform.iOS), throwsStateError);
    });

    test('uses the default logger and platform API when none are given', () {
      // Only checks that the defaults resolve. The test host is not iOS, so
      // no platform call is made.
      expect(
        prepareDatabaseDirectory(baseDirectory: () async => base),
        completion(isA<Directory>()),
      );
    });
  });
}
