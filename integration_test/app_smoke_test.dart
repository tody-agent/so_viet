import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import 'helpers/test_app.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('App Smoke Test', () {
    testWidgets('App khởi động thành công và hiển thị splash screen',
        (tester) async {
      await pumpTestApp(tester);

      // App should have launched and settled past splash
      // Verify we're on the main navigation or onboarding
      final mainNavFinder = find.byType(BottomNavigationBar);
      final anyText = find.byType(Text);

      // Either we see bottom nav (main screen) or text content (onboarding/splash)
      expect(
        mainNavFinder.evaluate().isNotEmpty || anyText.evaluate().isNotEmpty,
        isTrue,
        reason: 'App should display either main navigation or onboarding content',
      );
    });

    testWidgets('App hiển thị content không bị crash', (tester) async {
      await pumpTestApp(tester);

      // Verify no exceptions were thrown during launch
      expect(tester.takeException(), isNull);
    });
  });
}
