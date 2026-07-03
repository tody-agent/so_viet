import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'app.dart';
import 'presentation/providers/gia_tien_provider.dart';
import 'presentation/providers/khach_hang_provider.dart';
import 'presentation/providers/lich_am_provider.dart';
import 'presentation/providers/settings_provider.dart';
import 'presentation/providers/van_khan_provider.dart';
import 'presentation/providers/lich_cung_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (!kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.windows ||
          defaultTargetPlatform == TargetPlatform.linux ||
          defaultTargetPlatform == TargetPlatform.macOS)) {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  }

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => SettingsProvider()..load()),
        ChangeNotifierProvider(create: (_) => VanKhanProvider()),
        ChangeNotifierProvider(create: (_) => LichAmProvider()),
        ChangeNotifierProvider(create: (_) => GiaTienProvider()..loadAll()),
        ChangeNotifierProvider(create: (_) => KhachHangProvider()..loadAll()),
        ChangeNotifierProvider(create: (_) => LichCungProvider()..loadUpcomingSchedules()),
      ],
      child: const SoVietApp(),
    ),
  );
}
