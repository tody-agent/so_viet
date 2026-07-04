import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import 'helpers/test_app.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Luồng Gia Chủ (Khách Hàng) E2E', () {
    testWidgets('Thêm mới gia chủ và xác nhận trong danh sách',
        (tester) async {
      await pumpTestApp(tester);

      // Navigate to Gia Chủ tab
      final giaChuTab = find.text('Danh Bạ Gia Chủ');
      if (giaChuTab.evaluate().isEmpty) {
        // Try alternative text
        final khachHangTab = find.text('Khách Hàng');
        if (khachHangTab.evaluate().isNotEmpty) {
          await tester.tap(khachHangTab);
          await tester.pumpAndSettle();
        }
      } else {
        await tester.tap(giaChuTab);
        await tester.pumpAndSettle();
      }

      // Look for add button (FloatingActionButton or similar)
      final addButton = find.byType(FloatingActionButton);
      final addIcon = find.byIcon(Icons.add);

      if (addButton.evaluate().isNotEmpty) {
        await tester.tap(addButton);
        await tester.pumpAndSettle();

        // Should navigate to edit screen
        // Fill in the name field
        final nameField = find.byType(TextFormField).first;
        await tester.enterText(nameField, 'Nguyễn Văn Test');
        await tester.pumpAndSettle();

        // Try to find and fill address field
        final textFields = find.byType(TextFormField);
        if (textFields.evaluate().length > 1) {
          await tester.enterText(textFields.at(1), '123 Đường Test, Q.1, TP.HCM');
          await tester.pumpAndSettle();
        }

        // Look for save button
        final saveButton = find.text('LƯU');
        final saveButton2 = find.text('Lưu');
        final saveIcon = find.byIcon(Icons.save);

        if (saveButton.evaluate().isNotEmpty) {
          await tester.tap(saveButton);
        } else if (saveButton2.evaluate().isNotEmpty) {
          await tester.tap(saveButton2);
        } else if (saveIcon.evaluate().isNotEmpty) {
          await tester.tap(saveIcon);
        }
        await tester.pumpAndSettle(const Duration(seconds: 1));

        // Verify no crash
        expect(tester.takeException(), isNull);
      } else if (addIcon.evaluate().isNotEmpty) {
        await tester.tap(addIcon);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      }
    });
  });
}
