import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:so_viet/data/local/database_helper.dart';
import 'package:so_viet/data/models/khach_hang.dart';
import 'package:so_viet/presentation/providers/khach_hang_provider.dart';
import 'package:so_viet/presentation/providers/lich_am_provider.dart';
import 'package:so_viet/presentation/providers/settings_provider.dart';
import 'package:so_viet/presentation/screens/so_create_screen.dart';
import 'package:so_viet/l10n/app_localizations.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import '../helpers/mock_shared_preferences.dart';

void main() {
  setUp(() {
    setupMockSharedPreferences(onboardingCompleted: true, uiMode: 'thayCung');
    DatabaseHelper.isTesting = true;
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  Widget buildTestableWidget(KhachHangProvider khProvider, SettingsProvider settingsProvider, LichAmProvider lichAmProvider) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<SettingsProvider>.value(value: settingsProvider),
        ChangeNotifierProvider<KhachHangProvider>.value(value: khProvider),
        ChangeNotifierProvider<LichAmProvider>.value(value: lichAmProvider),
      ],
      child: const MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: Locale('vi'),
        home: SoCreateScreen(),
      ),
    );
  }

  Future<void> safePump(WidgetTester tester, {int steps = 5}) async {
    for (int i = 0; i < steps; i++) {
      await tester.pump(const Duration(milliseconds: 200));
    }
  }

  group('SoCreateScreen Dropdown Widget Test', () {
    testWidgets('Verify dropdown selection does not crash when rebuilding with new provider list', (tester) async {
      final settingsProvider = SettingsProvider();
      final khProvider = KhachHangProvider();
      final lichAmProvider = LichAmProvider();
      
      // Clean database and prepare test data under runAsync (since sqflite FFI is a real async driver)
      KhachHang? savedCustomer;
      await tester.runAsync(() async {
        await settingsProvider.setUiMode(UiMode.thayCung);
        
        final db = DatabaseHelper.instance;
        final d = await db.database;
        await d.delete('khach_hang');
        await d.delete('thanh_vien');

        final customer = KhachHang(
          hoTenChu: 'Nguyễn Văn A',
          diaChi: 'Hà Nội',
          namSinhChu: '1980',
          tuoi: '46',
        );
        savedCustomer = await khProvider.add(customer);
        await khProvider.loadAll();
      });

      // Set viewport to mobile size to prevent rendering of live PDF preview (which runs infinite animations)
      tester.view.physicalSize = const Size(500, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      // 2. Pump the SoCreateScreen
      await tester.pumpWidget(buildTestableWidget(khProvider, settingsProvider, lichAmProvider));
      await safePump(tester, steps: 5);

      // Verify customer is in the provider list
      expect(khProvider.list.any((c) => c.id == savedCustomer!.id), isTrue);

      // Find the dropdown button
      final dropdownFinder = find.byType(DropdownButtonFormField<KhachHang>);
      expect(dropdownFinder, findsOneWidget);

      // Tap to open the dropdown
      await tester.tap(dropdownFinder);
      await safePump(tester, steps: 5);

      // Select the customer Nguyễn Văn A
      final itemFinder = find.textContaining('Nguyễn Văn A').last;
      await tester.tap(itemFinder);
      await safePump(tester, steps: 5);

      // Verify customer is selected
      expect(khProvider.selectedKhach?.id, equals(savedCustomer!.id));

      // 3. Simulate database reload/refresh (updates provider with new object instances of same ID)
      await tester.runAsync(() async {
        await khProvider.loadAll();
      });
      await safePump(tester, steps: 5);

      // If the equality check was working correctly, the dropdown should not crash upon rebuild.
      // Let's assert that we can still find the dropdown and it hasn't crashed.
      expect(find.byType(SoCreateScreen), findsOneWidget);
      expect(find.byType(DropdownButtonFormField<KhachHang>), findsOneWidget);
    });
  });
}
