import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:so_viet/l10n/app_localizations.dart';
import 'package:so_viet/presentation/widgets/birth_date_picker_widget.dart';

void main() {
  Widget buildTestable({
    String? initialNgaySinhDuong,
    String? initialNgaySinhAm,
    String? initialGioSinhAm,
    void Function(BirthDateResult)? onChanged,
  }) {
    return MaterialApp(
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en'),
        Locale('vi'),
      ],
      locale: const Locale('vi'),
      home: Scaffold(
        body: SingleChildScrollView(
          child: BirthDatePickerWidget(
            initialNgaySinhDuong: initialNgaySinhDuong,
            initialNgaySinhAm: initialNgaySinhAm,
            initialGioSinhAm: initialGioSinhAm,
            onChanged: onChanged ?? (_) {},
          ),
        ),
      ),
    );
  }

  group('BirthDatePickerWidget', () {
    testWidgets('renders in solar mode by default', (tester) async {
      await tester.pumpWidget(buildTestable());
      await tester.pumpAndSettle();

      // Should show the toggle with solar selected
      expect(find.text('Dương lịch'), findsOneWidget);
      expect(find.text('Âm lịch'), findsOneWidget);

      // Should show day/month/year inputs
      expect(find.byKey(const Key('birth_day_input')), findsOneWidget);
      expect(find.byKey(const Key('birth_month_input')), findsOneWidget);
      expect(find.byKey(const Key('birth_year_input')), findsOneWidget);
    });

    testWidgets('can switch to lunar mode', (tester) async {
      await tester.pumpWidget(buildTestable());
      await tester.pumpAndSettle();

      // Tap on "Âm lịch" toggle
      await tester.tap(find.text('Âm lịch'));
      await tester.pumpAndSettle();

      // Should still show inputs
      expect(find.byKey(const Key('birth_day_input')), findsOneWidget);
      expect(find.byKey(const Key('birth_month_input')), findsOneWidget);
      expect(find.byKey(const Key('birth_year_input')), findsOneWidget);
    });

    testWidgets('entering solar date shows converted lunar date', (tester) async {
      BirthDateResult? lastResult;
      await tester.pumpWidget(buildTestable(
        onChanged: (r) => lastResult = r,
      ));
      await tester.pumpAndSettle();

      // Enter a solar date: 02/11/1983
      await tester.enterText(find.byKey(const Key('birth_day_input')), '2');
      await tester.enterText(find.byKey(const Key('birth_month_input')), '11');
      await tester.enterText(find.byKey(const Key('birth_year_input')), '1983');
      await tester.pumpAndSettle();

      // onChanged should have been called with both dates
      expect(lastResult, isNotNull);
      expect(lastResult!.ngaySinhDuong, '1983-11-02');
      expect(lastResult!.ngaySinhAm, isNotNull);
      // The Can Chi year should be populated
      expect(lastResult!.tuoiCanChi, contains('Quý'));
      expect(lastResult!.tuoiCanChi, contains('Hợi'));
    });

    testWidgets('displays giờ sinh dropdown', (tester) async {
      await tester.pumpWidget(buildTestable());
      await tester.pumpAndSettle();

      // Should find the giờ sinh label
      expect(find.text('Giờ sinh (tùy chọn)'), findsOneWidget);
    });

    testWidgets('pre-fills from initial values', (tester) async {
      await tester.pumpWidget(buildTestable(
        initialNgaySinhDuong: '1983-11-02',
        initialNgaySinhAm: '1983-09-28',
        initialGioSinhAm: 'Tý (23h-1h)',
      ));
      await tester.pumpAndSettle();

      // Verify fields are pre-filled
      final dayField = tester.widget<TextField>(find.byKey(const Key('birth_day_input')));
      expect(dayField.controller?.text, '2');
      final monthField = tester.widget<TextField>(find.byKey(const Key('birth_month_input')));
      expect(monthField.controller?.text, '11');
      final yearField = tester.widget<TextField>(find.byKey(const Key('birth_year_input')));
      expect(yearField.controller?.text, '1983');
    });

    testWidgets('auto-focus shifts from day to month and month to year', (tester) async {
      await tester.pumpWidget(buildTestable());
      await tester.pumpAndSettle();

      final dayFinder = find.byKey(const Key('birth_day_input'));
      final monthFinder = find.byKey(const Key('birth_month_input'));
      final yearFinder = find.byKey(const Key('birth_year_input'));

      // Tap on day field to focus
      await tester.tap(dayFinder);
      await tester.pumpAndSettle();
      expect(tester.widget<TextField>(dayFinder).focusNode?.hasFocus, isTrue);

      // Enter '12' (2 digits) in Day
      await tester.enterText(dayFinder, '12');
      await tester.pumpAndSettle();

      // Month input should be auto-focused
      expect(tester.widget<TextField>(monthFinder).focusNode?.hasFocus, isTrue);

      // Enter '05' (2 digits) in Month
      await tester.enterText(monthFinder, '05');
      await tester.pumpAndSettle();

      // Year input should be auto-focused
      expect(tester.widget<TextField>(yearFinder).focusNode?.hasFocus, isTrue);
    });

    testWidgets('shows validation error when day or month is out of range', (tester) async {
      await tester.pumpWidget(buildTestable());
      await tester.pumpAndSettle();

      final dayFinder = find.byKey(const Key('birth_day_input'));
      final monthFinder = find.byKey(const Key('birth_month_input'));

      // Enter invalid day: 35
      await tester.enterText(dayFinder, '35');
      await tester.pumpAndSettle();
      expect(find.text('Ngày không hợp lệ (1-31)'), findsOneWidget);

      // Enter invalid month: 15
      await tester.enterText(monthFinder, '15');
      await tester.pumpAndSettle();
      expect(find.text('Tháng không hợp lệ (1-12)'), findsOneWidget);
    });
  });
}
