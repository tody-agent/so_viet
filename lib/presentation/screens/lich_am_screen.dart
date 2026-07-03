import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/lunar_calendar.dart';
import '../../data/datasources/van_khan_data.dart';
import '../../data/datasources/so_templates_data.dart';
import '../../data/models/van_khan.dart';
import '../../data/models/so_template.dart';
import '../../l10n/app_localizations.dart';
import '../providers/lich_am_provider.dart';
import '../providers/settings_provider.dart';
import '../widgets/lunar_month_grid.dart';

class LichAmScreen extends StatelessWidget {
  const LichAmScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<LichAmProvider>();
    final settings = context.watch<SettingsProvider>();
    final isCaoTuoi = settings.isCaoTuoi;
    final l10n = AppLocalizations.of(context)!;

    final info = provider.currentLunarInfo;
    final leTiet = provider.leTietToday;
    final vias = LunarCalendarUtil.getNgayViaInMonth(info.lunarMonth);

    // Danh sách các nhu cầu trạch cát
    final nhuCaus = [
      NhuCauItem(key: 'all', ten: l10n.liturgiesFilterAll, icon: '📅'),
      ...LunarCalendarUtil.nhuCauViecList.map((nc) => NhuCauItem(key: nc.key, ten: nc.ten, icon: nc.icon)),
    ];

    final selectedNhuCau = provider.selectedNhuCau;
    final isGood = LunarCalendarUtil.isGoodDayFor(provider.selectedDate, selectedNhuCau);
    final trachCatReason = LunarCalendarUtil.getTrachCatReason(provider.selectedDate, selectedNhuCau);
    final gioHoangDaos = LunarCalendarUtil.getHoangDaoHours(provider.selectedDate);

    // Tìm kiếm các văn khấn & sớ liên quan dựa theo nhu cầu và lễ tiết ngày hôm nay
    List<String> relatedVanKhanIds = [];
    List<String> relatedSoIds = [];

    if (selectedNhuCau != 'all') {
      try {
        final nc = LunarCalendarUtil.nhuCauViecList.firstWhere((x) => x.key == selectedNhuCau);
        relatedVanKhanIds = nc.vanKhanIds;
        relatedSoIds = nc.soTemplateIds;
      } catch (_) {}
    } else {
      if (leTiet != null) {
        if (leTiet.contains('Rằm') || leTiet.contains('Mùng 1') || leTiet.contains('Tết') || leTiet.contains('Công')) {
          relatedVanKhanIds = ['vk_001', 'vk_002'];
          relatedSoIds = ['so_001', 'so_005'];
        }
      } else if (info.lunarDay == 1 || info.lunarDay == 15) {
        relatedVanKhanIds = ['vk_001', 'vk_002'];
        relatedSoIds = ['so_001', 'so_005'];
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.calendarTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.today),
            tooltip: l10n.calendarToday,
            onPressed: provider.today,
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: SingleChildScrollView(
              padding: EdgeInsets.all(settings.defaultPadding),
              child: Column(
                children: [
                  // 1. Thanh chọn ngày
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.chevron_left),
                        onPressed: provider.previousDay,
                      ),
                      Expanded(
                        child: InkWell(
                          onTap: () async {
                            final d = await showDatePicker(
                              context: context,
                              initialDate: provider.selectedDate,
                              firstDate: DateTime(2020),
                              lastDate: DateTime(2030),
                            );
                            if (d != null) provider.setDate(d);
                          },
                          child: Center(
                            child: Text(
                              DateFormat('EEEE, dd/MM/yyyy', Localizations.localeOf(context).languageCode).format(provider.selectedDate),
                              style: TextStyle(
                                fontSize: isCaoTuoi ? 18 : 16,
                                fontWeight: FontWeight.w600,
                                color: AppColors.primaryDark,
                              ),
                            ),
                          ),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.chevron_right),
                        onPressed: provider.nextDay,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // 2. Bộ lọc nhu cầu công việc
                  SizedBox(
                    height: isCaoTuoi ? 52 : 44,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: nhuCaus.length,
                      itemBuilder: (context, index) {
                        final nc = nhuCaus[index];
                        final isSelected = selectedNhuCau == nc.key;
                        return Padding(
                          padding: const EdgeInsets.only(right: 8.0),
                          child: ChoiceChip(
                            label: Text('${nc.icon} ${nc.ten}'),
                            selected: isSelected,
                            onSelected: (selected) {
                              if (selected) {
                                provider.setSelectedNhuCau(nc.key);
                              }
                            },
                            selectedColor: AppColors.primary,
                            labelStyle: TextStyle(
                              color: isSelected ? Colors.white : AppColors.textDark,
                              fontSize: isCaoTuoi ? 15 : 12,
                              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                              side: BorderSide(
                                color: isSelected ? AppColors.secondary : AppColors.secondary.withOpacity(0.3),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 12),

                  // 3. Lưới lịch tháng
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.secondary.withOpacity(0.3)),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                    child: LunarMonthGrid(
                      selectedDate: provider.selectedDate,
                      selectedNhuCau: selectedNhuCau,
                      days: provider.getDaysInMonthView(),
                      onDateSelected: provider.setDate,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // 4. Panel chi tiết ngày được chọn
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.secondary, width: 1.5),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Header ngày
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          decoration: const BoxDecoration(
                            color: AppColors.primary,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(14),
                              topRight: Radius.circular(14),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      l10n.calendarMonth(info.isLeapMonth
                                          ? '${-info.lunarMonth} ${l10n.calendarLeapMonth}'
                                          : info.lunarMonth.toString()),
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: isCaoTuoi ? 18 : 15,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      '${l10n.homeSolarLabel}: ${DateFormat('dd/MM/yyyy').format(provider.selectedDate)}',
                                      style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: isCaoTuoi ? 13 : 11),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: isGood ? Colors.green.shade800 : Colors.red.shade800,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  isGood ? l10n.calendarGoodDay : l10n.calendarBadDay,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Lễ tiết đặc biệt
                              if (leTiet != null) ...[
                                Text(
                                  '🎊 Lễ tiết: $leTiet',
                                  style: TextStyle(
                                    fontSize: isCaoTuoi ? 16 : 14,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.primaryLight,
                                  ),
                                ),
                                const SizedBox(height: 10),
                              ],

                              // Can chi
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  _canChiBox(l10n.calendarCanChiDay, info.canChiNgay, isCaoTuoi),
                                  _canChiBox(l10n.calendarCanChiMonth, info.canChiThang, isCaoTuoi),
                                  _canChiBox(l10n.calendarYear('').replaceAll(': ', ''), info.canChiNam, isCaoTuoi),
                                ],
                              ),
                              const SizedBox(height: 12),

                              if (info.tietKhi.isNotEmpty) ...[
                                _infoRow(l10n.calendarTietKhi, info.tietKhi, Icons.cloud_outlined, isCaoTuoi),
                                const SizedBox(height: 8),
                              ],

                              _infoRow(l10n.calendarTrachCatTitle, trachCatReason, Icons.info_outline, isCaoTuoi,
                                  textColor: isGood ? Colors.green.shade800 : Colors.red.shade800),
                              const SizedBox(height: 12),

                              // Giờ tốt hoàng đạo
                              Text(
                                l10n.calendarHoangDaoTitle,
                                style: TextStyle(
                                  fontSize: isCaoTuoi ? 15 : 13,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.textDark,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Wrap(
                                spacing: 6,
                                runSpacing: 6,
                                children: gioHoangDaos.map((h) {
                                  return Chip(
                                    backgroundColor: AppColors.secondary.withOpacity(0.12),
                                    label: Text(h),
                                    side: const BorderSide(color: AppColors.secondary),
                                    labelStyle: TextStyle(
                                      fontSize: isCaoTuoi ? 13 : 11,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.primaryDark,
                                    ),
                                    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 0),
                                  );
                                }).toList(),
                              ),

                              const SizedBox(height: 16),
                              const Divider(height: 1),
                              const SizedBox(height: 12),

                              // Phần liên kết chéo
                              Text(
                                l10n.calendarCrossLiturgyTitle,
                                style: TextStyle(
                                  fontSize: isCaoTuoi ? 15 : 13,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.primaryDark,
                                ),
                              ),
                              const SizedBox(height: 8),

                              if (relatedVanKhanIds.isEmpty && relatedSoIds.isEmpty)
                                Text(
                                  l10n.calendarCrossNoLiturgy,
                                  style: const TextStyle(fontStyle: FontStyle.italic, color: AppColors.textLight),
                                )
                              else ...[
                                if (relatedVanKhanIds.isNotEmpty) ...[
                                  Text(
                                    l10n.calendarCrossPrayerLabel,
                                    style: TextStyle(
                                        fontSize: isCaoTuoi ? 13 : 11,
                                        color: AppColors.textMedium,
                                        fontWeight: FontWeight.bold),
                                  ),
                                  const SizedBox(height: 4),
                                  ...relatedVanKhanIds.map((vkId) {
                                    final vk = VanKhanData.all.firstWhere(
                                      (v) => v.id == vkId,
                                      orElse: () => VanKhan(
                                        id: vkId,
                                        tenBai: 'Văn khấn liên quan',
                                        phanLoai: 'khac',
                                        dipDung: [],
                                        leVat: [],
                                        noiDung: '',
                                        huongDanDoc: '',
                                        kiengKy: [],
                                        nguonThamKhao: '',
                                      ),
                                    );
                                    if (vk.noiDung.isEmpty) return const SizedBox.shrink();
                                    return Card(
                                      margin: const EdgeInsets.only(bottom: 6),
                                      color: AppColors.surfaceVariant.withOpacity(0.4),
                                      child: ListTile(
                                        dense: true,
                                        title: Text(vk.tenBai,
                                            style: TextStyle(
                                                fontSize: isCaoTuoi ? 14 : 12, fontWeight: FontWeight.w600)),
                                        trailing:
                                            const Icon(Icons.menu_book_rounded, size: 18, color: AppColors.primary),
                                        onTap: () {
                                          context.push('/van-khan-detail', extra: vk);
                                        },
                                      ),
                                    );
                                  }),
                                  const SizedBox(height: 8),
                                ],

                                if (relatedSoIds.isNotEmpty) ...[
                                  Text(
                                    l10n.calendarCrossSoLabel,
                                    style: TextStyle(
                                        fontSize: isCaoTuoi ? 13 : 11,
                                        color: AppColors.textMedium,
                                        fontWeight: FontWeight.bold),
                                  ),
                                  const SizedBox(height: 4),
                                  ...relatedSoIds.map((soId) {
                                    final template = SoTemplatesData.all.firstWhere(
                                      (t) => t.id == soId,
                                      orElse: () => SoTemplate(
                                        id: soId,
                                        tenSo: 'Sớ liên quan',
                                        loaiSo: 'khac',
                                        moTa: '',
                                        noiDungHanViet: '',
                                        noiDungNghiaViet: '',
                                        placeholders: [],
                                        huongDanSuDung: '',
                                      ),
                                    );
                                    if (template.noiDungHanViet.isEmpty) return const SizedBox.shrink();
                                    return Card(
                                      margin: const EdgeInsets.only(bottom: 6),
                                      color: AppColors.surfaceVariant.withOpacity(0.4),
                                      child: ListTile(
                                        dense: true,
                                        title: Text(template.tenSo,
                                            style: TextStyle(
                                                fontSize: isCaoTuoi ? 14 : 12, fontWeight: FontWeight.w600)),
                                        subtitle: Text(template.moTa,
                                            style: const TextStyle(fontSize: 10),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis),
                                        trailing:
                                            const Icon(Icons.edit_note_rounded, size: 22, color: AppColors.secondaryDark),
                                        onTap: () {
                                          provider.prefillSo(soId, provider.selectedDate);
                                          ScaffoldMessenger.of(context).showSnackBar(
                                            SnackBar(
                                              content: Text(l10n.calendarCrossSoPrefilled(template.tenSo,
                                                  DateFormat('dd/MM/yyyy').format(provider.selectedDate))),
                                              duration: const Duration(seconds: 2),
                                            ),
                                          );
                                        },
                                      ),
                                    );
                                  }),
                                ],
                              ],
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (vias.isNotEmpty) ...[
                    const SizedBox(height: 20),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        l10n.calendarVias,
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.primaryDark),
                      ),
                    ),
                    const SizedBox(height: 8),
                    ...vias.map((v) => Card(
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: AppColors.secondary.withOpacity(0.2),
                              child: Text('${v.ngayAm}', style: const TextStyle(fontWeight: FontWeight.bold)),
                            ),
                            title: Text(v.tenLe),
                            subtitle: Text(l10n.calendarViaDetail(v.ngayAm.toString(), info.lunarMonth.toString())),
                          ),
                        )),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _canChiBox(String label, String value, bool isCaoTuoi) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.surfaceVariant.withOpacity(0.5),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Text(label, style: TextStyle(fontSize: isCaoTuoi ? 12 : 10, color: AppColors.textLight)),
          const SizedBox(height: 2),
          Text(
            value,
            style: TextStyle(
              fontSize: isCaoTuoi ? 15 : 13,
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoRow(String label, String value, IconData icon, bool isCaoTuoi, {Color? textColor}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: isCaoTuoi ? 20 : 16, color: AppColors.primary),
        const SizedBox(width: 6),
        Text(
          '$label: ',
          style: TextStyle(
            fontSize: isCaoTuoi ? 14 : 12,
            fontWeight: FontWeight.bold,
            color: AppColors.textMedium,
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: TextStyle(
              fontSize: isCaoTuoi ? 14 : 12,
              fontWeight: FontWeight.w600,
              color: textColor ?? AppColors.textDark,
            ),
          ),
        ),
      ],
    );
  }
}

class NhuCauItem {
  final String key;
  final String ten;
  final String icon;
  const NhuCauItem({required this.key, required this.ten, required this.icon});
}
