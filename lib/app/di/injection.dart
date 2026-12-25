import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:stillme/app/router/app_router.dart';
import 'package:stillme/core/storage/app_database.dart';

/// Read only in the composition root (`main.dart` and this file).
/// Widgets and blocs get their dependencies through constructors.
final GetIt getIt = GetIt.instance;

/// Registers all app dependencies. Call once, before `runApp`.
Future<void> configureDependencies() async {
  getIt
    ..registerLazySingleton<GoRouter>(createAppRouter)
    // The database file opens on the first query, not here.
    ..registerLazySingleton<AppDatabase>(
      AppDatabase.new,
      dispose: (database) => database.close(),
    )
    // Small settings only. Private usage data goes in AppDatabase.
    ..registerLazySingleton<SharedPreferencesAsync>(SharedPreferencesAsync.new);
}
