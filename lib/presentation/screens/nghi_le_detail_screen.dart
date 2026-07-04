import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/services/tts_service.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/lunar_calendar.dart';
import '../../data/models/nghi_le.dart';
import '../../data/datasources/so_templates_data.dart';
import '../../data/datasources/van_khan_data.dart';
import '../providers/settings_provider.dart';
import '../providers/lich_am_provider.dart';
import 'package:go_router/go_router.dart';

class NghiLeDetailScreen extends StatelessWidget {
  final NghiLe nghiLe;
  const NghiLeDetailScreen({super.key, required this.nghiLe});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();
    return Scaffold(
      appBar: AppBar(
        title: Text(nghiLe.tenNghiLe),
        actions: [
          IconButton(
            icon: const Icon(Icons.volume_up_rounded),
            tooltip: 'Nghe hướng dẫn',
            onPressed: settings.voiceEnabled
                ? () => TtsService.instance.speak(_buildSpeakText())
                : null,
          ),
          IconButton(
            icon: const Icon(Icons.stop_circle_outlined),
            tooltip: 'Dừng đọc',
            onPressed: () => TtsService.instance.stop(),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(settings.defaultPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.primary, AppColors.primaryDark],
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    nghiLe.tenNghiLe,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20 * settings.effectiveTextScale,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    nghiLe.dipCung,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.9),
                      fontSize: 14 * settings.effectiveTextScale,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            if (settings.voiceEnabled)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.success.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  'Bấm nút loa ở góc trên để nghe đọc toàn bộ hướng dẫn nghi lễ bằng giọng nói hệ điều hành.',
                  style: TextStyle(height: 1.5),
                ),
              ),
            const SizedBox(height: 16),
            _infoRow('🕐 Thời gian', nghiLe.thoiGian, settings),
            _infoRow('🧭 Hướng', nghiLe.huongDat, settings),
            const SizedBox(height: 16),
            _section('🍃 Lễ vật chay', nghiLe.leVatChay, settings),
            if (nghiLe.leVatMan.isNotEmpty)
              _section('🍖 Lễ vật mặn', nghiLe.leVatMan, settings),
            if (nghiLe.doMa.isNotEmpty)
              _section('🔥 Đồ mã', nghiLe.doMa, settings),
            const SizedBox(height: 16),
            _sectionTitle('📋 Trình tự cúng', settings),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.paperDark,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.secondary.withOpacity(0.5)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: nghiLe.trinhTuCung
                    .map(
                      (step) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 5),
                        child: Text(
                          step,
                          style: TextStyle(
                            height: 1.6,
                            fontSize: 14 * settings.effectiveTextScale,
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
            const SizedBox(height: 16),
            _section('⚠️ Kiêng kỵ', nghiLe.kiengKy, settings, color: AppColors.warning),
            if (nghiLe.ghiChu.isNotEmpty) ...[
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.info.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppColors.info.withOpacity(0.3)),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.info_outline, color: AppColors.info, size: 20),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        nghiLe.ghiChu,
                        style: TextStyle(
                          fontStyle: FontStyle.italic,
                          fontSize: 14 * settings.effectiveTextScale,
                          height: 1.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
            // --- SỚ ĐI KÈM ---
            if (nghiLe.soTemplateId != null) ...[
              const Divider(height: 32),
              _sectionTitle('📜 Sớ cúng đi kèm', settings),
              const SizedBox(height: 8),
              Builder(
                builder: (context) {
                  final template = SoTemplatesData.all.firstWhere(
                    (t) => t.id == nghiLe.soTemplateId,
                    orElse: () => SoTemplatesData.all.first,
                  );
                  return Card(
                    child: ListTile(
                      leading: const CircleAvatar(
                        backgroundColor: AppColors.secondary,
                        foregroundColor: AppColors.primaryDark,
                        child: Text('📜', style: TextStyle(fontSize: 18)),
                      ),
                      title: Text(template.tenSo, style: const TextStyle(fontWeight: FontWeight.w600)),
                      subtitle: const Text('Soạn, in và gửi sớ điệp'),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () {
                        context.read<LichAmProvider>().prefillSo(template.id, DateTime.now());
                        context.go('/main');
                      },
                    ),
                  );
                },
              ),
            ],

            // --- VĂN KHẤN LIÊN QUAN ---
            if (nghiLe.soTemplateId != null) ...[
              const SizedBox(height: 16),
              _sectionTitle('📿 Bài văn khấn dâng lễ', settings),
              const SizedBox(height: 8),
              Builder(
                builder: (context) {
                  final matchingNhuCau = LunarCalendarUtil.nhuCauViecList.firstWhere(
                    (nc) => nc.soTemplateIds.contains(nghiLe.soTemplateId),
                    orElse: () => LunarCalendarUtil.nhuCauViecList.first,
                  );
                  final relatedVanKhans = VanKhanData.all.where(
                    (vk) => matchingNhuCau.vanKhanIds.contains(vk.id),
                  ).toList();

                  if (relatedVanKhans.isEmpty) {
                    return const SizedBox();
                  }

                  return Column(
                    children: relatedVanKhans.map((vk) {
                      return Card(
                        margin: const EdgeInsets.only(bottom: 8),
                        child: ListTile(
                          leading: const CircleAvatar(
                            backgroundColor: AppColors.primary,
                            foregroundColor: Colors.white,
                            child: Icon(Icons.auto_stories_rounded, size: 20),
                          ),
                          title: Text(vk.tenBai, style: const TextStyle(fontWeight: FontWeight.w600)),
                          subtitle: Text(vk.dipDung.join(' • '), maxLines: 1, overflow: TextOverflow.ellipsis),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () {
                            context.push('/van-khan-detail', extra: vk);
                          },
                        ),
                      );
                    }).toList(),
                  );
                },
              ),
            ],
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  String _buildSpeakText() {
    final leVatChay = nghiLe.leVatChay.join(', ');
    final leVatMan = nghiLe.leVatMan.join(', ');
    final doMa = nghiLe.doMa.join(', ');
    final trinhTu = nghiLe.trinhTuCung.join('. ');
    final kiengKy = nghiLe.kiengKy.join('. ');

    return '${nghiLe.tenNghiLe}. '
        'Dịp cúng: ${nghiLe.dipCung}. '
        'Thời gian phù hợp: ${nghiLe.thoiGian}. '
        'Hướng đặt lễ: ${nghiLe.huongDat}. '
        'Lễ vật chay gồm: $leVatChay. '
        '${leVatMan.isNotEmpty ? 'Lễ vật mặn gồm: $leVatMan. ' : ''}'
        '${doMa.isNotEmpty ? 'Đồ mã gồm: $doMa. ' : ''}'
        'Trình tự cúng như sau: $trinhTu. '
        'Kiêng kỵ: $kiengKy. '
        '${nghiLe.ghiChu.isNotEmpty ? 'Ghi chú thêm: ${nghiLe.ghiChu}.' : ''}';
  }

  Widget _infoRow(String label, String value, SettingsProvider settings) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: settings.isCaoTuoi ? 130 : 110,
              child: Text(
                label,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14 * settings.effectiveTextScale,
                ),
              ),
            ),
            Expanded(
              child: Text(
                value,
                style: TextStyle(fontSize: 14 * settings.effectiveTextScale),
              ),
            ),
          ],
        ),
      );

  Widget _sectionTitle(String t, SettingsProvider settings) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Text(
          t,
          style: TextStyle(
            fontSize: 16 * settings.effectiveTextScale,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
          ),
        ),
      );

  Widget _section(
    String title,
    List<String> items,
    SettingsProvider settings, {
    Color? color,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle(title, settings),
        ...items.map(
          (e) => Padding(
            padding: const EdgeInsets.only(left: 8, bottom: 4),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '• ',
                  style: TextStyle(
                    color: color ?? AppColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Expanded(
                  child: Text(
                    e,
                    style: TextStyle(
                      fontSize: 14 * settings.effectiveTextScale,
                      height: 1.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
