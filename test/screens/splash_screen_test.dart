import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:so_viet/l10n/app_localizations.dart';
import 'package:so_viet/presentation/providers/settings_provider.dart';
import 'package:so_viet/presentation/screens/splash_screen.dart';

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
  });

  group('SplashScreen smoke tests', () {
    testWidgets('renders without crash', (tester) async {
      await tester.pumpWidget(buildTestApp(const SplashScreen()));
      // Use pump() instead of pumpAndSettle() because the screen has
      // a CircularProgressIndicator (infinite animation).
      await tester.pump(const Duration(milliseconds: 100));

      // The Scaffold should be present
      expect(find.byType(Scaffold), findsOneWidget);
    });

    testWidgets('shows branding text (app name)', (tester) async {
      await tester.pumpWidget(buildTestApp(const SplashScreen()));
      await tester.pump(const Duration(milliseconds: 100));

      // The splash screen displays AppConstants.appName which is
      // 'Văn Khấn Vũ Minh'
      expect(find.text('Văn Khấn Vũ Minh'), findsOneWidget);
    });

    testWidgets('shows logo image or fallback', (tester) async {
      await tester.pumpWidget(buildTestApp(const SplashScreen()));
      await tester.pump(const Duration(milliseconds: 100));

      // The splash screen tries to render an Image.asset('assets/images/logo.png').
      // In test environment the asset may fail, triggering the errorBuilder
      // which shows a Text('🪷'). Either way, one of these should exist.
      final hasImage = find.byType(Image).evaluate().isNotEmpty;
      final hasFallbackEmoji = find.text('🪷').evaluate().isNotEmpty;
      expect(hasImage || hasFallbackEmoji, isTrue);
    });

    testWidgets('shows a loading indicator', (tester) async {
      await tester.pumpWidget(buildTestApp(const SplashScreen()));
      await tester.pump(const Duration(milliseconds: 100));

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('does not throw exceptions during build', (tester) async {
      // If the widget threw during build, pumpWidget would fail.
      // We also verify no FlutterError was recorded.
      final errors = <FlutterErrorDetails>[];
      final originalHandler = FlutterError.onError;
      FlutterError.onError = (details) => errors.add(details);

      await tester.pumpWidget(buildTestApp(const SplashScreen()));
      await tester.pump(const Duration(milliseconds: 100));

      FlutterError.onError = originalHandler;
      expect(errors, isEmpty);
    });
  });
}
