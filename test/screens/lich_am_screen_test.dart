import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:so_viet/l10n/app_localizations.dart';
import 'package:so_viet/presentation/screens/lich_am_screen.dart';
import 'package:so_viet/presentation/providers/lich_am_provider.dart';
import 'package:so_viet/presentation/providers/settings_provider.dart';
import 'package:so_viet/presentation/providers/lich_cung_provider.dart';
import '../helpers/test_helpers.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  Widget buildTestApp(Widget child, {
    LichAmProvider? lichAmProvider,
    SettingsProvider? settingsProvider,
    LichCungProvider? lichCungProvider,
  }) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => settingsProvider ?? (SettingsProvider()..load())),
        ChangeNotifierProvider(create: (_) => lichAmProvider ?? LichAmProvider()),
        ChangeNotifierProvider(create: (_) => lichCungProvider ?? (LichCungProvider(db: createMockDb())..loadUpcomingSchedules())),
      ],
      child: MaterialApp(
        locale: const Locale('vi'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: child,
      ),
    );
  }

  group('LichAmScreen smoke tests', () {
    testWidgets('renders without crash', (tester) async {
      await tester.pumpWidget(buildTestApp(const LichAmScreen()));
      await tester.pumpAndSettle();

      expect(find.byType(LichAmScreen), findsOneWidget);
    });

    testWidgets('shows month navigation buttons', (tester) async {
      await tester.pumpWidget(buildTestApp(const LichAmScreen()));
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.chevron_left), findsAtLeastNWidgets(1));
      expect(find.byIcon(Icons.chevron_right), findsAtLeastNWidgets(1));
    });

    testWidgets('displays date info', (tester) async {
      await tester.pumpWidget(buildTestApp(const LichAmScreen()));
      await tester.pumpAndSettle();

      // Check for lunar year representation like "Năm"
      expect(find.textContaining('Năm'), findsAtLeastNWidgets(1));
    });
  });
}
