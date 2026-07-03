import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:so_viet/data/models/gia_tien.dart';
import 'package:so_viet/presentation/providers/gia_tien_provider.dart';

import '../helpers/test_helpers.dart';

void main() {
  late MockDatabaseHelper mockDb;
  late GiaTienProvider provider;

  setUpAll(() {
    registerFallbackValue(createTestGiaTien());
  });

  setUp(() {
    mockDb = createMockDb();
    provider = GiaTienProvider(db: mockDb);
  });

  // ═══════════════════════════════════════════════════════
  // loadAll
  // ═══════════════════════════════════════════════════════

  group('loadAll', () {
    test('loads list from mock DB', () async {
      final testList = [
        createTestGiaTien(id: 1, hoTen: 'Nguyễn Văn Tổ'),
        createTestGiaTien(id: 2, hoTen: 'Trần Thị Cố'),
      ];

      when(() => mockDb.getAllGiaTien())
          .thenAnswer((_) async => testList);

      await provider.loadAll();

      expect(provider.list.length, 2);
      expect(provider.list[0].hoTen, 'Nguyễn Văn Tổ');
      expect(provider.list[1].hoTen, 'Trần Thị Cố');
    });

    test('loads empty list when DB returns empty', () async {
      when(() => mockDb.getAllGiaTien())
          .thenAnswer((_) async => <GiaTien>[]);

      await provider.loadAll();
      expect(provider.list, isEmpty);
    });

    test('handles DB error gracefully', () async {
      when(() => mockDb.getAllGiaTien())
          .thenThrow(Exception('DB error'));

      await provider.loadAll();
      expect(provider.list, isEmpty);
    });

    test('notifies listeners', () async {
      when(() => mockDb.getAllGiaTien())
          .thenAnswer((_) async => [createTestGiaTien(id: 1)]);

      var notified = false;
      provider.addListener(() => notified = true);
      await provider.loadAll();
      expect(notified, true);
    });

    test('calls getAllGiaTien on DB', () async {
      when(() => mockDb.getAllGiaTien())
          .thenAnswer((_) async => []);

      await provider.loadAll();

      verify(() => mockDb.getAllGiaTien()).called(1);
    });
  });

  // ═══════════════════════════════════════════════════════
  // add
  // ═══════════════════════════════════════════════════════

  group('add', () {
    test('adds item with ID from DB to end of list', () async {
      when(() => mockDb.insertGiaTien(any()))
          .thenAnswer((_) async => 10);

      await provider.add(createTestGiaTien(hoTen: 'Lê Văn Đức'));

      expect(provider.list.length, 1);
      expect(provider.list[0].id, 10);
      expect(provider.list[0].hoTen, 'Lê Văn Đức');
    });

    test('appends to existing list', () async {
      // Pre-populate
      when(() => mockDb.getAllGiaTien())
          .thenAnswer((_) async => [createTestGiaTien(id: 1, hoTen: 'Existing')]);
      await provider.loadAll();

      when(() => mockDb.insertGiaTien(any()))
          .thenAnswer((_) async => 2);

      await provider.add(createTestGiaTien(hoTen: 'New'));

      expect(provider.list.length, 2);
      expect(provider.list[1].hoTen, 'New');
      expect(provider.list[1].id, 2);
    });

    test('calls insertGiaTien on DB', () async {
      when(() => mockDb.insertGiaTien(any()))
          .thenAnswer((_) async => 1);

      await provider.add(createTestGiaTien());

      verify(() => mockDb.insertGiaTien(any())).called(1);
    });

    test('notifies listeners', () async {
      when(() => mockDb.insertGiaTien(any()))
          .thenAnswer((_) async => 1);

      var count = 0;
      provider.addListener(() => count++);
      await provider.add(createTestGiaTien());
      expect(count, 1);
    });
  });

  // ═══════════════════════════════════════════════════════
  // update
  // ═══════════════════════════════════════════════════════

  group('update', () {
    test('updates item in list', () async {
      when(() => mockDb.getAllGiaTien())
          .thenAnswer((_) async => [
                createTestGiaTien(id: 1, hoTen: 'Trước'),
              ]);
      await provider.loadAll();

      when(() => mockDb.updateGiaTien(any()))
          .thenAnswer((_) async => 1);

      final updated = createTestGiaTien(id: 1, hoTen: 'Sau');
      await provider.update(updated);

      expect(provider.list[0].hoTen, 'Sau');
    });

    test('does not change list length', () async {
      when(() => mockDb.getAllGiaTien())
          .thenAnswer((_) async => [
                createTestGiaTien(id: 1),
                createTestGiaTien(id: 2),
              ]);
      await provider.loadAll();

      when(() => mockDb.updateGiaTien(any()))
          .thenAnswer((_) async => 1);

      await provider.update(createTestGiaTien(id: 1, hoTen: 'Modified'));
      expect(provider.list.length, 2);
    });

    test('handles non-existent ID gracefully (no crash)', () async {
      when(() => mockDb.getAllGiaTien())
          .thenAnswer((_) async => [createTestGiaTien(id: 1)]);
      await provider.loadAll();

      when(() => mockDb.updateGiaTien(any()))
          .thenAnswer((_) async => 0);

      // Updating a non-existent ID should not crash
      await provider.update(createTestGiaTien(id: 999, hoTen: 'Ghost'));
      expect(provider.list.length, 1);
      expect(provider.list[0].id, 1); // unchanged
    });

    test('calls updateGiaTien on DB', () async {
      when(() => mockDb.getAllGiaTien())
          .thenAnswer((_) async => [createTestGiaTien(id: 1)]);
      await provider.loadAll();

      when(() => mockDb.updateGiaTien(any()))
          .thenAnswer((_) async => 1);

      await provider.update(createTestGiaTien(id: 1));

      verify(() => mockDb.updateGiaTien(any())).called(1);
    });

    test('notifies listeners', () async {
      when(() => mockDb.getAllGiaTien())
          .thenAnswer((_) async => [createTestGiaTien(id: 1)]);
      await provider.loadAll();

      when(() => mockDb.updateGiaTien(any()))
          .thenAnswer((_) async => 1);

      var count = 0;
      provider.addListener(() => count++);
      await provider.update(createTestGiaTien(id: 1));
      expect(count, 1);
    });
  });

  // ═══════════════════════════════════════════════════════
  // delete
  // ═══════════════════════════════════════════════════════

  group('delete', () {
    test('removes item from list', () async {
      when(() => mockDb.getAllGiaTien())
          .thenAnswer((_) async => [
                createTestGiaTien(id: 1, hoTen: 'A'),
                createTestGiaTien(id: 2, hoTen: 'B'),
              ]);
      await provider.loadAll();

      when(() => mockDb.deleteGiaTien(any()))
          .thenAnswer((_) async => 1);

      await provider.delete(1);

      expect(provider.list.length, 1);
      expect(provider.list[0].id, 2);
    });

    test('deleting all items results in empty list', () async {
      when(() => mockDb.getAllGiaTien())
          .thenAnswer((_) async => [createTestGiaTien(id: 1)]);
      await provider.loadAll();

      when(() => mockDb.deleteGiaTien(any()))
          .thenAnswer((_) async => 1);

      await provider.delete(1);
      expect(provider.list, isEmpty);
    });

    test('calls deleteGiaTien on DB', () async {
      when(() => mockDb.getAllGiaTien())
          .thenAnswer((_) async => [createTestGiaTien(id: 5)]);
      await provider.loadAll();

      when(() => mockDb.deleteGiaTien(any()))
          .thenAnswer((_) async => 1);

      await provider.delete(5);

      verify(() => mockDb.deleteGiaTien(5)).called(1);
    });

    test('notifies listeners', () async {
      when(() => mockDb.getAllGiaTien())
          .thenAnswer((_) async => [createTestGiaTien(id: 1)]);
      await provider.loadAll();

      when(() => mockDb.deleteGiaTien(any()))
          .thenAnswer((_) async => 1);

      var count = 0;
      provider.addListener(() => count++);
      await provider.delete(1);
      expect(count, 1);
    });
  });
}
