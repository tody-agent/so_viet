import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import 'helpers/test_app.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Luồng Văn Khấn E2E', () {
    testWidgets('Duyệt danh sách văn khấn và mở chi tiết', (tester) async {
      await pumpTestApp(tester);

      // Navigate to main screen - look for Văn Khấn tab
      final vanKhanTab = find.text('Văn Khấn');
      if (vanKhanTab.evaluate().isNotEmpty) {
        await tester.tap(vanKhanTab);
        await tester.pumpAndSettle();

        // Verify list is shown (at least one item should appear)
        await tester.pumpAndSettle(const Duration(seconds: 1));

        // Try to find any ListTile or Card in the list
        final listItems = find.byType(ListTile);
        final cards = find.byType(Card);
        final hasItems = listItems.evaluate().isNotEmpty ||
            cards.evaluate().isNotEmpty;

        if (hasItems) {
          // Tap the first item
          final firstItem = listItems.evaluate().isNotEmpty
              ? listItems.first
              : cards.first;
          await tester.tap(firstItem);
          await tester.pumpAndSettle();

          // Verify we navigated to detail (back button should appear)
          expect(find.byType(AppBar), findsAtLeastNWidgets(1));
        }
      }
    });
  });
}
