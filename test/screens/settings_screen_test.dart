import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:so_viet/l10n/app_localizations.dart';
import 'package:so_viet/presentation/providers/settings_provider.dart';
import 'package:so_viet/presentation/screens/settings_screen.dart';

Widget buildTestApp(Widget child) {
  return MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (_) => SettingsProvider()),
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
    final binding = TestWidgetsFlutterBinding.instance;
    binding.platformDispatcher.views.first.physicalSize = const Size(1200, 2000);
    binding.platformDispatcher.views.first.devicePixelRatio = 1.0;
  });

  tearDown(() {
    final binding = TestWidgetsFlutterBinding.instance;
    binding.platformDispatcher.views.first.resetPhysicalSize();
    binding.platformDispatcher.views.first.resetDevicePixelRatio();
  });

  group('SettingsScreen smoke tests', () {
    testWidgets('renders without crash', (tester) async {
      await tester.pumpWidget(buildTestApp(const SettingsScreen()));
      await tester.pumpAndSettle();

      expect(find.byType(Scaffold), findsOneWidget);
    });

    testWidgets('shows app bar with settings title', (tester) async {
      await tester.pumpWidget(buildTestApp(const SettingsScreen()));
      await tester.pumpAndSettle();

      // The settings screen AppBar title is l10n.titleSettings = 'Cài Đặt Đàn Lễ'
      expect(find.byType(AppBar), findsOneWidget);
    });

    testWidgets('shows theme/display mode controls', (tester) async {
      await tester.pumpWidget(buildTestApp(const SettingsScreen()));
      await tester.pumpAndSettle();

      // The theme tile has a brightness icon
      expect(find.byIcon(Icons.brightness_6_rounded), findsOneWidget);
    });

    testWidgets('shows text scale slider', (tester) async {
      await tester.pumpWidget(buildTestApp(const SettingsScreen()));
      await tester.pumpAndSettle();

      // The text scale card has a Slider widget
      expect(find.byType(Slider), findsOneWidget);
    });

    testWidgets('shows text fields icon for font size', (tester) async {
      await tester.pumpWidget(buildTestApp(const SettingsScreen()));
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.text_fields_rounded), findsOneWidget);
    });

    testWidgets('shows voice reading toggle', (tester) async {
      await tester.pumpWidget(buildTestApp(const SettingsScreen()));
      await tester.pumpAndSettle();

      // The voice card is a SwitchListTile
      expect(find.byType(SwitchListTile), findsAtLeastNWidgets(1));
    });

    testWidgets('shows UI mode selection tile', (tester) async {
      await tester.pumpWidget(buildTestApp(const SettingsScreen()));
      await tester.pumpAndSettle();

      // The UI mode tile has accessibility icon
      expect(find.byIcon(Icons.accessibility_new_rounded), findsOneWidget);
    });

    testWidgets('shows language tile', (tester) async {
      await tester.pumpWidget(buildTestApp(const SettingsScreen()));
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.language_rounded), findsOneWidget);
    });

    testWidgets('shows version information', (tester) async {
      await tester.pumpWidget(buildTestApp(const SettingsScreen()));
      await tester.pumpAndSettle();

      // The info tile shows the version string
      expect(find.byIcon(Icons.info_outline), findsOneWidget);
      expect(find.text('3.1.0'), findsOneWidget);
    });

    testWidgets('does not throw exceptions during build', (tester) async {
      final errors = <FlutterErrorDetails>[];
      final originalHandler = FlutterError.onError;
      FlutterError.onError = (details) => errors.add(details);

      await tester.pumpWidget(buildTestApp(const SettingsScreen()));
      await tester.pumpAndSettle();

      FlutterError.onError = originalHandler;
      expect(errors, isEmpty);
    });
  });
}
