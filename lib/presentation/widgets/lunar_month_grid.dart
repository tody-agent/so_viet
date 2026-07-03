import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/lunar_calendar.dart';
import '../../l10n/app_localizations.dart';
import '../providers/settings_provider.dart';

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
                  color: isWeekend ? AppColors.primary : AppColors.textMedium,
                ),
              ),
            );
          },
        ),
        const Divider(height: 1, color: AppColors.secondary),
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

            // Xác định màu sắc đường viền và nền dựa trên Trạch Cát
            Color cellBg = isCurrentMonth ? AppColors.paper : AppColors.paper.withOpacity(0.4);
            Color borderClr = Colors.transparent;
            double borderWidth = 1.0;

            if (isCurrentMonth && isGood != null) {
              cellBg = isGood
                  ? Colors.green.withOpacity(0.08)
                  : Colors.red.withOpacity(0.05);
              borderClr = isGood
                  ? Colors.green.withOpacity(0.4)
                  : Colors.red.withOpacity(0.2);
            }

            if (isToday) {
              borderClr = AppColors.primaryLight;
              borderWidth = 1.5;
            }

            if (isSelected) {
              borderClr = AppColors.secondary;
              borderWidth = 2.5;
              if (isCurrentMonth) {
                cellBg = AppColors.surfaceVariant;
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
                            color: AppColors.secondary.withOpacity(0.2),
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
                                  ? (isToday ? AppColors.primary : AppColors.textLight)
                                  : AppColors.textLight.withOpacity(0.5),
                            ),
                          ),
                          if (isSpecialDay && isCurrentMonth)
                            Text(
                              isRam ? '🪷' : (isMongMot ? '🪙' : '✨'),
                              style: TextStyle(fontSize: isCaoTuoi ? 14 : 10),
                            ),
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
                            fontWeight: (isSelected || isSpecialDay) ? FontWeight.bold : FontWeight.w600,
                            color: isCurrentMonth
                                ? (isSpecialDay ? AppColors.primary : AppColors.textDark)
                                : AppColors.textDark.withOpacity(0.3),
                          ),
                        ),
                      ),

                      // Hàng dưới: Can Chi ngày (chế độ Thầy cúng) hoặc dấu hiệu Cát/Hung
                      if (isCurrentMonth)
                        Center(
                          child: isThayCung
                              ? Text(
                                  // Hiển thị Chi của ngày để thầy dễ nhìn nhanh, ví dụ "Dần", "Mão"
                                  info.canChiNgay.split(' ').last,
                                  style: const TextStyle(
                                    fontSize: 9,
                                    color: AppColors.textMedium,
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
