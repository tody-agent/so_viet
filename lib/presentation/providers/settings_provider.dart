import 'dart:async';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum UiMode { thuong, caoTuoi, thayCung }

class SettingsProvider extends ChangeNotifier {
  String _themeSetting = 'light';
  int _startHour = 18;
  int _endHour = 6;
  Timer? _themeTimer;
  
  double _textScale = 1.0;
  UiMode _uiMode = UiMode.thuong;
  bool _voiceEnabled = true;
  bool _onboardingCompleted = false;
  String _localeCode = 'vi';

  String get themeSetting => _themeSetting;
  int get startHour => _startHour;
  int get endHour => _endHour;

  ThemeMode get themeMode {
    switch (_themeSetting) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      case 'system':
        return ThemeMode.system;
      case 'autoTime':
        return _isNightTime() ? ThemeMode.dark : ThemeMode.light;
      default:
        return ThemeMode.light;
    }
  }

  bool _isNightTime() {
    final now = DateTime.now();
    final hour = now.hour;
    if (_startHour == _endHour) {
      return true; // standard night all time fallback
    }
    if (_startHour > _endHour) {
      return hour >= _startHour || hour < _endHour;
    } else {
      return hour >= _startHour && hour < _endHour;
    }
  }

  double get textScale => _textScale;
  UiMode get uiMode => _uiMode;
  bool get voiceEnabled => _voiceEnabled;
  bool get onboardingCompleted => _onboardingCompleted;
  bool get isCaoTuoi => _uiMode == UiMode.caoTuoi;
  bool get isThayCung => _uiMode == UiMode.thayCung;
  Locale get locale => Locale(_localeCode);
  String get localeCode => _localeCode;

  double get effectiveTextScale {
    switch (_uiMode) {
      case UiMode.caoTuoi: return _textScale * 1.35;
      case UiMode.thayCung: return _textScale * 0.95;
      case UiMode.thuong: return _textScale;
    }
  }

  double get minButtonHeight {
    switch (_uiMode) {
      case UiMode.caoTuoi: return 64.0;
      case UiMode.thayCung: return 44.0;
      case UiMode.thuong: return 52.0;
    }
  }

  double get defaultPadding {
    switch (_uiMode) {
      case UiMode.caoTuoi: return 20.0;
      case UiMode.thayCung: return 12.0;
      case UiMode.thuong: return 16.0;
    }
  }

  double get iconSize {
    switch (_uiMode) {
      case UiMode.caoTuoi: return 36.0;
      case UiMode.thayCung: return 22.0;
      case UiMode.thuong: return 28.0;
    }
  }

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final oldTm = prefs.getString('theme_mode');
    _themeSetting = prefs.getString('theme_setting') ?? oldTm ?? 'light';
    _startHour = prefs.getInt('theme_start_hour') ?? 18;
    _endHour = prefs.getInt('theme_end_hour') ?? 6;
    _textScale = prefs.getDouble('text_scale') ?? 1.0;
    final um = prefs.getString('ui_mode') ?? 'thuong';
    _uiMode = UiMode.values.firstWhere((e) => e.name == um, orElse: () => UiMode.thuong);
    _voiceEnabled = prefs.getBool('voice_enabled') ?? true;
    _onboardingCompleted = prefs.getBool('onboarding_completed') ?? false;
    _localeCode = prefs.getString('locale_code') ?? 'vi';
    _startThemeTimer();
    notifyListeners();
  }

  Future<void> setThemeSetting(String setting) async {
    if (_themeSetting == setting) return;
    _themeSetting = setting;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('theme_setting', setting);
    if (setting != 'autoTime') {
      await prefs.setString('theme_mode', setting);
    }
    _startThemeTimer();
    notifyListeners();
  }

  // Backwards compatibility wrapper
  Future<void> setThemeMode(ThemeMode mode) async {
    await setThemeSetting(mode.name);
  }

  Future<void> setThemeHours(int start, int end) async {
    _startHour = start.clamp(0, 23);
    _endHour = end.clamp(0, 23);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('theme_start_hour', _startHour);
    await prefs.setInt('theme_end_hour', _endHour);
    notifyListeners();
  }

  void _startThemeTimer() {
    _themeTimer?.cancel();
    if (_themeSetting == 'autoTime') {
      _themeTimer = Timer.periodic(const Duration(seconds: 30), (timer) {
        notifyListeners();
      });
    }
  }

  @override
  void dispose() {
    _themeTimer?.cancel();
    super.dispose();
  }

  Future<void> setTextScale(double scale) async {
    _textScale = scale.clamp(0.8, 1.8);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('text_scale', _textScale);
    notifyListeners();
  }

  Future<void> setUiMode(UiMode mode) async {
    _uiMode = mode;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('ui_mode', mode.name);
    if (mode == UiMode.caoTuoi && _textScale < 1.1) {
      await setTextScale(1.2);
    }
    notifyListeners();
  }

  Future<void> setVoiceEnabled(bool enabled) async {
    _voiceEnabled = enabled;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('voice_enabled', enabled);
    notifyListeners();
  }

  Future<void> setOnboardingCompleted(bool completed) async {
    _onboardingCompleted = completed;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('onboarding_completed', completed);
    notifyListeners();
  }

  Future<void> setLocale(String code) async {
    if (code == _localeCode) return;
    _localeCode = code;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('locale_code', code);
    notifyListeners();
  }

  Future<void> resetOnboarding() async => await setOnboardingCompleted(false);
}
