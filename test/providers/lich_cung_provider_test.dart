import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:so_viet/data/models/lich_cung.dart';
import 'package:so_viet/presentation/providers/lich_cung_provider.dart';

import '../helpers/test_helpers.dart';

void main() {
  late MockDatabaseHelper mockDb;
  late LichCungProvider provider;

  setUpAll(() {
    registerFallbackValue(createTestLichCung());
    registerFallbackValue(DateTime.now());
  });

  setUp(() {
    mockDb = createMockDb();
    provider = LichCungProvider(db: mockDb);
  });

  // ═══════════════════════════════════════════════════════
  // loadUpcomingSchedules
  // ═══════════════════════════════════════════════════════

  group('loadUpcomingSchedules', () {
    test('loads upcoming schedules from mock DB', () async {
      final testList = [
        createTestLichCung(id: 1, khachHangId: 1, soTemplateId: 'so_001'),
        createTestLichCung(id: 2, khachHangId: 2, soTemplateId: 'so_002'),
      ];

      when(() => mockDb.getUpcomingLichCung(any(), any()))
          .thenAnswer((_) async => testList);

      await provider.loadUpcomingSchedules();

      expect(provider.upcomingSchedules.length, 2);
      expect(provider.upcomingSchedules[0].id, 1);
      expect(provider.upcomingSchedules[1].id, 2);
    });

    test('loads empty list when DB returns empty', () async {
      when(() => mockDb.getUpcomingLichCung(any(), any()))
          .thenAnswer((_) async => <LichCung>[]);

      await provider.loadUpcomingSchedules();
      expect(provider.upcomingSchedules, isEmpty);
    });

    test('handles DB error gracefully', () async {
      when(() => mockDb.getUpcomingLichCung(any(), any()))
          .thenThrow(Exception('DB error'));

      await provider.loadUpcomingSchedules();
      expect(provider.upcomingSchedules, isEmpty);
    });

    test('notifies listeners', () async {
      when(() => mockDb.getUpcomingLichCung(any(), any()))
          .thenAnswer((_) async => [createTestLichCung(id: 1)]);

      var notified = false;
      provider.addListener(() => notified = true);
      await provider.loadUpcomingSchedules();
      expect(notified, true);
    });

    test('calls getUpcomingLichCung with date range on DB', () async {
      when(() => mockDb.getUpcomingLichCung(any(), any()))
          .thenAnswer((_) async => []);

      await provider.loadUpcomingSchedules();

      verify(() => mockDb.getUpcomingLichCung(any(), any())).called(2);
    });
  });

  // ═══════════════════════════════════════════════════════
  // loadSchedulesForCustomer
  // ═══════════════════════════════════════════════════════

  group('loadSchedulesForCustomer', () {
    test('loads schedules for a specific customer', () async {
      final testList = [
        createTestLichCung(id: 1, khachHangId: 5),
        createTestLichCung(id: 2, khachHangId: 5),
      ];

      when(() => mockDb.getLichCungByKhachHang(5))
          .thenAnswer((_) async => testList);

      await provider.loadSchedulesForCustomer(5);

      expect(provider.customerSchedules.length, 2);
      expect(provider.customerSchedules[0].khachHangId, 5);
    });

    test('handles DB error gracefully', () async {
      when(() => mockDb.getLichCungByKhachHang(any()))
          .thenThrow(Exception('DB error'));

      await provider.loadSchedulesForCustomer(1);
      expect(provider.customerSchedules, isEmpty);
    });
  });

  // ═══════════════════════════════════════════════════════
  // add — triggers reload
  // ═══════════════════════════════════════════════════════

  group('add', () {
    test('triggers reload of upcoming and customer schedules', () async {
      when(() => mockDb.insertLichCung(any()))
          .thenAnswer((_) async => 10);
      when(() => mockDb.getUpcomingLichCung(any(), any()))
          .thenAnswer((_) async => []);
      when(() => mockDb.getLichCungByKhachHang(any()))
          .thenAnswer((_) async => []);

      final lc = createTestLichCung(khachHangId: 3);
      await provider.add(lc);

      verify(() => mockDb.insertLichCung(any())).called(1);
      verify(() => mockDb.getUpcomingLichCung(any(), any())).called(2);
      verify(() => mockDb.getLichCungByKhachHang(3)).called(1);
    });

    test('upcoming schedules reflect new data after add', () async {
      final newSchedule = createTestLichCung(
        id: 10,
        khachHangId: 1,
        soTemplateId: 'so_new',
      );

      when(() => mockDb.insertLichCung(any()))
          .thenAnswer((_) async => 10);
      when(() => mockDb.getUpcomingLichCung(any(), any()))
          .thenAnswer((_) async => [newSchedule]);
      when(() => mockDb.getLichCungByKhachHang(any()))
          .thenAnswer((_) async => [newSchedule]);

      await provider.add(createTestLichCung(khachHangId: 1));

      expect(provider.upcomingSchedules.length, 1);
      expect(provider.upcomingSchedules[0].id, 10);
    });
  });

  // ═══════════════════════════════════════════════════════
  // update — triggers reload
  // ═══════════════════════════════════════════════════════

  group('update', () {
    test('triggers reload of upcoming and customer schedules', () async {
      when(() => mockDb.updateLichCung(any()))
          .thenAnswer((_) async => 1);
      when(() => mockDb.getUpcomingLichCung(any(), any()))
          .thenAnswer((_) async => []);
      when(() => mockDb.getLichCungByKhachHang(any()))
          .thenAnswer((_) async => []);

      final lc = createTestLichCung(id: 1, khachHangId: 5);
      await provider.update(lc);

      verify(() => mockDb.updateLichCung(any())).called(1);
      verify(() => mockDb.getUpcomingLichCung(any(), any())).called(2);
      verify(() => mockDb.getLichCungByKhachHang(5)).called(1);
    });
  });

  // ═══════════════════════════════════════════════════════
  // delete — triggers reload
  // ═══════════════════════════════════════════════════════

  group('delete', () {
    test('triggers reload of upcoming and customer schedules', () async {
      when(() => mockDb.deleteLichCung(any()))
          .thenAnswer((_) async => 1);
      when(() => mockDb.getUpcomingLichCung(any(), any()))
          .thenAnswer((_) async => []);
      when(() => mockDb.getLichCungByKhachHang(any()))
          .thenAnswer((_) async => []);

      await provider.delete(1, 5);

      verify(() => mockDb.deleteLichCung(1)).called(1);
      verify(() => mockDb.getUpcomingLichCung(any(), any())).called(2);
      verify(() => mockDb.getLichCungByKhachHang(5)).called(1);
    });

    test('upcoming schedules update after delete', () async {
      // Initially has 2
      when(() => mockDb.getUpcomingLichCung(any(), any()))
          .thenAnswer((_) async => [
                createTestLichCung(id: 1),
                createTestLichCung(id: 2),
              ]);
      await provider.loadUpcomingSchedules();
      expect(provider.upcomingSchedules.length, 2);

      // After delete, only 1 remains
      when(() => mockDb.deleteLichCung(any()))
          .thenAnswer((_) async => 1);
      when(() => mockDb.getUpcomingLichCung(any(), any()))
          .thenAnswer((_) async => [createTestLichCung(id: 2)]);
      when(() => mockDb.getLichCungByKhachHang(any()))
          .thenAnswer((_) async => []);

      await provider.delete(1, 1);

      expect(provider.upcomingSchedules.length, 1);
      expect(provider.upcomingSchedules[0].id, 2);
    });

    test('notifies listeners', () async {
      when(() => mockDb.deleteLichCung(any()))
          .thenAnswer((_) async => 1);
      when(() => mockDb.getUpcomingLichCung(any(), any()))
          .thenAnswer((_) async => []);
      when(() => mockDb.getLichCungByKhachHang(any()))
          .thenAnswer((_) async => []);

      var count = 0;
      provider.addListener(() => count++);
      await provider.delete(1, 1);
      // Should notify at least once (from loadUpcomingSchedules + loadSchedulesForCustomer)
      expect(count, greaterThanOrEqualTo(1));
    });
  });
}
