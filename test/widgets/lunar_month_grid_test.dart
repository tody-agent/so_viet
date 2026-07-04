import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:so_viet/l10n/app_localizations.dart';
import 'package:so_viet/presentation/providers/settings_provider.dart';
import 'package:so_viet/presentation/providers/lich_cung_provider.dart';
import 'package:so_viet/presentation/widgets/lunar_month_grid.dart';
import '../helpers/test_helpers.dart';

Widget buildTestApp(Widget child, {LichCungProvider? lichCungProvider}) {
  return MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (_) => SettingsProvider()),
      ChangeNotifierProvider(create: (_) => lichCungProvider ?? (LichCungProvider(db: createMockDb())..loadUpcomingSchedules())),
    ],
    child: MaterialApp(
      locale: const Locale('vi'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: SingleChildScrollView(child: child),
      ),
    ),
  );
}

/// Generate a list of days for a calendar month view.
/// Starts from the Monday before the 1st, ends at 35 total cells (5 weeks).
List<DateTime> generateMonthDays(int year, int month) {
  final firstDay = DateTime(year, month, 1);
  // weekday: 1=Mon .. 7=Sun
  final startOffset = firstDay.weekday - 1; // days before the 1st (Mon-based)
  final startDate = firstDay.subtract(Duration(days: startOffset));

  return List.generate(35, (i) => startDate.add(Duration(days: i)));
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('LunarMonthGrid smoke tests', () {
    final testDate = DateTime(2026, 7, 15);
    final testDays = generateMonthDays(2026, 7);
    DateTime? lastSelectedDate;

    testWidgets('renders grid without crash', (tester) async {
      await tester.pumpWidget(
        buildTestApp(
          LunarMonthGrid(
            selectedDate: testDate,
            selectedNhuCau: 'all',
            days: testDays,
            onDateSelected: (d) => lastSelectedDate = d,
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 300));

      // Should find GridView widgets (weekday header + days grid)
      expect(find.byType(GridView), findsNWidgets(2));
    });

    testWidgets('shows weekday headers in Vietnamese', (tester) async {
      await tester.pumpWidget(
        buildTestApp(
          LunarMonthGrid(
            selectedDate: testDate,
            selectedNhuCau: 'all',
            days: testDays,
            onDateSelected: (_) {},
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 300));

      // Vietnamese weekday abbreviations
      expect(find.text('T2'), findsOneWidget);
      expect(find.text('T3'), findsOneWidget);
      expect(find.text('T4'), findsOneWidget);
      expect(find.text('T5'), findsOneWidget);
      expect(find.text('T6'), findsOneWidget);
      expect(find.text('T7'), findsOneWidget);
      expect(find.text('CN'), findsOneWidget);
    });

    testWidgets('renders correct number of day cells', (tester) async {
      await tester.pumpWidget(
        buildTestApp(
          LunarMonthGrid(
            selectedDate: testDate,
            selectedNhuCau: 'all',
            days: testDays,
            onDateSelected: (_) {},
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 300));

      // The days GridView should have 35 InkWell children (one per day cell)
      expect(find.byType(InkWell), findsNWidgets(35));
    });

    testWidgets('renders with a specific nhuCau filter', (tester) async {
      await tester.pumpWidget(
        buildTestApp(
          LunarMonthGrid(
            selectedDate: testDate,
            selectedNhuCau: 'te_tu',
            days: testDays,
            onDateSelected: (_) {},
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 300));

      // Should still render without crash
      expect(find.byType(GridView), findsNWidgets(2));
    });

    testWidgets('shows selected date\'s day number', (tester) async {
      await tester.pumpWidget(
        buildTestApp(
          LunarMonthGrid(
            selectedDate: testDate,
            selectedNhuCau: 'all',
            days: testDays,
            onDateSelected: (_) {},
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 300));

      // The selected date is July 15, so '15' should appear as a solar day
      expect(find.text('15'), findsWidgets);
    });

    testWidgets('does not throw exceptions during build', (tester) async {
      final errors = <FlutterErrorDetails>[];
      final originalHandler = FlutterError.onError;
      FlutterError.onError = (details) => errors.add(details);

      await tester.pumpWidget(
        buildTestApp(
          LunarMonthGrid(
            selectedDate: testDate,
            selectedNhuCau: 'all',
            days: testDays,
            onDateSelected: (_) {},
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 300));

      FlutterError.onError = originalHandler;
      expect(errors, isEmpty);
    });
  });
}
