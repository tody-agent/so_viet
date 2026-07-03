import 'package:flutter_test/flutter_test.dart';
import 'package:so_viet/core/utils/lunar_calendar.dart';

void main() {
  group('LunarCalendarUtil - solar/lunar date conversion', () {
    test('solarToLunarDateString converts 1983-11-02 to 1983-09-28 Âm', () {
      final result = LunarCalendarUtil.solarToLunarDateString(1983, 11, 2);
      expect(result, isNotNull);
      expect(result!.lunarDay, 28);
      expect(result.lunarMonth, 9);
      expect(result.lunarYear, 1983);
      expect(result.isLeapMonth, false);
    });

    test('lunarToSolarDate converts Lunar 1983-09-28 to Solar 1983-11-02', () {
      final result = LunarCalendarUtil.lunarToSolarDate(1983, 9, 28);
      expect(result, isNotNull);
      expect(result!.year, 1983);
      expect(result.month, 11);
      expect(result.day, 2);
    });

    test('lunarToSolarDate handles leap month', () {
      // 1984 has a leap 10th month
      final result = LunarCalendarUtil.lunarToSolarDate(1984, 10, 15, isLeapMonth: true);
      expect(result, isNotNull);
      expect(result!.year, 1984);
      expect(result.month, 12);
      expect(result.day, 7);
    });

    test('solarToLunarDateString handles leap month', () {
      final result = LunarCalendarUtil.solarToLunarDateString(1984, 12, 7);
      expect(result, isNotNull);
      expect(result!.lunarMonth, -10); // negative = leap month convention
      expect(result.lunarDay, 15);
      expect(result.isLeapMonth, true);
    });
  });

  group('LunarCalendarUtil - Can Chi year from birth year', () {
    test('getCanChiYear returns Quý Hợi for 1983', () {
      final result = LunarCalendarUtil.getCanChiYear(1983);
      expect(result, 'Quý Hợi');
    });

    test('getCanChiYear returns Giáp Tý for 1984', () {
      final result = LunarCalendarUtil.getCanChiYear(1984);
      expect(result, 'Giáp Tý');
    });

    test('getCanChiYear returns Ất Sửu for 1985', () {
      final result = LunarCalendarUtil.getCanChiYear(1985);
      expect(result, 'Ất Sửu');
    });

    test('getCanChiYear returns Canh Tý for 2020', () {
      final result = LunarCalendarUtil.getCanChiYear(2020);
      expect(result, 'Canh Tý');
    });
  });

  group('LunarCalendarUtil - formatLunarBirthDate', () {
    test('formats a normal lunar date', () {
      final result = LunarCalendarUtil.formatLunarBirthDate(28, 9, 1983);
      expect(result, contains('28'));
      expect(result, contains('9'));
      expect(result, contains('Quý Hợi'));
    });

    test('formats a leap month date', () {
      final result = LunarCalendarUtil.formatLunarBirthDate(15, 10, 1984, isLeapMonth: true);
      expect(result, contains('nhuận'));
    });
  });
}
