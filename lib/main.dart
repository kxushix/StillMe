import 'package:go_router/go_router.dart';
import 'package:stillme/app/app.dart';
import 'package:stillme/app/bootstrap.dart';
import 'package:stillme/app/di/injection.dart';

Future<void> main() async {
  // Composition root: the only place, with lib/app/di, that reads getIt.
  await bootstrap(() => App(router: getIt<GoRouter>()));
}
