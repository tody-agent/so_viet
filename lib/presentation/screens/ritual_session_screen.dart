import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../core/services/ritual_audio_service.dart';
import '../../core/theme/app_colors.dart';
import '../providers/ritual_session_provider.dart';
import '../widgets/go_mo_panel.dart';
import '../widgets/chuoi_hat_panel.dart';
import '../widgets/chuong_panel.dart';

/// Màn hình Phòng Hành Lễ — Hub tích hợp mõ, chuỗi hạt, chuông.
/// Thầy cúng có thể bật/tắt từng dụng cụ và sử dụng 1, 2 hoặc 3 cùng lúc.
class RitualSessionScreen extends StatefulWidget {
  const RitualSessionScreen({super.key});

  @override
  State<RitualSessionScreen> createState() => _RitualSessionScreenState();
}

class _RitualSessionScreenState extends State<RitualSessionScreen>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    // Giữ màn hình sáng trong khi hành lễ
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual,
        overlays: [SystemUiOverlay.top]);
    // Khởi tạo audio
    RitualAudioService.instance.init();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual,
        overlays: SystemUiOverlay.values);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => RitualSessionProvider(),
      child: const _RitualSessionBody(),
    );
  }
}

class _RitualSessionBody extends StatelessWidget {
  const _RitualSessionBody();

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<RitualSessionProvider>();
    final activeTools = provider.activeTools;

    return Scaffold(
      backgroundColor: const Color(0xFFF9F3E9), // Màu giấy kem nhẹ
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        title: const Row(
          children: [
            Text('🏮', style: TextStyle(fontSize: 20)),
            SizedBox(width: 8),
            Text(
              'Phòng Hành Lễ',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
          ],
        ),
        actions: [
          // Nút kết thúc phiên
          TextButton.icon(
            onPressed: () => _confirmEndSession(context, provider),
            icon: const Icon(Icons.stop_circle_outlined, color: Colors.white70),
            label: const Text(
              'Kết thúc',
              style: TextStyle(color: Colors.white70, fontSize: 13),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // ── Tool Toggles ─────────────────────────────────────────
            _buildToolToggles(context, provider),

            // ── Panels ───────────────────────────────────────────────
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
                child: _buildPanelLayout(context, activeTools),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildToolToggles(
      BuildContext context, RitualSessionProvider provider) {
    return Container(
      color: AppColors.primary.withOpacity(0.06),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          const Text(
            'Dụng cụ:',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(width: 12),
          _toolChip(
            context,
            provider,
            RitualTool.mo,
            '🪘 Mõ',
            const Color(0xFF8B4513),
          ),
          const SizedBox(width: 8),
          _toolChip(
            context,
            provider,
            RitualTool.chuoiHat,
            '📿 Chuỗi',
            const Color(0xFF8B3A1A),
          ),
          const SizedBox(width: 8),
          _toolChip(
            context,
            provider,
            RitualTool.chuong,
            '🔔 Chuông',
            const Color(0xFFB8860B),
          ),
        ],
      ),
    );
  }

  Widget _toolChip(
    BuildContext context,
    RitualSessionProvider provider,
    RitualTool tool,
    String label,
    Color color,
  ) {
    final isOn = provider.isEnabled(tool);
    return GestureDetector(
      onTap: () {
        // Kiểm tra không để tắt hết (cần ít nhất 1 dụng cụ)
        final activeCount = provider.activeTools.length;
        if (isOn && activeCount <= 1) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Cần ít nhất 1 dụng cụ đang hoạt động'),
              duration: Duration(seconds: 2),
            ),
          );
          return;
        }
        provider.toggleTool(tool);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isOn ? color : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isOn ? color : color.withOpacity(0.5),
            width: 1.5,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: isOn ? Colors.white : color.withOpacity(0.7),
          ),
        ),
      ),
    );
  }

  Widget _buildPanelLayout(BuildContext context, List<RitualTool> activeTools) {
    if (activeTools.isEmpty) {
      return const Center(
        child: Text(
          'Chọn ít nhất 1 dụng cụ ở trên',
          style: TextStyle(color: Colors.grey),
        ),
      );
    }

    // 1 dụng cụ — full screen
    if (activeTools.length == 1) {
      return _panelFor(activeTools.first, compact: false);
    }

    // 2 dụng cụ — 50/50 ngang hoặc dọc tùy hướng màn hình
    if (activeTools.length == 2) {
      final isLandscape =
          MediaQuery.of(context).orientation ==
              Orientation.landscape;
      return isLandscape
          ? Row(
              children: [
                Expanded(
                    child: _panelFor(activeTools[0], compact: true)),
                const SizedBox(width: 10),
                Expanded(
                    child: _panelFor(activeTools[1], compact: true)),
              ],
            )
          : Column(
              children: [
                Expanded(
                    child: _panelFor(activeTools[0], compact: true)),
                const SizedBox(height: 10),
                Expanded(
                    child: _panelFor(activeTools[1], compact: true)),
              ],
            );
    }

    // 3 dụng cụ — 2 trên + 1 dưới giữa
    return Column(
      children: [
        Expanded(
          flex: 3,
          child: Row(
            children: [
              Expanded(child: _panelFor(activeTools[0], compact: true)),
              const SizedBox(width: 10),
              Expanded(child: _panelFor(activeTools[1], compact: true)),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Expanded(
          flex: 2,
          child: _panelFor(activeTools[2], compact: true),
        ),
      ],
    );
  }

  Widget _panelFor(RitualTool tool, {required bool compact}) {
    switch (tool) {
      case RitualTool.mo:
        return GoMoPanel(compact: compact);
      case RitualTool.chuoiHat:
        return ChuoiHatPanel(compact: compact);
      case RitualTool.chuong:
        return ChuongPanel(compact: compact);
    }
  }

  void _confirmEndSession(
      BuildContext context, RitualSessionProvider provider) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Kết thúc phiên lễ?'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Mõ: ${provider.moTapCount} lần gõ'),
            if (provider.isEnabled(RitualTool.chuoiHat))
              Text(
                  'Chuỗi hạt: ${provider.completedRounds} vòng (${provider.currentBead}/${provider.totalBeads} hạt)'),
            if (provider.isEnabled(RitualTool.chuong))
              Text('Chuông: ${provider.chuongTapCount} lần gõ'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Tiếp tục'),
          ),
          FilledButton(
            onPressed: () {
              provider.endSession();
              Navigator.pop(ctx);
              Navigator.pop(context);
            },
            style:
                FilledButton.styleFrom(backgroundColor: AppColors.primary),
            child: const Text('Kết thúc'),
          ),
        ],
      ),
    );
  }
}
