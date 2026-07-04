import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/error/app_error_handler.dart';
import 'core/navigation/app_router.dart';
import 'core/services/notification_service.dart';
import 'core/services/tts_service.dart';
import 'core/theme/app_theme.dart';
import 'l10n/app_localizations.dart';
import 'presentation/providers/settings_provider.dart';
import 'presentation/widgets/connectivity_banner.dart';

class SoVietApp extends StatefulWidget {
  const SoVietApp({super.key});

  @override
  State<SoVietApp> createState() => _SoVietAppState();
}

class _SoVietAppState extends State<SoVietApp> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    TtsService.instance.init();
    NotificationService.instance.init();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    TtsService.instance.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    if (state == AppLifecycleState.paused || state == AppLifecycleState.inactive) {
      TtsService.instance.pause();
    }
  }

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();
    return MaterialApp.router(
      title: 'Văn Khấn Vũ Minh',
      debugShowCheckedModeBanner: false,
      scaffoldMessengerKey: AppErrorHandler.scaffoldMessengerKey,
      locale: settings.locale,
      theme: AppTheme.lightTheme(textScale: settings.effectiveTextScale),
      darkTheme: AppTheme.darkTheme(textScale: settings.effectiveTextScale),
      themeMode: settings.themeMode,
      routerConfig: appRouter,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      localeResolutionCallback: (locale, supportedLocales) {
        for (var supportedLocale in supportedLocales) {
          if (supportedLocale.languageCode == locale?.languageCode) {
            return supportedLocale;
          }
        }
        return const Locale('vi');
      },
      builder: (context, child) {
        return ConnectivityBanner(child: child ?? const SizedBox());
      },
    );
  }
}

