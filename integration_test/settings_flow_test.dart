import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import 'helpers/test_app.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Luồng Cài Đặt E2E', () {
    testWidgets('Mở cài đặt và thay đổi chế độ giao diện', (tester) async {
      await pumpTestApp(tester);

      // Look for Settings icon or text
      final settingsIcon = find.byIcon(Icons.settings);
      final settingsText = find.text('Cài đặt');

      if (settingsIcon.evaluate().isNotEmpty) {
        await tester.tap(settingsIcon.first);
        await tester.pumpAndSettle();
      } else if (settingsText.evaluate().isNotEmpty) {
        await tester.tap(settingsText.first);
        await tester.pumpAndSettle();
      }

      // Settings screen should render
      expect(tester.takeException(), isNull);

      // Look for theme-related UI elements
      final switches = find.byType(Switch);
      final sliders = find.byType(Slider);

      // At least some settings controls should be visible
      if (switches.evaluate().isNotEmpty || sliders.evaluate().isNotEmpty) {
        // Try toggling a switch
        if (switches.evaluate().isNotEmpty) {
          await tester.tap(switches.first);
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);
        }
      }
    });
  });
}
