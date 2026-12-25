import 'package:flutter_test/flutter_test.dart';
import 'package:stillme/core/theme/app_theme.dart';

void main() {
  group('AppTheme', () {
    test('light uses Material 3', () {
      expect(AppTheme.light.useMaterial3, isTrue);
    });
  });
}
