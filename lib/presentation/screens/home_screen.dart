import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/lunar_calendar.dart';
import '../../data/datasources/van_khan_data.dart';
import '../../data/datasources/nghi_le_data.dart';
import '../../data/datasources/so_templates_data.dart';
import '../../data/models/lich_cung.dart';
import '../../l10n/app_localizations.dart';
import '../providers/lich_am_provider.dart';
import '../providers/settings_provider.dart';
import '../providers/lich_cung_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final lunar = context.watch<LichAmProvider>();
    final settings = context.watch<SettingsProvider>();
    final lunarInfo = lunar.currentLunarInfo;
    final featured = VanKhanData.getFeatured().take(5).toList();
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.homeTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => context.push('/settings'),
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildLunarCard(context, lunarInfo, lunar.leTietToday, l10n),
                  const SizedBox(height: 20),
                  _buildQuickActions(context, l10n),
                  _buildUpcomingSchedulesWidget(context, settings),
                  const SizedBox(height: 24),
                  _buildSectionTitle(context, l10n.homeLiturgyPopular),
                  const SizedBox(height: 12),
                  ...featured.map((vk) => _vanKhanTile(context, vk)),
                  const SizedBox(height: 24),
                  _buildSectionTitle(context, l10n.homeLiturgyReference),
                  const SizedBox(height: 12),
                  ...NghiLeData.all.take(3).map((nl) => _nghiLeTile(context, nl)),
                  const SizedBox(height: 24),
                  _disclaimerBox(context),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLunarCard(BuildContext context, LunarInfo info, String? leTet, AppLocalizations l10n) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.getPrimary(context), AppColors.getSecondary(context)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.getPrimary(context).withOpacity(0.2),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text('📅', style: TextStyle(fontSize: 28)),
              const SizedBox(width: 8),
              Text(
                l10n.homeToday,
                style: TextStyle(color: Colors.white.withOpacity(0.9), fontSize: 14),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            LunarCalendarUtil.formatLunarDate(info),
            style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            '${info.solarDate.day}/${info.solarDate.month}/${info.solarDate.year} (${l10n.homeSolarLabel})',
            style: TextStyle(color: Colors.white.withOpacity(0.85), fontSize: 13),
          ),
          if (info.tietKhi.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text('${l10n.homeTietKhi}: ${info.tietKhi}', style: const TextStyle(color: AppColors.secondary, fontSize: 13)),
          ],
          if (leTet != null) ...[
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(color: AppColors.secondary, borderRadius: BorderRadius.circular(20)),
              child: Text('🎊 $leTet', style: const TextStyle(color: AppColors.primaryDark, fontWeight: FontWeight.bold)),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context, AppLocalizations l10n) {
    final actions = [
      ('📜', l10n.homeQuickActionLapSo, 2),
      ('📿', l10n.homeQuickActionVanKhan, 1),
      ('🏯', l10n.homeQuickActionNghiLe, -1),
      ('🌙', l10n.homeQuickActionLich, 3),
    ];
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: actions.map((a) {
          final isLast = a == actions.last;
          return Expanded(
            child: Padding(
              padding: EdgeInsets.only(right: isLast ? 0.0 : 12.0),
              child: InkWell(
                onTap: () {
                  if (a.$3 == -1) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(l10n.homeLiturgyInTab)),
                    );
                  } else {
                    context.read<LichAmProvider>().setTabIndex(a.$3);
                  }
                },
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.getSurface(context),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.getSecondary(context).withOpacity(0.4)),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 12),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(a.$1, style: const TextStyle(fontSize: 28)),
                      const SizedBox(height: 6),
                      Text(
                        a.$2,
                        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String t) => Text(
        t,
        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.getPrimary(context)),
      );

  Widget _vanKhanTile(BuildContext context, vk) {
    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: AppColors.getPrimary(context),
          foregroundColor: Colors.white,
          child: const Icon(Icons.auto_stories_rounded, size: 22),
        ),
        title: Text(vk.tenBai, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(vk.dipDung.join(' • '), maxLines: 1, overflow: TextOverflow.ellipsis),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => context.push('/van-khan-detail', extra: vk),
      ),
    );
  }

  Widget _nghiLeTile(BuildContext context, nl) {
    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: AppColors.getSecondary(context),
          foregroundColor: Colors.white,
          child: const Text('🏯', style: TextStyle(fontSize: 22)),
        ),
        title: Text(nl.tenNghiLe, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(nl.dipCung, maxLines: 1, overflow: TextOverflow.ellipsis),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => context.push('/nghi-le-detail', extra: nl),
      ),
    );
  }

  Widget _disclaimerBox(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.getSecondary(context).withOpacity(0.15),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.getSecondary(context).withOpacity(0.5)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.info_outline, color: AppColors.getSecondary(context), size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              AppConstants.disclaimer,
              style: TextStyle(fontSize: 12, color: AppColors.getTextMedium(context), fontStyle: FontStyle.italic),
            ),
          ),
        ],
      ),
    );
  }



  Widget _buildUpcomingSchedulesWidget(BuildContext context, SettingsProvider settings) {
    final scheduleProvider = context.watch<LichCungProvider>();
    final schedules = scheduleProvider.upcomingSchedules;
    final l10n = AppLocalizations.of(context)!;
    final isVi = l10n.localeName == 'vi';

    if (schedules.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 24),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              isVi ? '📅 LỊCH LỄ SẮP TỚI (7 NGÀY CẬN KỀ)' : '📅 UPCOMING RITES (NEXT 7 DAYS)',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.getPrimary(context),
                letterSpacing: 0.5,
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.getPrimary(context).withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                isVi ? '${schedules.length} lễ' : '${schedules.length} rites',
                style: TextStyle(
                  color: AppColors.getPrimary(context),
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: schedules.length,
          itemBuilder: (context, index) {
            final sc = schedules[index];
            return _buildUpcomingScheduleCard(context, sc, settings, l10n);
          },
        ),
      ],
    );
  }

  Widget _buildUpcomingScheduleCard(BuildContext context, LichCung sc, SettingsProvider settings, AppLocalizations l10n) {
    final isVi = l10n.localeName == 'vi';
    final formattedDate = DateFormat('HH:mm - EEEE, dd/MM', l10n.localeName).format(sc.ngayCung);
    final lunarInfo = LunarCalendarUtil.getLunarInfo(sc.ngayCung);
    final lunarStr = LunarCalendarUtil.formatLunarDate(lunarInfo);

    String templateName = isVi ? 'Không dùng sớ' : 'No petition';
    if (sc.soTemplateId != null) {
      try {
        templateName = SoTemplatesData.all.firstWhere((t) => t.id == sc.soTemplateId).tenSo;
      } catch (_) {}
    }

    String vanKhanName = isVi ? 'Không dùng bài khấn' : 'No liturgy';
    if (sc.vanKhanId != null) {
      try {
        vanKhanName = VanKhanData.all.firstWhere((v) => v.id == sc.vanKhanId).tenBai;
      } catch (_) {}
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: AppColors.getSecondary(context).withOpacity(0.2)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.access_time_filled, color: AppColors.getSecondary(context), size: 18),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    isVi
                        ? '$formattedDate (Âm lịch: $lunarStr)'
                        : '$formattedDate (Lunar: $lunarStr)',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: AppColors.getPrimary(context),
                      fontSize: 14 * settings.effectiveTextScale,
                    ),
                  ),
                ),
              ],
            ),
            const Divider(height: 16),
            Text(
              '${isVi ? "Tín chủ" : "Devotee"}: ${sc.hoTenChu ?? "N/A"}',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 15 * settings.effectiveTextScale,
                color: AppColors.getTextDark(context),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '${isVi ? "Địa chỉ" : "Address"}: ${sc.diaChi ?? "N/A"}',
              style: TextStyle(
                fontSize: 13 * settings.effectiveTextScale,
                color: AppColors.getTextMedium(context),
              ),
            ),
            if (sc.ghiChu != null && sc.ghiChu!.isNotEmpty) ...[
              const SizedBox(height: 6),
              Text(
                '${isVi ? "📝 Ghi chú" : "📝 Note"}: ${sc.ghiChu}',
                style: TextStyle(
                  fontSize: 13 * settings.effectiveTextScale,
                  color: AppColors.getTextMedium(context),
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.getSurfaceVariant(context).withOpacity(0.3),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppColors.getSecondary(context).withOpacity(0.15)),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '📜 ${isVi ? "Sớ" : "Petition"}: $templateName',
                          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '📿 ${isVi ? "Bài khấn" : "Liturgy"}: $vanKhanName',
                          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                if (sc.soTemplateId != null)
                  ElevatedButton.icon(
                    icon: const Icon(Icons.print_rounded, size: 16),
                    label: Text(isVi ? 'In Sớ' : 'Print Petition'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.success,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                      minimumSize: Size.zero,
                    ),
                    onPressed: () {
                      final lunarProvider = context.read<LichAmProvider>();
                      lunarProvider.prefillSoWithCustomer(
                        sc.soTemplateId!,
                        sc.ngayCung,
                        sc.khachHangId,
                      );
                    },
                  ),
                const SizedBox(width: 8),
                if (sc.vanKhanId != null)
                  ElevatedButton.icon(
                    icon: const Icon(Icons.menu_book_rounded, size: 16),
                    label: Text(isVi ? 'Đọc Khấn' : 'Read Liturgy'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.getPrimary(context),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                      minimumSize: Size.zero,
                    ),
                    onPressed: () {
                      try {
                        final vk = VanKhanData.all.firstWhere((v) => v.id == sc.vanKhanId);
                        context.push('/van-khan-detail', extra: vk);
                      } catch (_) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(isVi ? 'Không tìm thấy bài văn khấn này.' : 'Liturgy not found.')),
                        );
                      }
                    },
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
