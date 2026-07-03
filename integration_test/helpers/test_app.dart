import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:so_viet/app.dart';
import 'package:so_viet/presentation/providers/gia_tien_provider.dart';
import 'package:so_viet/presentation/providers/khach_hang_provider.dart';
import 'package:so_viet/presentation/providers/lich_am_provider.dart';
import 'package:so_viet/presentation/providers/settings_provider.dart';
import 'package:so_viet/presentation/providers/van_khan_provider.dart';
import 'package:so_viet/presentation/providers/lich_cung_provider.dart';

/// Pumps the full app with all providers for integration testing.
Future<void> pumpTestApp(WidgetTester tester) async {
  // Initialize FFI for desktop/test environments
  if (!kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.windows ||
          defaultTargetPlatform == TargetPlatform.linux ||
          defaultTargetPlatform == TargetPlatform.macOS)) {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  }

  await tester.pumpWidget(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => SettingsProvider()..load()),
        ChangeNotifierProvider(create: (_) => VanKhanProvider()),
        ChangeNotifierProvider(create: (_) => LichAmProvider()),
        ChangeNotifierProvider(create: (_) => GiaTienProvider()..loadAll()),
        ChangeNotifierProvider(create: (_) => KhachHangProvider()..loadAll()),
        ChangeNotifierProvider(
            create: (_) => LichCungProvider()..loadUpcomingSchedules()),
      ],
      child: const SoVietApp(),
    ),
  );

  // Allow the splash screen and initial data loading to complete
  for (int i = 0; i < 6; i++) {
    await tester.pump(const Duration(milliseconds: 500));
  }
}
