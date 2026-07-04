import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/error/app_error_handler.dart';
import '../../core/services/haptic_service.dart';
import '../../core/services/sound_service.dart';
import '../../core/services/notification_service.dart';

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
  String? _errorMessage;
  
  bool _hapticEnabled = true;
  bool _soundEnabled = true;
  bool _notificationEnabled = true;

  String get themeSetting => _themeSetting;
  int get startHour => _startHour;
  int get endHour => _endHour;
  String? get errorMessage => _errorMessage;
  
  bool get hapticEnabled => _hapticEnabled;
  bool get soundEnabled => _soundEnabled;
  bool get notificationEnabled => _notificationEnabled;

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

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  Future<void> load() async {
    try {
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
      
      _hapticEnabled = prefs.getBool('haptic_enabled') ?? true;
      _soundEnabled = prefs.getBool('sound_enabled') ?? true;
      _notificationEnabled = prefs.getBool('notification_enabled') ?? true;

      // Sync settings with services
      HapticService.enabled = _hapticEnabled;
      SoundService.enabled = _soundEnabled;
      NotificationService.instance.enabled = _notificationEnabled;

      _startThemeTimer();
      notifyListeners();
    } catch (e, stack) {
      // Use defaults on failure — app still works
      _errorMessage = 'Không thể tải cài đặt, dùng giá trị mặc định';
      notifyListeners();
      AppErrorHandler.instance.reportError(
        e, stackTrace: stack, source: 'SettingsProvider.load',
      );
    }
  }

  Future<void> setThemeSetting(String setting) async {
    if (_themeSetting == setting) return;
    _themeSetting = setting;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('theme_setting', setting);
      if (setting != 'autoTime') {
        await prefs.setString('theme_mode', setting);
      }
    } catch (e, stack) {
      AppErrorHandler.instance.reportError(
        e, stackTrace: stack, source: 'SettingsProvider.setThemeSetting',
      );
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
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt('theme_start_hour', _startHour);
      await prefs.setInt('theme_end_hour', _endHour);
    } catch (e, stack) {
      AppErrorHandler.instance.reportError(
        e, stackTrace: stack, source: 'SettingsProvider.setThemeHours',
      );
    }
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
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setDouble('text_scale', _textScale);
    } catch (e, stack) {
      AppErrorHandler.instance.reportError(
        e, stackTrace: stack, source: 'SettingsProvider.setTextScale',
      );
    }
    notifyListeners();
  }

  Future<void> setUiMode(UiMode mode) async {
    _uiMode = mode;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('ui_mode', mode.name);
    } catch (e, stack) {
      AppErrorHandler.instance.reportError(
        e, stackTrace: stack, source: 'SettingsProvider.setUiMode',
      );
    }
    if (mode == UiMode.caoTuoi && _textScale < 1.1) {
      await setTextScale(1.2);
    }
    notifyListeners();
  }

  Future<void> setVoiceEnabled(bool enabled) async {
    _voiceEnabled = enabled;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('voice_enabled', enabled);
    } catch (e, stack) {
      AppErrorHandler.instance.reportError(
        e, stackTrace: stack, source: 'SettingsProvider.setVoiceEnabled',
      );
    }
    notifyListeners();
  }

  Future<void> setOnboardingCompleted(bool completed) async {
    _onboardingCompleted = completed;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('onboarding_completed', completed);
    } catch (e, stack) {
      AppErrorHandler.instance.reportError(
        e, stackTrace: stack, source: 'SettingsProvider.setOnboardingCompleted',
      );
    }
    notifyListeners();
  }

  Future<void> setLocale(String code) async {
    if (code == _localeCode) return;
    _localeCode = code;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('locale_code', code);
    } catch (e, stack) {
      AppErrorHandler.instance.reportError(
        e, stackTrace: stack, source: 'SettingsProvider.setLocale',
      );
    }
    notifyListeners();
  }

  Future<void> setHapticEnabled(bool enabled) async {
    if (_hapticEnabled == enabled) return;
    _hapticEnabled = enabled;
    HapticService.enabled = enabled;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('haptic_enabled', enabled);
    } catch (e, stack) {
      AppErrorHandler.instance.reportError(
        e, stackTrace: stack, source: 'SettingsProvider.setHapticEnabled',
      );
    }
    notifyListeners();
  }

  Future<void> setSoundEnabled(bool enabled) async {
    if (_soundEnabled == enabled) return;
    _soundEnabled = enabled;
    SoundService.enabled = enabled;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('sound_enabled', enabled);
    } catch (e, stack) {
      AppErrorHandler.instance.reportError(
        e, stackTrace: stack, source: 'SettingsProvider.setSoundEnabled',
      );
    }
    notifyListeners();
  }

  Future<void> setNotificationEnabled(bool enabled) async {
    if (_notificationEnabled == enabled) return;
    _notificationEnabled = enabled;
    NotificationService.instance.enabled = enabled;
    if (!enabled) {
      await NotificationService.instance.cancelAll();
    } else {
      await NotificationService.instance.requestPermissions();
    }
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('notification_enabled', enabled);
    } catch (e, stack) {
      AppErrorHandler.instance.reportError(
        e, stackTrace: stack, source: 'SettingsProvider.setNotificationEnabled',
      );
    }
    notifyListeners();
  }

  Future<void> resetOnboarding() async => await setOnboardingCompleted(false);
}
