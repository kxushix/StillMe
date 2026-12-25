import 'package:material_ui/material_ui.dart';
import 'package:stillme/core/common/l10n/l10n.dart';

class const HomePage({super.key}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text(context.l10n.homeAppBarTitle)));
  }
}
