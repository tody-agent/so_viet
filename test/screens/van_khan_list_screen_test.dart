import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:so_viet/l10n/app_localizations.dart';
import 'package:so_viet/presentation/providers/settings_provider.dart';
import 'package:so_viet/presentation/providers/van_khan_provider.dart';
import 'package:so_viet/presentation/screens/van_khan_list_screen.dart';

import '../helpers/test_helpers.dart';

Widget buildTestApp(Widget child) {
  final mockDb = createMockDb();
  return MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (_) => SettingsProvider()),
      ChangeNotifierProvider(create: (_) => VanKhanProvider(db: mockDb)),
    ],
    child: MaterialApp(
      locale: const Locale('vi'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: child,
    ),
  );
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('VanKhanListScreen smoke tests', () {
    testWidgets('renders without crash', (tester) async {
      await tester.pumpWidget(buildTestApp(const VanKhanListScreen()));
      await tester.pumpAndSettle();

      expect(find.byType(Scaffold), findsOneWidget);
    });



    testWidgets('contains a search TextField', (tester) async {
      await tester.pumpWidget(buildTestApp(const VanKhanListScreen()));
      await tester.pumpAndSettle();

      expect(find.byType(TextField), findsOneWidget);
    });

    testWidgets('shows search icon', (tester) async {
      await tester.pumpWidget(buildTestApp(const VanKhanListScreen()));
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.search), findsOneWidget);
    });

    testWidgets('renders list items from data', (tester) async {
      await tester.pumpWidget(buildTestApp(const VanKhanListScreen()));
      await tester.pumpAndSettle();

      // The list should have at least one Card (from the static VanKhanData)
      expect(find.byType(Card), findsWidgets);
    });

    testWidgets('shows filter chips', (tester) async {
      await tester.pumpWidget(buildTestApp(const VanKhanListScreen()));
      await tester.pumpAndSettle();

      // There's a "Tất cả" filter chip plus category chips
      expect(find.byType(FilterChip), findsWidgets);
    });

    testWidgets('does not throw exceptions during build', (tester) async {
      final errors = <FlutterErrorDetails>[];
      final originalHandler = FlutterError.onError;
      FlutterError.onError = (details) => errors.add(details);

      await tester.pumpWidget(buildTestApp(const VanKhanListScreen()));
      await tester.pumpAndSettle();

      FlutterError.onError = originalHandler;
      expect(errors, isEmpty);
    });
  });
}
