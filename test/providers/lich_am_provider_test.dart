import 'package:flutter_test/flutter_test.dart';

import 'package:so_viet/presentation/providers/lich_am_provider.dart';

void main() {
  late LichAmProvider provider;

  setUp(() {
    provider = LichAmProvider();
  });

  // ═══════════════════════════════════════════════════════
  // getDaysInMonthView
  // ═══════════════════════════════════════════════════════

  group('getDaysInMonthView', () {
    test('returns exactly 42 days', () {
      final days = provider.getDaysInMonthView();
      expect(days.length, 42);
    });

    test('first day is always a Monday (weekday == 1)', () {
      final days = provider.getDaysInMonthView();
      expect(days.first.weekday, DateTime.monday);
    });

    test('last day is always a Sunday (weekday == 7)', () {
      final days = provider.getDaysInMonthView();
      expect(days.last.weekday, DateTime.sunday);
    });

    test('days are consecutive', () {
      final days = provider.getDaysInMonthView();
      for (int i = 1; i < days.length; i++) {
        expect(
          days[i].difference(days[i - 1]).inDays,
          1,
          reason: 'Day at index $i should be 1 day after index ${i - 1}',
        );
      }
    });

    test('contains the first day of the selected month', () {
      final selectedDate = provider.selectedDate;
      final firstOfMonth = DateTime(selectedDate.year, selectedDate.month, 1);
      final days = provider.getDaysInMonthView();
      expect(days.contains(firstOfMonth), true);
    });

    test('works for a month starting on Monday (e.g. July 2029)', () {
      // July 2029 starts on a Sunday — backfill 6 days
      // Let's use a date where month starts on Monday
      provider.setDate(DateTime(2024, 1, 15)); // Jan 2024 starts Mon
      final days = provider.getDaysInMonthView();
      expect(days.length, 42);
      expect(days.first.weekday, DateTime.monday);
      // January 1, 2024 is Monday, so first day should be Jan 1
      expect(days.first, DateTime(2024, 1, 1));
    });

    test('works for a month starting on Sunday (e.g. Sep 2025)', () {
      // September 2025 starts on Monday
      // Let's use a month that starts on Sunday
      provider.setDate(DateTime(2026, 3, 15)); // March 2026 starts Sunday
      final days = provider.getDaysInMonthView();
      expect(days.length, 42);
      expect(days.first.weekday, DateTime.monday);
      // Sunday - 1 = 6 days back, so first day is Monday Feb 23, 2026
      expect(days.first, DateTime(2026, 2, 23));
    });
  });

  // ═══════════════════════════════════════════════════════
  // Day & Month navigation
  // ═══════════════════════════════════════════════════════

  group('nextDay / previousDay', () {
    test('nextDay advances by 1 day', () {
      final startDate = provider.selectedDate;
      provider.nextDay();
      expect(
        provider.selectedDate.difference(startDate).inDays,
        1,
      );
    });

    test('previousDay goes back by 1 day', () {
      final startDate = provider.selectedDate;
      provider.previousDay();
      expect(
        startDate.difference(provider.selectedDate).inDays,
        1,
      );
    });

    test('nextDay then previousDay returns to original date', () {
      final startDate = provider.selectedDate;
      provider.nextDay();
      provider.previousDay();
      expect(provider.selectedDate.year, startDate.year);
      expect(provider.selectedDate.month, startDate.month);
      expect(provider.selectedDate.day, startDate.day);
    });
  });

  group('nextMonth / previousMonth', () {
    test('nextMonth moves to first day of next month', () {
      provider.setDate(DateTime(2026, 3, 15));
      provider.nextMonth();
      expect(provider.selectedDate, DateTime(2026, 4, 1));
    });

    test('previousMonth moves to first day of previous month', () {
      provider.setDate(DateTime(2026, 3, 15));
      provider.previousMonth();
      expect(provider.selectedDate, DateTime(2026, 2, 1));
    });

    test('nextMonth from December goes to January of next year', () {
      provider.setDate(DateTime(2026, 12, 20));
      provider.nextMonth();
      expect(provider.selectedDate, DateTime(2027, 1, 1));
    });

    test('previousMonth from January goes to December of previous year', () {
      provider.setDate(DateTime(2026, 1, 10));
      provider.previousMonth();
      expect(provider.selectedDate, DateTime(2025, 12, 1));
    });
  });

  group('today', () {
    test('resets to current date', () {
      provider.setDate(DateTime(2020, 1, 1));
      provider.today();
      final now = DateTime.now();
      expect(provider.selectedDate.year, now.year);
      expect(provider.selectedDate.month, now.month);
      expect(provider.selectedDate.day, now.day);
    });
  });

  // ═══════════════════════════════════════════════════════
  // prefillSo & clearPrefill
  // ═══════════════════════════════════════════════════════

  group('prefillSo', () {
    test('sets tabIndex to 2', () {
      provider.prefillSo('so_test_001', DateTime(2026, 8, 1));
      expect(provider.currentTabIndex, 2);
    });

    test('saves templateId', () {
      provider.prefillSo('so_test_001', DateTime(2026, 8, 1));
      expect(provider.prefilledSoTemplateId, 'so_test_001');
    });

    test('saves date', () {
      final date = DateTime(2026, 8, 1);
      provider.prefillSo('so_test_001', date);
      expect(provider.prefilledDate, date);
    });

    test('clears khachHangId', () {
      // First set a customer via prefillSoWithCustomer
      provider.prefillSoWithCustomer('so_001', DateTime(2026, 8, 1), 42);
      expect(provider.prefilledKhachHangId, 42);

      // Now call prefillSo which should clear khachHangId
      provider.prefillSo('so_002', DateTime(2026, 9, 1));
      expect(provider.prefilledKhachHangId, isNull);
    });
  });

  group('prefillSoWithCustomer', () {
    test('saves templateId, date, and khachHangId', () {
      final date = DateTime(2026, 7, 20);
      provider.prefillSoWithCustomer('so_kh_001', date, 99);
      expect(provider.prefilledSoTemplateId, 'so_kh_001');
      expect(provider.prefilledDate, date);
      expect(provider.prefilledKhachHangId, 99);
      expect(provider.currentTabIndex, 2);
    });
  });

  group('clearPrefill', () {
    test('resets all prefilled fields', () {
      provider.prefillSoWithCustomer('so_001', DateTime(2026, 8, 1), 5);
      provider.clearPrefill();
      expect(provider.prefilledSoTemplateId, isNull);
      expect(provider.prefilledDate, isNull);
      expect(provider.prefilledKhachHangId, isNull);
    });
  });

  // ═══════════════════════════════════════════════════════
  // Van Khan prefill
  // ═══════════════════════════════════════════════════════

  group('prefillVanKhan', () {
    test('sets vanKhanId and tabIndex to 1', () {
      provider.prefillVanKhan('vk_003');
      expect(provider.prefilledVanKhanId, 'vk_003');
      expect(provider.currentTabIndex, 1);
    });
  });

  group('clearPrefillVanKhan', () {
    test('resets vanKhanId', () {
      provider.prefillVanKhan('vk_003');
      provider.clearPrefillVanKhan();
      expect(provider.prefilledVanKhanId, isNull);
    });
  });

  // ═══════════════════════════════════════════════════════
  // setDate & setSelectedNhuCau
  // ═══════════════════════════════════════════════════════

  group('setDate', () {
    test('changes selected date and notifies listeners', () {
      var notified = false;
      provider.addListener(() => notified = true);

      final date = DateTime(2026, 12, 25);
      provider.setDate(date);
      expect(provider.selectedDate, date);
      expect(notified, true);
    });
  });

  group('setSelectedNhuCau', () {
    test('changes nhu cau filter', () {
      provider.setSelectedNhuCau('cung_gia_tien');
      expect(provider.selectedNhuCau, 'cung_gia_tien');
    });
  });

  group('setTabIndex', () {
    test('changes current tab index', () {
      provider.setTabIndex(1);
      expect(provider.currentTabIndex, 1);
    });
  });

  // ═══════════════════════════════════════════════════════
  // Listener notifications
  // ═══════════════════════════════════════════════════════

  group('notifyListeners', () {
    test('nextDay notifies listeners', () {
      var count = 0;
      provider.addListener(() => count++);
      provider.nextDay();
      expect(count, 1);
    });

    test('previousMonth notifies listeners', () {
      var count = 0;
      provider.addListener(() => count++);
      provider.previousMonth();
      expect(count, 1);
    });

    test('prefillSo notifies listeners', () {
      var count = 0;
      provider.addListener(() => count++);
      provider.prefillSo('so_001', DateTime(2026, 1, 1));
      expect(count, 1);
    });

    test('clearPrefill does NOT notify listeners', () {
      // clearPrefill() does not call notifyListeners()
      var count = 0;
      provider.addListener(() => count++);
      provider.clearPrefill();
      expect(count, 0);
    });
  });
}
