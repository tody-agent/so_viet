import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:so_viet/l10n/app_localizations.dart';
import 'package:so_viet/data/models/khach_hang.dart';
import 'package:so_viet/data/models/van_khan.dart';
import 'package:so_viet/presentation/providers/khach_hang_provider.dart';
import 'package:so_viet/presentation/providers/settings_provider.dart';
import 'package:so_viet/presentation/providers/lich_am_provider.dart';
import 'package:so_viet/presentation/screens/van_khan_detail_screen.dart';

import '../helpers/test_helpers.dart';

class FakeKhachHang extends Fake implements KhachHang {}

void main() {
  setUpAll(() {
    registerFallbackValue(FakeKhachHang());
  });

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  const testVanKhan = VanKhan(
    id: 'vk_001',
    tenBai: 'Văn khấn Rằm tháng Bảy',
    phanLoai: 'Gia Tiên',
    dipDung: ['Rằm tháng Bảy'],
    leVat: ['Hương hoa', 'Trầu cau'],
    noiDung: 'Nam mô A Di Đà Phật! Chúng con kính lạy gia chủ <tin_chu> ở <dia_chi>...',
    huongDanDoc: 'Đọc thành tâm',
    kiengKy: ['Tránh ồn ào'],
    nguonThamKhao: 'Cổ truyền',
  );

  Widget buildDetailApp({
    required Widget child,
    required MockDatabaseHelper mockDb,
    SettingsProvider? settingsProvider,
  }) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<SettingsProvider>(
          create: (_) => settingsProvider ?? SettingsProvider(),
        ),
        ChangeNotifierProvider<KhachHangProvider>(
          create: (_) => KhachHangProvider(db: mockDb),
        ),
        ChangeNotifierProvider<LichAmProvider>(
          create: (_) => LichAmProvider(),
        ),
      ],
      child: MaterialApp(
        locale: const Locale('vi'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: child,
      ),
    );
  }

  group('VanKhanDetailScreen Quick Devotee Creation', () {
    testWidgets('shows warning and Quick Create button when devotee list is empty', (tester) async {
      final mockDb = createMockDb();
      when(() => mockDb.getAllKhachHang(searchKeyword: any(named: 'searchKeyword')))
          .thenAnswer((_) async => <KhachHang>[]);

      await tester.pumpWidget(
        buildDetailApp(
          child: const VanKhanDetailScreen(vanKhan: testVanKhan),
          mockDb: mockDb,
        ),
      );
      await tester.pumpAndSettle();

      // Tap on the selector card to expand it
      await tester.tap(find.byType(ListTile).first);
      await tester.pumpAndSettle();

      // Should show the warning text
      expect(find.textContaining('Chưa có gia chủ trong danh sách'), findsOneWidget);

      // Should show the Quick Create Devotee button
      expect(find.text('Tạo nhanh gia chủ'), findsOneWidget);
    });

    testWidgets('clicking Quick Create opens BottomSheet and successfully creates devotee', (tester) async {
      final mockDb = createMockDb();
      // Initially empty list
      when(() => mockDb.getAllKhachHang(searchKeyword: any(named: 'searchKeyword')))
          .thenAnswer((_) async => <KhachHang>[]);
      
      // Setup insertion stub
      when(() => mockDb.insertKhachHang(any())).thenAnswer((_) async => 42);

      await tester.pumpWidget(
        buildDetailApp(
          child: const VanKhanDetailScreen(vanKhan: testVanKhan),
          mockDb: mockDb,
        ),
      );
      await tester.pumpAndSettle();

      // Expand card
      await tester.tap(find.byType(ListTile).first);
      await tester.pumpAndSettle();

      // Tap "Tạo nhanh gia chủ"
      await tester.tap(find.text('Tạo nhanh gia chủ'));
      await tester.pumpAndSettle();

      // BottomSheet should be visible with form fields
      expect(find.text('Tạo nhanh gia chủ'), findsNWidgets(2)); // Title in sheet + button text
      
      // Enter devotee data
      await tester.enterText(find.widgetWithText(TextFormField, 'Họ và tên gia chủ'), 'Nguyễn Văn Quick');
      await tester.enterText(find.widgetWithText(TextFormField, 'Địa chỉ'), 'Hà Nội');
      await tester.enterText(find.widgetWithText(TextFormField, 'Năm sinh (tùy chọn)'), '1990');
      await tester.pumpAndSettle();

      // Tap Save
      await tester.tap(find.text('Lưu'));
      await tester.pumpAndSettle();

      // BottomSheet should close, insertion was called
      verify(() => mockDb.insertKhachHang(any())).called(1);

      // Verify selected devotee updates on screen
      expect(find.text('Gia chủ: Nguyễn Văn Quick'), findsOneWidget);
      expect(find.text('Địa chỉ: Hà Nội'), findsOneWidget);
    });
  });
}
