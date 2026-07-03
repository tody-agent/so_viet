import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:so_viet/presentation/providers/settings_provider.dart';

void main() {
  late SettingsProvider provider;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    provider = SettingsProvider();
  });

  tearDown(() {
    provider.dispose();
  });

  // ═══════════════════════════════════════════════════════
  // effectiveTextScale per UiMode
  // ═══════════════════════════════════════════════════════

  group('effectiveTextScale', () {
    test('thuong — returns textScale × 1.0', () {
      // Default: _uiMode = UiMode.thuong, _textScale = 1.0
      expect(provider.uiMode, UiMode.thuong);
      expect(provider.effectiveTextScale, 1.0);
    });

    test('caoTuoi — returns textScale × 1.35', () async {
      await provider.setUiMode(UiMode.caoTuoi);
      // setUiMode(caoTuoi) auto-bumps textScale to 1.2 when < 1.1
      expect(provider.textScale, 1.2);
      expect(provider.effectiveTextScale, closeTo(1.2 * 1.35, 0.001));
    });

    test('thayCung — returns textScale × 0.95', () async {
      await provider.setUiMode(UiMode.thayCung);
      expect(provider.effectiveTextScale, closeTo(1.0 * 0.95, 0.001));
    });
  });

  // ═══════════════════════════════════════════════════════
  // minButtonHeight, defaultPadding, iconSize per UiMode
  // ═══════════════════════════════════════════════════════

  group('UI metric getters per UiMode', () {
    test('thuong — default metrics', () {
      expect(provider.minButtonHeight, 52.0);
      expect(provider.defaultPadding, 16.0);
      expect(provider.iconSize, 28.0);
    });

    test('caoTuoi — larger metrics', () async {
      await provider.setUiMode(UiMode.caoTuoi);
      expect(provider.minButtonHeight, 64.0);
      expect(provider.defaultPadding, 20.0);
      expect(provider.iconSize, 36.0);
    });

    test('thayCung — compact metrics', () async {
      await provider.setUiMode(UiMode.thayCung);
      expect(provider.minButtonHeight, 44.0);
      expect(provider.defaultPadding, 12.0);
      expect(provider.iconSize, 22.0);
    });
  });

  // ═══════════════════════════════════════════════════════
  // setTextScale — clamping to [0.8, 1.8]
  // ═══════════════════════════════════════════════════════

  group('setTextScale clamping', () {
    test('value within range is accepted as-is', () async {
      await provider.setTextScale(1.3);
      expect(provider.textScale, 1.3);
    });

    test('value below 0.8 is clamped to 0.8', () async {
      await provider.setTextScale(0.5);
      expect(provider.textScale, 0.8);
    });

    test('value above 1.8 is clamped to 1.8', () async {
      await provider.setTextScale(2.5);
      expect(provider.textScale, 1.8);
    });

    test('boundary value 0.8 is accepted', () async {
      await provider.setTextScale(0.8);
      expect(provider.textScale, 0.8);
    });

    test('boundary value 1.8 is accepted', () async {
      await provider.setTextScale(1.8);
      expect(provider.textScale, 1.8);
    });

    test('persists value to SharedPreferences', () async {
      await provider.setTextScale(1.5);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getDouble('text_scale'), 1.5);
    });
  });

  // ═══════════════════════════════════════════════════════
  // setThemeHours — clamping to [0, 23]
  // ═══════════════════════════════════════════════════════

  group('setThemeHours clamping', () {
    test('valid hours are accepted', () async {
      await provider.setThemeHours(20, 5);
      expect(provider.startHour, 20);
      expect(provider.endHour, 5);
    });

    test('negative hours are clamped to 0', () async {
      await provider.setThemeHours(-1, -5);
      expect(provider.startHour, 0);
      expect(provider.endHour, 0);
    });

    test('hours above 23 are clamped to 23', () async {
      await provider.setThemeHours(25, 30);
      expect(provider.startHour, 23);
      expect(provider.endHour, 23);
    });

    test('boundary value 0 is accepted', () async {
      await provider.setThemeHours(0, 0);
      expect(provider.startHour, 0);
      expect(provider.endHour, 0);
    });

    test('boundary value 23 is accepted', () async {
      await provider.setThemeHours(23, 23);
      expect(provider.startHour, 23);
      expect(provider.endHour, 23);
    });

    test('persists values to SharedPreferences', () async {
      await provider.setThemeHours(19, 7);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getInt('theme_start_hour'), 19);
      expect(prefs.getInt('theme_end_hour'), 7);
    });
  });

  // ═══════════════════════════════════════════════════════
  // setUiMode(caoTuoi) — auto-bump textScale when < 1.1
  // ═══════════════════════════════════════════════════════

  group('setUiMode(caoTuoi) auto-bump', () {
    test('auto-bumps textScale to 1.2 when current < 1.1', () async {
      expect(provider.textScale, 1.0); // default
      await provider.setUiMode(UiMode.caoTuoi);
      expect(provider.textScale, 1.2);
      expect(provider.uiMode, UiMode.caoTuoi);
    });

    test('does NOT bump textScale when >= 1.1', () async {
      await provider.setTextScale(1.5);
      await provider.setUiMode(UiMode.caoTuoi);
      expect(provider.textScale, 1.5); // unchanged
    });

    test('thayCung does not auto-bump textScale', () async {
      expect(provider.textScale, 1.0);
      await provider.setUiMode(UiMode.thayCung);
      expect(provider.textScale, 1.0); // unchanged
    });

    test('isCaoTuoi is true when mode is caoTuoi', () async {
      await provider.setUiMode(UiMode.caoTuoi);
      expect(provider.isCaoTuoi, true);
      expect(provider.isThayCung, false);
    });

    test('isThayCung is true when mode is thayCung', () async {
      await provider.setUiMode(UiMode.thayCung);
      expect(provider.isThayCung, true);
      expect(provider.isCaoTuoi, false);
    });
  });

  // ═══════════════════════════════════════════════════════
  // themeMode — 4 cases
  // ═══════════════════════════════════════════════════════

  group('themeMode', () {
    test('light — returns ThemeMode.light', () async {
      await provider.setThemeSetting('light');
      expect(provider.themeMode, ThemeMode.light);
    });

    test('dark — returns ThemeMode.dark', () async {
      await provider.setThemeSetting('dark');
      expect(provider.themeMode, ThemeMode.dark);
    });

    test('system — returns ThemeMode.system', () async {
      await provider.setThemeSetting('system');
      expect(provider.themeMode, ThemeMode.system);
    });

    test('autoTime — returns dark or light based on time', () async {
      await provider.setThemeSetting('autoTime');
      expect(provider.themeSetting, 'autoTime');
      // themeMode should be either dark or light (never system)
      expect(
        provider.themeMode,
        anyOf(ThemeMode.dark, ThemeMode.light),
      );
    });

    test('default is light', () {
      expect(provider.themeSetting, 'light');
      expect(provider.themeMode, ThemeMode.light);
    });
  });

  // ═══════════════════════════════════════════════════════
  // load() from SharedPreferences
  // ═══════════════════════════════════════════════════════

  group('load()', () {
    test('loads persisted values from SharedPreferences', () async {
      SharedPreferences.setMockInitialValues({
        'theme_setting': 'dark',
        'theme_start_hour': 20,
        'theme_end_hour': 5,
        'text_scale': 1.4,
        'ui_mode': 'caoTuoi',
        'voice_enabled': false,
        'onboarding_completed': true,
        'locale_code': 'en',
      });

      final p = SettingsProvider();
      await p.load();

      expect(p.themeSetting, 'dark');
      expect(p.startHour, 20);
      expect(p.endHour, 5);
      expect(p.textScale, 1.4);
      expect(p.uiMode, UiMode.caoTuoi);
      expect(p.voiceEnabled, false);
      expect(p.onboardingCompleted, true);
      expect(p.localeCode, 'en');

      p.dispose();
    });

    test('uses defaults when SharedPreferences is empty', () async {
      SharedPreferences.setMockInitialValues({});
      final p = SettingsProvider();
      await p.load();

      expect(p.themeSetting, 'light');
      expect(p.startHour, 18);
      expect(p.endHour, 6);
      expect(p.textScale, 1.0);
      expect(p.uiMode, UiMode.thuong);
      expect(p.voiceEnabled, true);
      expect(p.onboardingCompleted, false);
      expect(p.localeCode, 'vi');

      p.dispose();
    });
  });

  // ═══════════════════════════════════════════════════════
  // Additional setter tests
  // ═══════════════════════════════════════════════════════

  group('other setters', () {
    test('setVoiceEnabled persists', () async {
      await provider.setVoiceEnabled(false);
      expect(provider.voiceEnabled, false);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getBool('voice_enabled'), false);
    });

    test('setOnboardingCompleted persists', () async {
      await provider.setOnboardingCompleted(true);
      expect(provider.onboardingCompleted, true);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getBool('onboarding_completed'), true);
    });

    test('resetOnboarding sets to false', () async {
      await provider.setOnboardingCompleted(true);
      await provider.resetOnboarding();
      expect(provider.onboardingCompleted, false);
    });

    test('setLocale changes locale', () async {
      await provider.setLocale('en');
      expect(provider.localeCode, 'en');
      expect(provider.locale, const Locale('en'));
    });

    test('setLocale ignores same code', () async {
      // Default is 'vi'
      var notified = false;
      provider.addListener(() => notified = true);
      await provider.setLocale('vi');
      expect(notified, false);
    });
  });
}
