import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'app.dart';
import 'core/error/app_error_handler.dart';
import 'presentation/providers/gia_tien_provider.dart';
import 'presentation/providers/khach_hang_provider.dart';
import 'presentation/providers/lich_am_provider.dart';
import 'presentation/providers/settings_provider.dart';
import 'presentation/providers/van_khan_provider.dart';
import 'presentation/providers/event_provider.dart';
import 'presentation/providers/lich_cung_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Platform-specific database factory for desktop
  if (!kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.windows ||
          defaultTargetPlatform == TargetPlatform.linux ||
          defaultTargetPlatform == TargetPlatform.macOS)) {
    try {
      sqfliteFfiInit();
      databaseFactory = databaseFactoryFfi;
    } catch (e, stack) {
      debugPrint('FFI init error (non-fatal on mobile): $e');
      AppErrorHandler.instance.reportError(
        e,
        stackTrace: stack,
        source: 'FFI Init',
      );
    }
  }

  // Initialize global error handling and run the app
  AppErrorHandler.instance.init(() {
    runApp(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => SettingsProvider()..load()),
          ChangeNotifierProvider(create: (_) => VanKhanProvider()),
          ChangeNotifierProvider(create: (_) => LichAmProvider()),
          ChangeNotifierProvider(create: (_) => GiaTienProvider()..loadAll()),
          ChangeNotifierProvider(create: (_) => KhachHangProvider()..loadAll()),
          ChangeNotifierProvider(create: (_) => LichCungProvider()..loadUpcomingSchedules()),
          ChangeNotifierProvider(create: (_) => EventProvider()..loadAllEvents()),
        ],
        child: const SoVietApp(),
      ),
    );
  });
}
