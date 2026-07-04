import 'package:flutter/services.dart';

class SoundService {
  SoundService._();

  static bool enabled = true;

  static Future<void> playClick() async {
    if (!enabled) return;
    try {
      await SystemSound.play(SystemSoundType.click);
    } catch (_) {}
  }

  static Future<void> playSuccess() async {
    if (!enabled) return;
    try {
      // Play a quick double-click or standard system sound
      await SystemSound.play(SystemSoundType.click);
      await Future.delayed(const Duration(milliseconds: 100));
      await SystemSound.play(SystemSoundType.click);
    } catch (_) {}
  }

  static Future<void> playError() async {
    if (!enabled) return;
    try {
      await SystemSound.play(SystemSoundType.click);
    } catch (_) {}
  }
}
