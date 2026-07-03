import 'package:shared_preferences/shared_preferences.dart';

/// Setup SharedPreferences with mock initial values for testing
void setupMockSharedPreferences({
  String themeSetting = 'light',
  int startHour = 18,
  int endHour = 6,
  double textScale = 1.0,
  String uiMode = 'thuong',
  bool voiceEnabled = true,
  bool onboardingCompleted = false,
  String localeCode = 'vi',
}) {
  SharedPreferences.setMockInitialValues({
    'theme_setting': themeSetting,
    'theme_start_hour': startHour,
    'theme_end_hour': endHour,
    'text_scale': textScale,
    'ui_mode': uiMode,
    'voice_enabled': voiceEnabled,
    'onboarding_completed': onboardingCompleted,
    'locale_code': localeCode,
  });
}
