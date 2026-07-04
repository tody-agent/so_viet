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
import '../../data/models/lich_cung.dart';
import '../../l10n/app_localizations.dart';
import '../providers/lich_am_provider.dart';
import '../providers/settings_provider.dart';
import '../providers/lich_cung_provider.dart';
import '../widgets/lunar_month_grid.dart';

class LichAmScreen extends StatefulWidget {
  const LichAmScreen({super.key});

  @override
  State<LichAmScreen> createState() => _LichAmScreenState();
}

class _LichAmScreenState extends State<LichAmScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<LichCungProvider>().loadAllSchedules();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<LichAmProvider>();
    final settings = context.watch<SettingsProvider>();
    final isCaoTuoi = settings.isCaoTuoi;
    final l10n = AppLocalizations.of(context)!;

    final info = provider.currentLunarInfo;
    final leTiet = provider.leTietToday;
    final holidaysToday = LunarCalendarUtil.getHolidaysForDate(provider.selectedDate);
    final vias = LunarCalendarUtil.getNgayViaInMonth(info.lunarMonth);
    final upcomingHolidays = LunarCalendarUtil.getUpcomingHolidays(DateTime.now(), count: 7);
    final allSchedules = context.watch<LichCungProvider>().allSchedules;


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
                                color: AppColors.getPrimary(context),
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
                            selectedColor: AppColors.getPrimary(context),
                            labelStyle: TextStyle(
                              color: isSelected ? Colors.white : AppColors.getTextDark(context),
                              fontSize: isCaoTuoi ? 15 : 12,
                              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                              side: BorderSide(
                                color: isSelected ? AppColors.getSecondary(context) : AppColors.getSecondary(context).withOpacity(0.3),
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
                      color: AppColors.getSurface(context),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.getSecondary(context).withOpacity(0.3)),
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
                      color: AppColors.getSurface(context),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.getSecondary(context), width: 1.5),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Header ngày
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          decoration: BoxDecoration(
                            color: AppColors.getPrimary(context),
                            borderRadius: const BorderRadius.only(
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
                              // Lễ hội & Ngày vía trong ngày
                              if (holidaysToday.isNotEmpty) ...[
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: holidaysToday.map((h) {
                                    final isMajor = LunarCalendarUtil.getLeTietName(info.lunarDay, info.lunarMonth) == h;
                                    return Padding(
                                      padding: const EdgeInsets.only(bottom: 8.0),
                                      child: Row(
                                        children: [
                                          Text(isMajor ? '🏮' : '🪷', style: const TextStyle(fontSize: 16)),
                                          const SizedBox(width: 6),
                                          Expanded(
                                            child: Text(
                                              h,
                                              style: TextStyle(
                                                fontSize: isCaoTuoi ? 16 : 14,
                                                fontWeight: FontWeight.bold,
                                                color: isMajor ? Colors.red.shade800 : AppColors.getPrimary(context),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  }).toList(),
                                ),
                                const SizedBox(height: 10),
                              ],

                              // Can chi
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  _canChiBox(context, l10n.calendarCanChiDay, info.canChiNgay, isCaoTuoi),
                                  _canChiBox(context, l10n.calendarCanChiMonth, info.canChiThang, isCaoTuoi),
                                  _canChiBox(context, l10n.calendarYear('').replaceAll(': ', ''), info.canChiNam, isCaoTuoi),
                                ],
                              ),
                              const SizedBox(height: 12),

                              if (info.tietKhi.isNotEmpty) ...[
                                _infoRow(context, l10n.calendarTietKhi, info.tietKhi, Icons.cloud_outlined, isCaoTuoi),
                                const SizedBox(height: 8),
                              ],

                              _infoRow(context, l10n.calendarTrachCatTitle, trachCatReason, Icons.info_outline, isCaoTuoi,
                                  textColor: isGood ? Colors.green.shade800 : Colors.red.shade800),
                              const SizedBox(height: 12),

                              // Giờ tốt hoàng đạo
                              Text(
                                l10n.calendarHoangDaoTitle,
                                style: TextStyle(
                                  fontSize: isCaoTuoi ? 15 : 13,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.getTextDark(context),
                                ),
                              ),
                              const SizedBox(height: 6),
                              Wrap(
                                spacing: 6,
                                runSpacing: 6,
                                children: gioHoangDaos.map((h) {
                                  return Chip(
                                    backgroundColor: AppColors.getSecondary(context).withOpacity(0.12),
                                    label: Text(h),
                                    side: BorderSide(color: AppColors.getSecondary(context)),
                                    labelStyle: TextStyle(
                                      fontSize: isCaoTuoi ? 13 : 11,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.getPrimary(context),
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
                                  color: AppColors.getPrimary(context),
                                ),
                              ),
                              const SizedBox(height: 8),

                              if (relatedVanKhanIds.isEmpty && relatedSoIds.isEmpty)
                                Text(
                                  l10n.calendarCrossNoLiturgy,
                                  style: TextStyle(fontStyle: FontStyle.italic, color: AppColors.getTextLight(context)),
                                )
                              else ...[
                                if (relatedVanKhanIds.isNotEmpty) ...[
                                  Text(
                                    l10n.calendarCrossPrayerLabel,
                                    style: TextStyle(
                                        fontSize: isCaoTuoi ? 13 : 11,
                                        color: AppColors.getTextMedium(context),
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
                                      color: AppColors.getSurfaceVariant(context).withOpacity(0.4),
                                      child: ListTile(
                                        dense: true,
                                        title: Text(vk.tenBai,
                                            style: TextStyle(
                                                fontSize: isCaoTuoi ? 14 : 12, fontWeight: FontWeight.w600)),
                                        trailing:
                                            Icon(Icons.menu_book_rounded, size: 18, color: AppColors.getPrimary(context)),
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
                                        color: AppColors.getTextMedium(context),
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
                                      color: AppColors.getSurfaceVariant(context).withOpacity(0.4),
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
                                            Icon(Icons.edit_note_rounded, size: 22, color: AppColors.getSecondary(context)),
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
                  const SizedBox(height: 24),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      '📅 LỊCH LỄ SẮP TỚI & TRÁNH TRÙNG LỊCH',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.getPrimary(context),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  if (upcomingHolidays.isEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      child: Center(
                        child: Text(
                          'Không có ngày lễ nào sắp tới trong 90 ngày tới.',
                          style: TextStyle(fontStyle: FontStyle.italic, color: AppColors.getTextLight(context)),
                        ),
                      ),
                    )
                  else
                    ...upcomingHolidays.map((holiday) {
                      final clashingRites = allSchedules.where((lc) =>
                          lc.ngayCung.year == holiday.solarDate.year &&
                          lc.ngayCung.month == holiday.solarDate.month &&
                          lc.ngayCung.day == holiday.solarDate.day).toList();
                      final hasConflict = clashingRites.isNotEmpty;

                      final diff = holiday.solarDate.difference(DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day)).inDays;
                      final countdownStr = diff == 0 ? 'Hôm nay' : (diff == 1 ? 'Ngày mai' : 'Còn $diff ngày');

                      final isMajor = holiday.isMajorFestival;
                      final holidayIcon = isMajor ? '🏮' : '🪷';

                      return Card(
                        margin: const EdgeInsets.only(bottom: 10),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                          side: BorderSide(
                            color: hasConflict 
                                ? Colors.red.shade300 
                                : AppColors.getSecondary(context).withOpacity(0.3),
                            width: hasConflict ? 1.5 : 1.0,
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(holidayIcon, style: const TextStyle(fontSize: 22)),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          holiday.holidayNames.join(', '),
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: isCaoTuoi ? 16 : 14,
                                            color: isMajor ? Colors.red.shade900 : AppColors.getTextDark(context),
                                          ),
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          'Dương lịch: ${DateFormat('dd/MM/yyyy').format(holiday.solarDate)} - Âm lịch: Ngày ${holiday.lunarDay} tháng ${holiday.lunarMonth}',
                                          style: TextStyle(
                                            fontSize: isCaoTuoi ? 13 : 11,
                                            color: AppColors.getTextMedium(context),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: diff == 0 
                                          ? Colors.orange.shade800 
                                          : (isMajor ? Colors.red.shade100 : Colors.amber.shade100),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      countdownStr,
                                      style: TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                        color: diff == 0 
                                            ? Colors.white 
                                            : (isMajor ? Colors.red.shade900 : Colors.amber.shade900),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              if (hasConflict)
                                Container(
                                  margin: const EdgeInsets.only(top: 8),
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: Colors.red.shade50,
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(color: Colors.red.shade200),
                                  ),
                                  child: Row(
                                    children: [
                                      const Icon(Icons.warning_amber_rounded, color: Colors.red, size: 16),
                                      const SizedBox(width: 6),
                                      Expanded(
                                        child: Text(
                                          'Trùng: ' + clashingRites.map((r) => '${r.hoTenChu ?? "Gia chủ"} (${r.ghiChu ?? "Khóa lễ"})').join(', '),
                                          style: TextStyle(
                                            color: Colors.red.shade900,
                                            fontSize: 11,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              const SizedBox(height: 8),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  TextButton.icon(
                                    icon: const Icon(Icons.calendar_month, size: 16),
                                    label: const Text('Xem ngày', style: TextStyle(fontSize: 12)),
                                    onPressed: () {
                                      provider.setDate(holiday.solarDate);
                                    },
                                  ),
                                  const SizedBox(width: 8),
                                  ElevatedButton.icon(
                                    icon: const Icon(Icons.edit_note, size: 16),
                                    label: const Text('Soạn sớ dâng lễ', style: TextStyle(fontSize: 12)),
                                    style: ElevatedButton.styleFrom(
                                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
                                    ),
                                    onPressed: () {
                                      provider.prefillSo('so_001', holiday.solarDate);
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text('Đã chọn ngày cúng là: ${DateFormat('dd/MM/yyyy').format(holiday.solarDate)}'),
                                          duration: const Duration(seconds: 2),
                                        ),
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _canChiBox(BuildContext context, String label, String value, bool isCaoTuoi) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.getSurfaceVariant(context).withOpacity(0.5),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Text(label, style: TextStyle(fontSize: isCaoTuoi ? 12 : 10, color: AppColors.getTextLight(context))),
          const SizedBox(height: 2),
          Text(
            value,
            style: TextStyle(
              fontSize: isCaoTuoi ? 15 : 13,
              fontWeight: FontWeight.bold,
              color: AppColors.getTextDark(context),
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoRow(BuildContext context, String label, String value, IconData icon, bool isCaoTuoi, {Color? textColor}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: isCaoTuoi ? 20 : 16, color: AppColors.getPrimary(context)),
        const SizedBox(width: 6),
        Text(
          '$label: ',
          style: TextStyle(
            fontSize: isCaoTuoi ? 14 : 12,
            fontWeight: FontWeight.bold,
            color: AppColors.getTextMedium(context),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: TextStyle(
              fontSize: isCaoTuoi ? 14 : 12,
              fontWeight: FontWeight.w600,
              color: textColor ?? AppColors.getTextDark(context),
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
