import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/lunar_calendar.dart';
import '../../data/models/lich_cung.dart';
import '../../l10n/app_localizations.dart';
import '../providers/settings_provider.dart';
import '../providers/lich_cung_provider.dart';


class LunarMonthGrid extends StatelessWidget {
  final DateTime selectedDate;
  final String selectedNhuCau;
  final List<DateTime> days;
  final ValueChanged<DateTime> onDateSelected;

  const LunarMonthGrid({
    super.key,
    required this.selectedDate,
    required this.selectedNhuCau,
    required this.days,
    required this.onDateSelected,
  });

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();
    final scheduleProvider = context.watch<LichCungProvider>();
    final allSchedules = scheduleProvider.allSchedules;
    final l10n = AppLocalizations.of(context)!;
    final isVi = l10n.localeName == 'vi';
    final isCaoTuoi = settings.isCaoTuoi;
    final isThayCung = settings.isThayCung;

    // Các ngày trong tuần
    final weekDays = isVi
        ? ['T2', 'T3', 'T4', 'T5', 'T6', 'T7', 'CN']
        : ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

    return Column(
      children: [
        // Hàng tiêu đề thứ trong tuần
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7,
            childAspectRatio: 2,
          ),
          itemCount: 7,
          itemBuilder: (context, index) {
            final dayName = weekDays[index];
            final isWeekend = index >= 5; // T7 và CN
            return Center(
              child: Text(
                dayName,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: isCaoTuoi ? 16 : 13,
                  color: isWeekend ? AppColors.getPrimary(context) : AppColors.getTextMedium(context),
                ),
              ),
            );
          },
        ),
        Divider(height: 1, color: AppColors.getSecondary(context)),
        const SizedBox(height: 4),

        // Lưới các ngày trong tháng
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7,
            childAspectRatio: isCaoTuoi
                ? 0.70
                : (isThayCung ? 0.78 : 0.82), // Điều chỉnh tỷ lệ khung cho vừa chữ
            crossAxisSpacing: 4,
            mainAxisSpacing: 4,
          ),
          itemCount: days.length,
          itemBuilder: (context, index) {
            final date = days[index];
            final info = LunarCalendarUtil.getLunarInfo(date);
            final isCurrentMonth = date.month == selectedDate.month && date.year == selectedDate.year;
            final isSelected = date.day == selectedDate.day && date.month == selectedDate.month && date.year == selectedDate.year;
            final isToday = date.day == DateTime.now().day && date.month == DateTime.now().month && date.year == DateTime.now().year;

            // Kiểm tra Trạch Cát nếu có nhu cầu cụ thể
            bool? isGood;
            if (selectedNhuCau != 'all' && isCurrentMonth) {
              isGood = LunarCalendarUtil.isGoodDayFor(date, selectedNhuCau);
            }

            // Ngày rằm (15) hoặc mồng 1 âm lịch
            final isRam = info.lunarDay == 15;
            final isMongMot = info.lunarDay == 1;
            final hasLeTiet = LunarCalendarUtil.getLeTietName(info.lunarDay, info.lunarMonth) != null;
            final isSpecialDay = isRam || isMongMot || hasLeTiet;

            final holidays = LunarCalendarUtil.getHolidaysForDate(date);
            final hasHoliday = holidays.isNotEmpty;

            final hasConflict = allSchedules.any((lc) =>
                lc.ngayCung.year == date.year &&
                lc.ngayCung.month == date.month &&
                lc.ngayCung.day == date.day);

            // Xác định màu sắc đường viền và nền dựa trên Trạch Cát
            Color cellBg = isCurrentMonth ? AppColors.getPaper(context) : AppColors.getPaper(context).withOpacity(0.4);
            Color borderClr = Colors.transparent;
            double borderWidth = 1.0;

            if (isCurrentMonth) {
              if (hasHoliday) {
                // Festive saffron/amber background
                cellBg = Colors.amber.withOpacity(0.08);
              }
              if (isGood != null) {
                cellBg = isGood
                    ? Colors.green.withOpacity(0.08)
                    : Colors.red.withOpacity(0.05);
                borderClr = isGood
                    ? Colors.green.withOpacity(0.4)
                    : Colors.red.withOpacity(0.2);
              }
            }

            if (isToday) {
              borderClr = AppColors.getPrimary(context); // using getPrimary as primaryLight isn't dynamic
              borderWidth = 1.5;
            }

            if (isSelected) {
              borderClr = AppColors.getSecondary(context);
              borderWidth = 2.5;
              if (isCurrentMonth) {
                cellBg = AppColors.getSurfaceVariant(context);
              }
            }

            // Xác định icon hiển thị
            Widget holidayIcon = const SizedBox.shrink();
            if (isCurrentMonth) {
              if (hasHoliday) {
                final isMajor = holidays.any((h) => LunarCalendarUtil.getLeTietName(info.lunarDay, info.lunarMonth) != null);
                if (isMajor) {
                  holidayIcon = Text('🏮', style: TextStyle(fontSize: isCaoTuoi ? 14 : 10));
                } else {
                  final isPhat = holidays.any((h) => h.contains('Phật') || h.contains('Bồ Tát') || h.contains('Di Lặc') || h.contains('Sư') || h.contains('Đà'));
                  if (isPhat) {
                    holidayIcon = Text('🪷', style: TextStyle(fontSize: isCaoTuoi ? 14 : 10));
                  } else {
                    holidayIcon = Text('👑', style: TextStyle(fontSize: isCaoTuoi ? 14 : 10));
                  }
                }
              } else if (isSpecialDay) {
                holidayIcon = Text(
                  isRam ? '🪷' : (isMongMot ? '🪙' : '✨'),
                  style: TextStyle(fontSize: isCaoTuoi ? 14 : 10),
                );
              }
            }

            return InkWell(
              onTap: () => onDateSelected(date),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                decoration: BoxDecoration(
                  color: cellBg,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: borderClr,
                    width: borderWidth,
                  ),
                  boxShadow: isSelected
                      ? [
                          BoxShadow(
                            color: AppColors.getSecondary(context).withOpacity(0.2),
                            blurRadius: 4,
                            spreadRadius: 1,
                          )
                        ]
                      : null,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Hàng trên: Ngày dương lịch (nhỏ) và chỉ báo đặc biệt (lotus/coin)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '${date.day}',
                            style: TextStyle(
                              fontSize: isCaoTuoi ? 14 : 11,
                              fontWeight: isToday ? FontWeight.bold : FontWeight.normal,
                              color: isCurrentMonth
                                  ? (isToday ? AppColors.getPrimary(context) : AppColors.getTextLight(context))
                                  : AppColors.getTextLight(context).withOpacity(0.5),
                            ),
                          ),
                          holidayIcon,
                        ],
                      ),

                      // Ở giữa: Ngày âm lịch (to, nổi bật)
                      Center(
                        child: Text(
                          // Nếu là ngày 1 âm lịch thì hiện số tháng, ví dụ "1/5", ngược lại hiện ngày
                          info.lunarDay == 1
                              ? '${info.lunarDay}/${info.lunarMonth}'
                              : '${info.lunarDay}',
                          style: TextStyle(
                            fontSize: isCaoTuoi ? 20 : 15,
                            fontWeight: (isSelected || isSpecialDay || hasHoliday) ? FontWeight.bold : FontWeight.w600,
                            color: isCurrentMonth
                                ? (hasHoliday
                                    ? Colors.amber.shade900
                                    : (isSpecialDay ? AppColors.getPrimary(context) : AppColors.getTextDark(context)))
                                : AppColors.getTextDark(context).withOpacity(0.3),
                          ),
                        ),
                      ),

                      // Hàng dưới: Can Chi ngày (chế độ Thầy cúng) hoặc dấu hiệu Cát/Hung
                      if (isCurrentMonth)
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Center(
                              child: isThayCung
                                  ? Text(
                                      // Hiển thị Chi của ngày để thầy dễ nhìn nhanh, ví dụ "Dần", "Mão"
                                      info.canChiNgay.split(' ').last,
                                      style: TextStyle(
                                        fontSize: 9,
                                        color: AppColors.getTextMedium(context),
                                        fontWeight: FontWeight.w500,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    )
                                  : (isGood != null
                                      ? Text(
                                          isGood ? (isVi ? 'Cát' : 'Good') : (isVi ? 'Kỵ' : 'Avoid'),
                                          style: TextStyle(
                                            fontSize: isCaoTuoi ? 11 : 9,
                                            fontWeight: FontWeight.bold,
                                            color: isGood ? Colors.green.shade800 : Colors.red.shade800,
                                          ),
                                        )
                                      : const SizedBox(height: 10)),
                            ),
                            if (hasConflict)
                              Padding(
                                padding: const EdgeInsets.only(top: 2.0),
                                child: Container(
                                  width: 5,
                                  height: 5,
                                  decoration: const BoxDecoration(
                                    color: Colors.red,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                          ],
                        )
                      else
                        const SizedBox(height: 10),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
