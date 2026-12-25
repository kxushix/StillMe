import 'package:flutter_test/flutter_test.dart';
import 'package:stillme/features/home/presentation/pages/home_page.dart';

import '../../../../helpers/helpers.dart';

void main() {
  group('HomePage', () {
    testWidgets('renders app bar title', (tester) async {
      await tester.pumpApp(const HomePage());
      expect(find.text('Home'), findsOneWidget);
    });
  });
}
