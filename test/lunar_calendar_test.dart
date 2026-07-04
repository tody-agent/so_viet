import 'package:flutter_test/flutter_test.dart';
import 'package:so_viet/core/utils/lunar_calendar.dart';

void main() {
  group('LunarCalendarUtil Tests', () {
    test('getLunarInfo converts Solar Date to Lunar Info correctly', () {
      // 2024-02-10 is Lunar New Year (1st Day of 1st Month)
      final solarDate = DateTime(2024, 2, 10);
      final lunarInfo = LunarCalendarUtil.getLunarInfo(solarDate);

      expect(lunarInfo.lunarDay, equals(1));
      expect(lunarInfo.lunarMonth, equals(1));
      expect(lunarInfo.lunarYear, equals(2024));
    });

    test('getLeTietName identifies major lunar festivals', () {
      final name = LunarCalendarUtil.getLeTietName(1, 1);
      expect(name, equals('Tết Nguyên Đán'));

      final wrongName = LunarCalendarUtil.getLeTietName(2, 2);
      expect(wrongName, isNull);
    });

    test('formatLunarDate returns correctly formatted string', () {
      final solarDate = DateTime(2024, 2, 10);
      final lunarInfo = LunarCalendarUtil.getLunarInfo(solarDate);
      final formatted = LunarCalendarUtil.formatLunarDate(lunarInfo);

      expect(formatted, contains('Ngày 1 tháng 1 năm Giáp Thìn'));
    });

    test('isGoodDayFor determines correctness for different life needs', () {
      final solarDate = DateTime(2024, 2, 10); // Day 1 of month 1 lunar
      final isGoodTeTu = LunarCalendarUtil.isGoodDayFor(solarDate, 'te_tu');
      expect(isGoodTeTu, isTrue);

      final solarNguyetKy = DateTime(2024, 2, 14); // Lunar Day 5 (Nguyet Ky)
      final isGoodDongTho = LunarCalendarUtil.isGoodDayFor(solarNguyetKy, 'dong_tho');
      expect(isGoodDongTho, isFalse);
    });

    test('getTrachCatReason returns descriptive reasons', () {
      final solarDate = DateTime(2024, 2, 10);
      final reason = LunarCalendarUtil.getTrachCatReason(solarDate, 'te_tu');
      expect(reason.contains('Cát lành') || reason.contains('Cát'), isTrue);
      expect(reason, contains('Hoàng Đạo'));
    });

    test('getHolidaysForDate returns correct holidays and vias', () {
      // 2024-02-10 is Lunar New Year (1st Day of 1st Month)
      final solarTet = DateTime(2024, 2, 10);
      final holidaysTet = LunarCalendarUtil.getHolidaysForDate(solarTet);
      expect(holidaysTet, contains('Tết Nguyên Đán'));
      expect(holidaysTet, contains('Vía Đức Di Lặc'));

      // A regular day with no holidays
      final normalDay = DateTime(2024, 2, 12);
      final normalHolidays = LunarCalendarUtil.getHolidaysForDate(normalDay);
      expect(normalHolidays, isEmpty);
    });

    test('getUpcomingHolidays returns future occurrences chronologically', () {
      final startDate = DateTime(2024, 2, 10); // Tet
      final upcoming = LunarCalendarUtil.getUpcomingHolidays(startDate, count: 5);
      
      expect(upcoming.length, equals(5));
      expect(upcoming[0].holidayNames, contains('Tết Nguyên Đán'));
      expect(upcoming[0].solarDate, equals(startDate));
      
      // Ensure chronological ordering
      for (int i = 0; i < upcoming.length - 1; i++) {
        expect(upcoming[i].solarDate.isBefore(upcoming[i + 1].solarDate) || 
               upcoming[i].solarDate.isAtSameMomentAs(upcoming[i + 1].solarDate), isTrue);
      }
    });
  });
}

