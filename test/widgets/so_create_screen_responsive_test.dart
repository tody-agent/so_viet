import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:printing/printing.dart';
import 'package:so_viet/presentation/screens/so_create_screen.dart';
import 'package:so_viet/presentation/providers/settings_provider.dart';
import 'package:so_viet/presentation/providers/khach_hang_provider.dart';
import 'package:so_viet/presentation/providers/lich_am_provider.dart';

import 'package:so_viet/l10n/app_localizations.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  Widget buildTestableWidget() {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => SettingsProvider()),
        ChangeNotifierProvider(create: (_) => KhachHangProvider()),
        ChangeNotifierProvider(create: (_) => LichAmProvider()),
      ],
      child: const MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: Locale('vi'),
        home: SoCreateScreen(),
      ),
    );
  }

  testWidgets('SoCreateScreen adaptive layout - mobile viewport', (tester) async {
    // Set mobile size
    tester.view.physicalSize = const Size(500, 800);
    tester.view.devicePixelRatio = 1.0;

    await tester.pumpWidget(buildTestableWidget());
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    // In mobile viewport, we expect to find the "XEM TRƯỚC SỚ" button
    expect(find.textContaining('XEM TRƯỚC SỚ'), findsOneWidget);
    // And PdfPreview should NOT be present on the main screen
    expect(find.byType(PdfPreview), findsNothing);

    // Reset view
    addTearDown(tester.view.resetPhysicalSize);
  });

  testWidgets('SoCreateScreen adaptive layout - desktop viewport', (tester) async {
    // Set desktop/tablet size
    tester.view.physicalSize = const Size(1200, 800);
    tester.view.devicePixelRatio = 1.0;

    await tester.pumpWidget(buildTestableWidget());
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    // In wide viewport, we expect to find PdfPreview directly in split view
    expect(find.byType(PdfPreview), findsOneWidget);
    // And the standalone "XEM TRƯỚC SỚ" button should NOT be present (since it's live preview)
    expect(find.textContaining('XEM TRƯỚC SỚ'), findsNothing);

    // Reset view
    addTearDown(tester.view.resetPhysicalSize);
  });
}
