import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/services/tts_service.dart';
import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';
import '../../providers/settings_provider.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});
  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _pageCtrl = PageController();
  int _currentPage = 0;
  UiMode? _selectedMode;

  List<_OnboardPageData> _getPages(AppLocalizations l10n) {
    return [
      _OnboardPageData(
        emoji: '🪷',
        title: l10n.onboard1Title,
        description: l10n.onboard1Desc,
        voiceText: l10n.onboard1Voice,
      ),
      _OnboardPageData(
        emoji: '👴',
        title: l10n.onboard2Title,
        description: l10n.onboard2Desc,
        voiceText: l10n.onboard2Voice,
        isModeSelection: true,
      ),
      _OnboardPageData(
        emoji: '📜',
        title: l10n.onboard3Title,
        description: l10n.onboard3Desc,
        voiceText: l10n.onboard3Voice,
      ),
      _OnboardPageData(
        emoji: '🔊',
        title: l10n.onboard4Title,
        description: l10n.onboard4Desc,
        voiceText: l10n.onboard4Voice,
      ),
      _OnboardPageData(
        emoji: '✨',
        title: l10n.onboard5Title,
        description: l10n.onboard5Desc,
        voiceText: l10n.onboard5Voice,
      ),
    ];
  }

  List<_OnboardPageData> get _pages => _getPages(AppLocalizations.of(context)!);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _speakCurrentPage());
  }

  @override
  void dispose() {
    TtsService.instance.stop();
    _pageCtrl.dispose();
    super.dispose();
  }

  void _speakCurrentPage() {
    final settings = context.read<SettingsProvider>();
    if (settings.voiceEnabled) {
      TtsService.instance.speak(_pages[_currentPage].voiceText);
    }
  }

  void _onPageChanged(int idx) {
    setState(() => _currentPage = idx);
    TtsService.instance.stop();
    Future.delayed(const Duration(milliseconds: 300), _speakCurrentPage);
  }

  Future<void> _next() async {
    final l10n = AppLocalizations.of(context)!;
    if (_currentPage == 1 && _selectedMode == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.onboardSelectModeError)),
      );
      return;
    }
    if (_currentPage < _pages.length - 1) {
      _pageCtrl.nextPage(duration: const Duration(milliseconds: 350), curve: Curves.easeInOut);
    } else {
      await _finish();
    }
  }

  Future<void> _finish() async {
    final settings = context.read<SettingsProvider>();
    if (_selectedMode != null) await settings.setUiMode(_selectedMode!);
    await settings.setOnboardingCompleted(true);
    await TtsService.instance.stop();
    if (!mounted) return;
    context.go('/main');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft, end: Alignment.bottomRight,
            colors: [AppColors.paper, AppColors.surfaceVariant],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _voiceToggle(),
                    Row(
                      children: List.generate(_pages.length, (i) {
                        return Container(
                          width: i == _currentPage ? 28 : 10, height: 10,
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          decoration: BoxDecoration(
                            color: i == _currentPage ? AppColors.primary : AppColors.brownLight.withOpacity(0.4),
                            borderRadius: BorderRadius.circular(5),
                          ),
                        );
                      }),
                    ),
                    TextButton(
                      onPressed: _finish,
                      child: Text(l10n.onboardSkip, style: const TextStyle(fontSize: 16)),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: PageView.builder(
                  controller: _pageCtrl,
                  itemCount: _pages.length,
                  onPageChanged: _onPageChanged,
                  itemBuilder: (context, idx) => _buildPage(_pages[idx], l10n),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    if (_currentPage > 0)
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => _pageCtrl.previousPage(
                            duration: const Duration(milliseconds: 350), curve: Curves.easeInOut),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 18),
                            side: const BorderSide(color: AppColors.primary, width: 2),
                          ),
                          child: Text(l10n.onboardBack, style: const TextStyle(fontSize: 18)),
                        ),
                      ),
                    if (_currentPage > 0) const SizedBox(width: 12),
                    Expanded(
                      flex: 2,
                      child: ElevatedButton(
                        onPressed: _next,
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 18),
                          backgroundColor: AppColors.primary,
                        ),
                        child: Text(
                          _currentPage == _pages.length - 1 ? l10n.onboardFinish : l10n.onboardNext,
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _voiceToggle() {
    final settings = context.watch<SettingsProvider>();
    return InkWell(
      onTap: () async {
        await settings.setVoiceEnabled(!settings.voiceEnabled);
        if (settings.voiceEnabled) _speakCurrentPage(); else TtsService.instance.stop();
      },
      borderRadius: BorderRadius.circular(24),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: settings.voiceEnabled ? AppColors.primary : AppColors.brownLight.withOpacity(0.3),
          shape: BoxShape.circle,
        ),
        child: Icon(
          settings.voiceEnabled ? Icons.volume_up : Icons.volume_off,
          color: Colors.white, size: 24,
        ),
      ),
    );
  }

  Widget _buildPage(_OnboardPageData page, AppLocalizations l10n) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 20),
          Container(
            width: 180, height: 180,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.secondary.withOpacity(0.2),
              boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.2), blurRadius: 30, spreadRadius: 5)],
            ),
            child: Center(child: Text(page.emoji, style: const TextStyle(fontSize: 100))),
          ),
          const SizedBox(height: 30),
          Text(page.title,
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: AppColors.primaryDark),
              textAlign: TextAlign.center),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(page.description,
                style: const TextStyle(fontSize: 17, height: 1.6, color: AppColors.textMedium),
                textAlign: TextAlign.center),
          ),
          const SizedBox(height: 24),
          OutlinedButton.icon(
            onPressed: () => TtsService.instance.speak(page.voiceText),
            icon: const Icon(Icons.volume_up, size: 20),
            label: Text(l10n.btnTestVoice),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.primary,
              side: const BorderSide(color: AppColors.primary, width: 1.5),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            ),
          ),
          const SizedBox(height: 20),
          if (page.isModeSelection) _modeSelector(l10n),
        ],
      ),
    );
  }

  Widget _modeSelector(AppLocalizations l10n) {
    final modes = [
      (UiMode.thuong, '👤', l10n.labelUsageModeNormal, l10n.descUsageModeNormal),
      (UiMode.caoTuoi, '👴', l10n.labelUsageModeCaoTuoi, l10n.descUsageModeCaoTuoi),
      (UiMode.thayCung, '🧙', l10n.labelUsageModeThayCung, l10n.descUsageModeThayCung),
    ];
    return Column(
      children: modes.map((m) {
        final isSelected = _selectedMode == m.$1;
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: InkWell(
            onTap: () {
              setState(() => _selectedMode = m.$1);
              TtsService.instance.speak('${m.$3}. ${m.$4}');
            },
            borderRadius: BorderRadius.circular(16),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary.withOpacity(0.1) : Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isSelected ? AppColors.primary : AppColors.brownLight.withOpacity(0.3),
                  width: isSelected ? 3 : 1.5,
                ),
              ),
              child: Row(
                children: [
                  Text(m.$2, style: const TextStyle(fontSize: 40)),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(m.$3, style: TextStyle(
                          fontSize: 17, fontWeight: FontWeight.bold,
                          color: isSelected ? AppColors.primary : AppColors.textDark)),
                        const SizedBox(height: 4),
                        Text(m.$4, style: const TextStyle(fontSize: 13, color: AppColors.textMedium)),
                      ],
                    ),
                  ),
                  if (isSelected) const Icon(Icons.check_circle, color: AppColors.primary, size: 32),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

class _OnboardPageData {
  final String emoji;
  final String title;
  final String description;
  final String voiceText;
  final bool isModeSelection;
  const _OnboardPageData({
    required this.emoji, required this.title, required this.description,
    required this.voiceText, this.isModeSelection = false,
  });
}
