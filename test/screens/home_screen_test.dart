import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:mocktail/mocktail.dart';

import 'package:so_viet/l10n/app_localizations.dart';
import 'package:so_viet/presentation/screens/home_screen.dart';
import 'package:so_viet/presentation/providers/lich_am_provider.dart';
import 'package:so_viet/presentation/providers/settings_provider.dart';
import 'package:so_viet/presentation/providers/lich_cung_provider.dart';
import 'package:so_viet/presentation/providers/event_provider.dart';
import 'package:so_viet/data/local/database_helper.dart';
import '../helpers/test_helpers.dart';

void main() {
  late MockDatabaseHelper mockDb;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    mockDb = createMockDb();
  });

  Widget buildTestApp(Widget child, {
    LichAmProvider? lichAmProvider,
    SettingsProvider? settingsProvider,
    LichCungProvider? lichCungProvider,
    EventProvider? eventProvider,
  }) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => settingsProvider ?? (SettingsProvider()..load())),
        ChangeNotifierProvider(create: (_) => lichAmProvider ?? LichAmProvider()),
        ChangeNotifierProvider(create: (_) => lichCungProvider ?? LichCungProvider(db: mockDb)..loadUpcomingSchedules()),
        ChangeNotifierProvider(create: (_) => eventProvider ?? (EventProvider(db: mockDb)..loadAllEvents())),
      ],
      child: MaterialApp(
        locale: const Locale('vi'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: child,
      ),
    );
  }

  group('HomeScreen smoke tests', () {
    testWidgets('renders without crash', (tester) async {
      await tester.pumpWidget(buildTestApp(const HomeScreen()));
      await tester.pumpAndSettle();

      expect(find.byType(HomeScreen), findsOneWidget);
    });

    testWidgets('shows Lunar Card and title', (tester) async {
      await tester.pumpWidget(buildTestApp(const HomeScreen()));
      await tester.pumpAndSettle();

      expect(find.text('VĂN KHẤN VŨ MINH'), findsOneWidget);
      // check lunar day representation
      expect(find.textContaining('Ngày'), findsAtLeastNWidgets(1));
    });

    testWidgets('contains quick actions', (tester) async {
      await tester.pumpWidget(buildTestApp(const HomeScreen()));
      await tester.pumpAndSettle();

      expect(find.text('Soạn Sớ'), findsAtLeastNWidgets(1));
      expect(find.text('Văn Khấn'), findsAtLeastNWidgets(1));
      expect(find.text('Nghi Lễ'), findsAtLeastNWidgets(1));
    });

    testWidgets('shows popular liturgies list', (tester) async {
      await tester.pumpWidget(buildTestApp(const HomeScreen()));
      await tester.pumpAndSettle();

      // Popular section title
      expect(find.textContaining('Bài Văn Khấn Phổ Biến'), findsOneWidget);
    });
  });
}
