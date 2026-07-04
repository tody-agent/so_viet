import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_constants.dart';
import '../../core/services/tts_service.dart';
import '../../core/theme/app_colors.dart';
import '../../l10n/app_localizations.dart';
import '../providers/settings_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.titleSettings)),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: ListView(
            padding: EdgeInsets.all(settings.defaultPadding),
            children: [
              _heroCard(context, settings, l10n),
              const SizedBox(height: 20),
              _SectionHeader(l10n.sectionUX),

              _uiModeTile(context, settings, l10n),
              const SizedBox(height: 12),
              _themeTile(context, settings, l10n),
              if (settings.themeSetting == 'autoTime') ...[
                const SizedBox(height: 12),
                _autoTimeHoursTile(context, settings, l10n),
              ],
              const SizedBox(height: 12),
              _languageTile(context, settings, l10n),
              const SizedBox(height: 12),
              _textScaleCard(context, settings, l10n),
              const SizedBox(height: 12),
              _voiceCard(context, settings, l10n),
              const SizedBox(height: 12),
              _feedbackCard(context, settings, l10n),
              const SizedBox(height: 20),
              _SectionHeader(l10n.sectionSupport),
              Card(
                child: Column(
                  children: [
                    ListTile(
                      leading: Icon(Icons.tour, color: AppColors.getPrimary(context)),
                      title: Text(l10n.btnReplayOnboarding),
                      subtitle: Text(l10n.btnReplayOnboardingSubtitle),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => _resetOnboarding(context, settings),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: Icon(Icons.record_voice_over, color: AppColors.getPrimary(context)),
                      title: Text(l10n.btnTestVoice),
                      subtitle: Text(l10n.btnTestVoiceSubtitle),
                      trailing: const Icon(Icons.play_arrow_rounded),
                      onTap: settings.voiceEnabled
                          ? () => TtsService.instance.speak(l10n.msgTestVoiceSpeaker)
                          : null,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              _SectionHeader(l10n.sectionAppInfo),
              Card(
                child: Column(
                  children: [
                    ListTile(
                      leading: Icon(Icons.info_outline, color: AppColors.getPrimary(context)),
                      title: Text(l10n.labelVersion),
                      subtitle: Text(AppConstants.appVersion),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: Icon(Icons.menu_book_rounded, color: AppColors.getPrimary(context)),
                      title: Text(l10n.labelReferences),
                      subtitle: Text(l10n.labelReferencesContent),
                      isThreeLine: true,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              _SectionHeader(l10n.titleDisclaimer),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.warning.withOpacity(0.10),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.warning.withOpacity(0.35)),
                ),
                child: const Text(
                  AppConstants.disclaimer,
                  style: TextStyle(height: 1.6, fontStyle: FontStyle.italic),
                ),
              ),
              const SizedBox(height: 20),
              _SectionHeader(l10n.labelDedication.toUpperCase()),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.labelDedicationContent,
                        style: const TextStyle(
                          fontSize: 14,
                          height: 1.6,
                          color: AppColors.textMedium,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 28),
            ],
          ),
        ),
      ),
    );
  }

  Widget _heroCard(BuildContext context, SettingsProvider settings, AppLocalizations l10n) {
    final modeName = _uiModeName(settings.uiMode, l10n);
    final modeDesc = switch (settings.uiMode) {
      UiMode.thuong => l10n.descUsageModeNormal,
      UiMode.caoTuoi => l10n.descUsageModeCaoTuoi,
      UiMode.thayCung => l10n.descUsageModeThayCung,
    };

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.getPrimary(context), AppColors.getSecondary(context)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.14),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.auto_awesome, color: Colors.white, size: 28),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.appName,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      modeName,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.92),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            modeDesc,
            style: TextStyle(
              color: Colors.white.withOpacity(0.92),
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _uiModeTile(BuildContext context, SettingsProvider settings, AppLocalizations l10n) {
    return Card(
      child: ListTile(
        leading: Icon(
          settings.isThayCung ? Icons.auto_stories_rounded : Icons.accessibility_new_rounded,
          color: AppColors.getPrimary(context),
        ),
        title: Text(l10n.labelUsageMode),
        subtitle: Text(_uiModeName(settings.uiMode, l10n)),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => _showUiModeDialog(context, settings),
      ),
    );
  }

  Widget _themeTile(BuildContext context, SettingsProvider settings, AppLocalizations l10n) {
    return Card(
      child: ListTile(
        leading: Icon(Icons.brightness_6_rounded, color: AppColors.getPrimary(context)),
        title: Text(l10n.labelDisplayMode),
        subtitle: Text(
          settings.themeSetting == 'autoTime'
              ? '${l10n.themeModeAutoTime} (${settings.startHour}:00 - ${settings.endHour}:00)'
              : _themeSettingName(settings.themeSetting, l10n),
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => _showThemeDialog(context, settings),
      ),
    );
  }

  Widget _languageTile(BuildContext context, SettingsProvider settings, AppLocalizations l10n) {
    final currentLang = settings.localeCode == 'vi' ? l10n.labelLanguageVi : l10n.labelLanguageEn;
    return Card(
      child: ListTile(
        leading: Icon(Icons.language_rounded, color: AppColors.getPrimary(context)),
        title: Text(l10n.labelLanguage),
        subtitle: Text(currentLang),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => _showLanguageDialog(context, settings, l10n),
      ),
    );
  }

  Widget _textScaleCard(BuildContext context, SettingsProvider settings, AppLocalizations l10n) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.text_fields_rounded, color: AppColors.getPrimary(context)),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    l10n.labelFontSize,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
                Text(
                  '${(settings.textScale * 100).toInt()}%',
                  style: TextStyle(
                    color: AppColors.getPrimary(context),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Slider(
              value: settings.textScale,
              min: 0.8,
              max: 1.6,
              divisions: 8,
              label: '${(settings.textScale * 100).toInt()}%',
              onChanged: settings.setTextScale,
            ),
            Text(
              settings.isCaoTuoi
                  ? l10n.descFontSizeCaoTuoi
                  : l10n.descFontSizeNormal,
              style: const TextStyle(color: AppColors.textMedium, height: 1.5),
            ),
          ],
        ),
      ),
    );
  }

  Widget _voiceCard(BuildContext context, SettingsProvider settings, AppLocalizations l10n) {
    return Card(
      child: SwitchListTile(
        secondary: Icon(Icons.volume_up_rounded, color: AppColors.getPrimary(context)),
        title: Text(l10n.labelVoiceReading),
        subtitle: Text(
          settings.voiceEnabled
              ? l10n.descVoiceReadingOn
              : l10n.descVoiceReadingOff,
        ),
        value: settings.voiceEnabled,
        onChanged: (value) async {
          await settings.setVoiceEnabled(value);
          if (!value) {
            await TtsService.instance.stop();
          }
        },
      ),
    );
  }

  Widget _feedbackCard(BuildContext context, SettingsProvider settings, AppLocalizations l10n) {
    return Card(
      child: Column(
        children: [
          SwitchListTile(
            secondary: Icon(Icons.vibration_rounded, color: AppColors.getPrimary(context)),
            title: const Text('Phản hồi rung'),
            subtitle: const Text('Rung phản hồi khi bấm phím, lưu thành công hoặc xảy ra lỗi'),
            value: settings.hapticEnabled,
            onChanged: (value) async {
              await settings.setHapticEnabled(value);
            },
          ),
          const Divider(height: 1),
          SwitchListTile(
            secondary: Icon(Icons.audiotrack_rounded, color: AppColors.getPrimary(context)),
            title: const Text('Âm thanh phản hồi'),
            subtitle: const Text('Phát âm thanh nhẹ khi hoàn tất hoặc có thông báo lỗi'),
            value: settings.soundEnabled,
            onChanged: (value) async {
              await settings.setSoundEnabled(value);
            },
          ),
          const Divider(height: 1),
          SwitchListTile(
            secondary: Icon(Icons.notifications_active_rounded, color: AppColors.getPrimary(context)),
            title: const Text('Thông báo nhắc nhở'),
            subtitle: const Text('Tự động thông báo nhắc lịch cúng lễ trước 1 ngày'),
            value: settings.notificationEnabled,
            onChanged: (value) async {
              await settings.setNotificationEnabled(value);
            },
          ),
        ],
      ),
    );
  }



  String _themeSettingName(String setting, AppLocalizations l10n) {
    switch (setting) {
      case 'light':
        return l10n.themeModeLight;
      case 'dark':
        return l10n.themeModeDark;
      case 'system':
        return l10n.themeModeSystem;
      case 'autoTime':
        return l10n.themeModeAutoTime;
      default:
        return l10n.themeModeLight;
    }
  }

  String _uiModeName(UiMode m, AppLocalizations l10n) {
    switch (m) {
      case UiMode.thuong:
        return l10n.labelUsageModeNormal;
      case UiMode.caoTuoi:
        return l10n.labelUsageModeCaoTuoi;
      case UiMode.thayCung:
        return l10n.labelUsageModeThayCung;
    }
  }

  void _showThemeDialog(BuildContext context, SettingsProvider settings) {
    final l10n = AppLocalizations.of(context)!;
    final options = ['light', 'dark', 'system', 'autoTime'];
    showDialog(
      context: context,
      builder: (dctx) => AlertDialog(
        title: Text(l10n.labelDisplayMode),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: options.map((opt) {
            return RadioListTile<String>(
              title: Text(_themeSettingName(opt, l10n)),
              value: opt,
              groupValue: settings.themeSetting,
              onChanged: (v) {
                if (v != null) settings.setThemeSetting(v);
                Navigator.pop(dctx);
              },
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _autoTimeHoursTile(BuildContext context, SettingsProvider settings, AppLocalizations l10n) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 16.0, bottom: 8.0, top: 4.0),
              child: Text(
                l10n.labelThemeAutoTimeSettings,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppColors.getPrimary(context),
                  fontSize: 13,
                  letterSpacing: 0.5,
                ),
              ),
            ),
            ListTile(
              leading: Icon(Icons.nightlight_round_outlined, color: AppColors.getPrimary(context)),
              title: Text(l10n.labelThemeAutoTimeStart),
              trailing: Text(
                '${settings.startHour}:00',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppColors.getPrimary(context)),
              ),
              onTap: () => _selectHourDialog(context, settings, true),
            ),
            const Divider(height: 1, indent: 56),
            ListTile(
              leading: Icon(Icons.wb_sunny_outlined, color: AppColors.getSecondary(context)),
              title: Text(l10n.labelThemeAutoTimeEnd),
              trailing: Text(
                '${settings.endHour}:00',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppColors.getSecondary(context)),
              ),
              onTap: () => _selectHourDialog(context, settings, false),
            ),
          ],
        ),
      ),
    );
  }

  void _selectHourDialog(BuildContext context, SettingsProvider settings, bool isStart) {
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (dctx) => AlertDialog(
        title: Text(isStart ? l10n.labelThemeAutoTimeStart : l10n.labelThemeAutoTimeEnd),
        content: SizedBox(
          width: double.maxFinite,
          height: 300,
          child: ListView.builder(
            itemCount: 24,
            itemBuilder: (context, index) {
              final isSelected = isStart ? settings.startHour == index : settings.endHour == index;
              return ListTile(
                title: Text('$index:00'),
                selected: isSelected,
                trailing: isSelected ? Icon(Icons.check, color: AppColors.getPrimary(context)) : null,
                onTap: () {
                  if (isStart) {
                    settings.setThemeHours(index, settings.endHour);
                  } else {
                    settings.setThemeHours(settings.startHour, index);
                  }
                  Navigator.pop(dctx);
                },
              );
            },
          ),
        ),
      ),
    );
  }

  void _showLanguageDialog(BuildContext context, SettingsProvider settings, AppLocalizations l10n) {
    showDialog(
      context: context,
      builder: (dctx) => AlertDialog(
        title: Text(l10n.labelLanguage),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RadioListTile<String>(
              title: Text(l10n.labelLanguageVi),
              value: 'vi',
              groupValue: settings.localeCode,
              onChanged: (v) {
                if (v != null) settings.setLocale(v);
                Navigator.pop(dctx);
              },
            ),
            RadioListTile<String>(
              title: Text(l10n.labelLanguageEn),
              value: 'en',
              groupValue: settings.localeCode,
              onChanged: (v) {
                if (v != null) settings.setLocale(v);
                Navigator.pop(dctx);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showUiModeDialog(BuildContext context, SettingsProvider settings) {
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (dctx) => AlertDialog(
        title: Text(l10n.labelUsageMode),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: UiMode.values.map((mode) {
            final description = switch (mode) {
              UiMode.thuong => l10n.descUsageModeNormal,
              UiMode.caoTuoi => l10n.descUsageModeCaoTuoi,
              UiMode.thayCung => l10n.descUsageModeThayCung,
            };
            return RadioListTile<UiMode>(
              value: mode,
              groupValue: settings.uiMode,
              title: Text(_uiModeName(mode, l10n)),
              subtitle: Text(description),
              onChanged: (v) async {
                if (v != null) {
                  await settings.setUiMode(v);
                }
                if (context.mounted) {
                  Navigator.pop(dctx);
                }
              },
            );
          }).toList(),
        ),
      ),
    );
  }

  Future<void> _resetOnboarding(BuildContext context, SettingsProvider settings) async {
    await settings.resetOnboarding();
    if (!context.mounted) return;
    final l10n = AppLocalizations.of(context)!;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(l10n.msgResetOnboardingSuccess),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader(this.title);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 8),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: AppColors.getPrimary(context),
          letterSpacing: 1.2,
        ),
      ),
    );
  }
}
