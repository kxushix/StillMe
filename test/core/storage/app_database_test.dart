import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';
import 'package:stillme/core/storage/app_database.dart';
import 'package:stillme/core/storage/database_directory.dart';

class _FakePathProvider extends PathProviderPlatform
    with MockPlatformInterfaceMixin {
  new(this.root);

  final Directory root;

  @override
  Future<String?> getApplicationSupportPath() async => root.path;

  @override
  Future<String?> getTemporaryPath() async => root.path;
}

void main() {
  group('AppDatabase', () {
    test('starts at schema version 1', () async {
      final database = AppDatabase(NativeDatabase.memory());
      addTearDown(database.close);

      expect(database.schemaVersion, 1);
    });

    test('runs a query on an in-memory database', () async {
      final database = AppDatabase(NativeDatabase.memory());
      addTearDown(database.close);

      final row = await database.customSelect('SELECT 1 AS one').getSingle();

      expect(row.read<int>('one'), 1);
    });

    test('by default, stores the file in the database folder '
        'of Application Support', () async {
      final root = await Directory.systemTemp.createTemp('stillme_app_db');
      addTearDown(() => root.delete(recursive: true));
      PathProviderPlatform.instance = _FakePathProvider(root);

      final database = AppDatabase();
      await database.customSelect('SELECT 1').get();
      await database.close();

      final file = File('${root.path}/$databaseFolderName/still_me.sqlite');
      expect(file.existsSync(), isTrue);
    });
  });
}
