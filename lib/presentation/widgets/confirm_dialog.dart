import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/services/haptic_service.dart';
import '../../core/services/sound_service.dart';
import '../providers/settings_provider.dart';

class ConfirmDialog extends StatelessWidget {
  final String title;
  final String content;
  final String confirmLabel;
  final String cancelLabel;
  final Color? confirmColor;
  final bool isDestructive;

  const ConfirmDialog({
    super.key,
    required this.title,
    required this.content,
    this.confirmLabel = 'Xác nhận',
    this.cancelLabel = 'Hủy bỏ',
    this.confirmColor,
    this.isDestructive = false,
  });

  /// Static helper to show this dialog easily.
  static Future<bool> show(
    BuildContext context, {
    required String title,
    required String content,
    String confirmLabel = 'Xác nhận',
    String cancelLabel = 'Hủy bỏ',
    Color? confirmColor,
    bool isDestructive = false,
  }) async {
    final result = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => ConfirmDialog(
        title: title,
        content: content,
        confirmLabel: confirmLabel,
        cancelLabel: cancelLabel,
        confirmColor: confirmColor,
        isDestructive: isDestructive,
      ),
    );
    return result ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();
    final isCaoTuoi = settings.isCaoTuoi;
    final theme = Theme.of(context);

    final finalConfirmColor = confirmColor ?? 
        (isDestructive ? theme.colorScheme.error : theme.colorScheme.primary);

    return AlertDialog(
      title: Row(
        children: [
          Icon(
            isDestructive ? Icons.warning_amber_rounded : Icons.info_outline,
            color: finalConfirmColor,
            size: isCaoTuoi ? 32 : 24,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                fontSize: isCaoTuoi ? 22 : 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      content: Text(
        content,
        style: TextStyle(
          fontSize: isCaoTuoi ? 17 : 14,
          height: 1.5,
        ),
      ),
      actionsPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      actions: [
        TextButton(
          onPressed: () {
            HapticService.light();
            SoundService.playClick();
            Navigator.of(context).pop(false);
          },
          style: TextButton.styleFrom(
            minimumSize: Size(80, settings.minButtonHeight),
          ),
          child: Text(
            cancelLabel,
            style: TextStyle(
              fontSize: isCaoTuoi ? 18 : 14,
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
        ElevatedButton(
          onPressed: () {
            if (isDestructive) {
              HapticService.heavy();
            } else {
              HapticService.medium();
            }
            SoundService.playClick();
            Navigator.of(context).pop(true);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: finalConfirmColor,
            foregroundColor: theme.colorScheme.onError,
            elevation: 0,
            minimumSize: Size(100, settings.minButtonHeight),
          ),
          child: Text(
            confirmLabel,
            style: TextStyle(
              fontSize: isCaoTuoi ? 18 : 14,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}
