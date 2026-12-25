import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stillme/core/common/l10n/l10n.dart';
import 'package:stillme/core/theme/app_theme.dart';

class App extends StatelessWidget {
  const new({required this.router, super.key});

  final GoRouter router;

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      theme: AppTheme.light,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      routerConfig: router,
    );
  }
}
