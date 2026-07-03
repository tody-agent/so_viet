import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/navigation/app_router.dart';
import 'core/services/tts_service.dart';
import 'core/theme/app_theme.dart';
import 'l10n/app_localizations.dart';
import 'presentation/providers/settings_provider.dart';

class SoVietApp extends StatefulWidget {
  const SoVietApp({super.key});

  @override
  State<SoVietApp> createState() => _SoVietAppState();
}

class _SoVietAppState extends State<SoVietApp> {
  @override
  void initState() {
    super.initState();
    TtsService.instance.init();
  }

  @override
  void dispose() {
    TtsService.instance.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();
    return MaterialApp.router(
      title: 'Sớ Việt Pro',
      debugShowCheckedModeBanner: false,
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
    );
  }
}

