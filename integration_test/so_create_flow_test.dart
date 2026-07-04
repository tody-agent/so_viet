import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:provider/provider.dart';
import 'package:so_viet/data/local/database_helper.dart';
import 'package:so_viet/data/models/khach_hang.dart';
import 'package:so_viet/presentation/providers/khach_hang_provider.dart';
import 'package:so_viet/presentation/providers/lich_am_provider.dart';
import 'package:so_viet/presentation/screens/so_create_screen.dart';
import 'package:so_viet/presentation/screens/main_navigation.dart';
import '../test/helpers/mock_shared_preferences.dart';
import 'helpers/test_app.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('SoCreateScreen Dropdown Integration Test', () {
    setUp(() async {
      setupMockSharedPreferences(onboardingCompleted: true);
      // Clear the local SQLite database before each test run to ensure a clean state
      final db = DatabaseHelper.instance;
      final d = await db.database;
      await d.delete('khach_hang');
      await d.delete('thanh_vien');
    });

    testWidgets('Verify dropdown selection does not crash when rebuilding with new provider list', (tester) async {
      // 1. Pump the full app
      await pumpTestApp(tester);
      await tester.pump(const Duration(seconds: 1));

      // 2. Add a test customer to provider database
      final provider = tester.element(find.byType(MainNavigation)).read<KhachHangProvider>();
      
      final customer = KhachHang(
        hoTenChu: 'Nguyễn Văn A',
        diaChi: 'Hà Nội',
        namSinhChu: '1980',
        tuoi: '46',
      );

      final savedCustomer = await provider.add(customer);
      await provider.loadAll();
      await tester.pump(const Duration(seconds: 1));

      // Switch tab to "Tạo sớ" (Lập sớ khấn) - index 2
      final lichAm = tester.element(find.byType(MainNavigation)).read<LichAmProvider>();
      lichAm.setTabIndex(2);
      
      // Allow transition to complete
      for (int i = 0; i < 5; i++) {
        await tester.pump(const Duration(milliseconds: 200));
      }

      // Verify customer is in the list
      expect(provider.list.any((c) => c.id == savedCustomer!.id), isTrue);

      // Find the dropdown button
      final dropdownFinder = find.byType(DropdownButtonFormField<KhachHang>);
      expect(dropdownFinder, findsOneWidget);

      // Tap to open the dropdown
      await tester.tap(dropdownFinder);
      await tester.pump(const Duration(seconds: 1));

      // Select the customer Nguyễn Văn A
      final itemFinder = find.textContaining('Nguyễn Văn A').last;
      await tester.tap(itemFinder);
      await tester.pump(const Duration(seconds: 1));

      // Verify customer is selected
      expect(provider.selectedKhach?.id, equals(savedCustomer!.id));

      // 3. Simulate database reload/refresh (updates provider with new object instances of same ID)
      await provider.loadAll();
      await tester.pump(const Duration(seconds: 1));

      // If the equality check was working correctly, the dropdown should not crash upon rebuild.
      // Let's assert that we can still find the dropdown and it hasn't crashed.
      expect(find.byType(SoCreateScreen), findsOneWidget);
      expect(find.byType(DropdownButtonFormField<KhachHang>), findsOneWidget);
    });
  });
}
