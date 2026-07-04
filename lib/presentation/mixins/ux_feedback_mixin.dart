import 'package:flutter/material.dart';
import '../../core/services/haptic_service.dart';
import '../../core/services/sound_service.dart';

mixin UxFeedbackMixin<T extends StatefulWidget> on State<T> {
  /// Generate a light haptic feedback and tap sound for general button taps
  void tapFeedback() {
    HapticService.light();
    SoundService.playClick();
  }

  /// Generate a selection haptic feedback
  void selectionFeedback() {
    HapticService.selection();
  }

  /// Generate a success feedback (medium haptic, success sound, and show message)
  void successFeedback({required String message, BuildContext? customContext}) {
    HapticService.medium();
    SoundService.playSuccess();
    
    final targetContext = customContext ?? context;
    if (targetContext.mounted) {
      ScaffoldMessenger.of(targetContext).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.check_circle_outline, color: Colors.white, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  message,
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
          backgroundColor: Colors.green.shade700,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }

  /// Generate an error feedback (heavy haptic, click sound, and show error)
  void errorFeedback({required String message, BuildContext? customContext}) {
    HapticService.heavy();
    SoundService.playError();

    final targetContext = customContext ?? context;
    if (targetContext.mounted) {
      ScaffoldMessenger.of(targetContext).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.error_outline, color: Colors.white, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  message,
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
          backgroundColor: Colors.red.shade700,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 4),
        ),
      );
    }
  }

  /// Generate feedback for destructive operations like deleting
  void deleteFeedback() {
    HapticService.heavy();
    SoundService.playClick();
  }
}
