import 'package:go_router/go_router.dart';
import 'package:stillme/app/router/route_names.dart';
import 'package:stillme/features/home/presentation/pages/home_page.dart';

GoRouter createAppRouter() {
  return GoRouter(
    initialLocation: RoutePaths.home,
    routes: [
      GoRoute(
        path: RoutePaths.home,
        name: RouteNames.home,
        builder: (context, state) => const HomePage(),
      ),
    ],
  );
}
