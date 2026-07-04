import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:so_viet/data/models/khach_hang.dart';
import 'package:so_viet/presentation/providers/khach_hang_provider.dart';

import '../helpers/test_helpers.dart';

void main() {
  late MockDatabaseHelper mockDb;
  late KhachHangProvider provider;

  setUpAll(() {
    // Register fallback values for mocktail
    registerFallbackValue(createTestKhachHang());
  });

  setUp(() {
    mockDb = createMockDb();
    provider = KhachHangProvider(db: mockDb);
  });

  // ═══════════════════════════════════════════════════════
  // loadAll
  // ═══════════════════════════════════════════════════════

  group('loadAll', () {
    test('loads list from mock DB', () async {
      final testList = [
        createTestKhachHang(id: 1, hoTenChu: 'Nguyễn Văn An'),
        createTestKhachHang(id: 2, hoTenChu: 'Trần Thị Bình'),
      ];

      when(() => mockDb.getAllKhachHang(searchKeyword: any(named: 'searchKeyword')))
          .thenAnswer((_) async => testList);

      await provider.loadAll();

      expect(provider.list.length, 2);
      expect(provider.list[0].hoTenChu, 'Nguyễn Văn An');
      expect(provider.list[1].hoTenChu, 'Trần Thị Bình');
    });

    test('loads empty list when DB returns empty', () async {
      when(() => mockDb.getAllKhachHang(searchKeyword: any(named: 'searchKeyword')))
          .thenAnswer((_) async => <KhachHang>[]);

      await provider.loadAll();
      expect(provider.list, isEmpty);
    });

    test('handles DB error gracefully', () async {
      when(() => mockDb.getAllKhachHang(searchKeyword: any(named: 'searchKeyword')))
          .thenThrow(Exception('DB error'));

      // Should not throw
      await provider.loadAll();
      expect(provider.list, isEmpty); // unchanged from default
    });

    test('notifies listeners after loading', () async {
      when(() => mockDb.getAllKhachHang(searchKeyword: any(named: 'searchKeyword')))
          .thenAnswer((_) async => [createTestKhachHang(id: 1)]);

      var notified = false;
      provider.addListener(() => notified = true);
      await provider.loadAll();
      expect(notified, true);
    });
  });

  // ═══════════════════════════════════════════════════════
  // add
  // ═══════════════════════════════════════════════════════

  group('add', () {
    test('returns new KhachHang with ID from DB', () async {
      final kh = createTestKhachHang(hoTenChu: 'Phạm Văn Cường');

      when(() => mockDb.insertKhachHang(any()))
          .thenAnswer((_) async => 42);

      final result = await provider.add(kh);

      expect(result!.id, 42);
      expect(result.hoTenChu, 'Phạm Văn Cường');
    });

    test('inserts new item at the beginning of list', () async {
      // Pre-populate list
      when(() => mockDb.getAllKhachHang(searchKeyword: any(named: 'searchKeyword')))
          .thenAnswer((_) async => [createTestKhachHang(id: 1, hoTenChu: 'Existing')]);
      await provider.loadAll();

      when(() => mockDb.insertKhachHang(any()))
          .thenAnswer((_) async => 2);

      await provider.add(createTestKhachHang(hoTenChu: 'New'));

      expect(provider.list.length, 2);
      expect(provider.list[0].hoTenChu, 'New'); // inserted at index 0
      expect(provider.list[0].id, 2);
    });

    test('notifies listeners', () async {
      when(() => mockDb.insertKhachHang(any()))
          .thenAnswer((_) async => 1);

      var count = 0;
      provider.addListener(() => count++);
      await provider.add(createTestKhachHang());
      expect(count, 1);
    });

    test('calls insertKhachHang on DB', () async {
      when(() => mockDb.insertKhachHang(any()))
          .thenAnswer((_) async => 1);

      await provider.add(createTestKhachHang());

      verify(() => mockDb.insertKhachHang(any())).called(1);
    });
  });

  // ═══════════════════════════════════════════════════════
  // update
  // ═══════════════════════════════════════════════════════

  group('update', () {
    test('updates item in list', () async {
      // Pre-populate list
      when(() => mockDb.getAllKhachHang(searchKeyword: any(named: 'searchKeyword')))
          .thenAnswer((_) async => [
                createTestKhachHang(id: 1, hoTenChu: 'Trước'),
              ]);
      await provider.loadAll();

      when(() => mockDb.updateKhachHang(any()))
          .thenAnswer((_) async => 1);

      final updated = createTestKhachHang(id: 1, hoTenChu: 'Sau');
      await provider.update(updated);

      expect(provider.list[0].hoTenChu, 'Sau');
    });

    test('updates selectedKhach if same ID', () async {
      final kh = createTestKhachHang(id: 1, hoTenChu: 'Original');

      // Load and select
      when(() => mockDb.getAllKhachHang(searchKeyword: any(named: 'searchKeyword')))
          .thenAnswer((_) async => [kh]);
      when(() => mockDb.getThanhVienByKhachHang(any()))
          .thenAnswer((_) async => []);
      await provider.loadAll();
      await provider.selectKhach(kh);

      expect(provider.selectedKhach?.hoTenChu, 'Original');

      // Update
      when(() => mockDb.updateKhachHang(any()))
          .thenAnswer((_) async => 1);

      final updated = createTestKhachHang(id: 1, hoTenChu: 'Updated');
      await provider.update(updated);

      expect(provider.selectedKhach?.hoTenChu, 'Updated');
    });

    test('calls updateKhachHang on DB', () async {
      when(() => mockDb.getAllKhachHang(searchKeyword: any(named: 'searchKeyword')))
          .thenAnswer((_) async => [createTestKhachHang(id: 1)]);
      await provider.loadAll();

      when(() => mockDb.updateKhachHang(any()))
          .thenAnswer((_) async => 1);

      await provider.update(createTestKhachHang(id: 1));

      verify(() => mockDb.updateKhachHang(any())).called(1);
    });
  });

  // ═══════════════════════════════════════════════════════
  // delete
  // ═══════════════════════════════════════════════════════

  group('delete', () {
    test('removes item from list', () async {
      when(() => mockDb.getAllKhachHang(searchKeyword: any(named: 'searchKeyword')))
          .thenAnswer((_) async => [
                createTestKhachHang(id: 1, hoTenChu: 'A'),
                createTestKhachHang(id: 2, hoTenChu: 'B'),
              ]);
      await provider.loadAll();
      expect(provider.list.length, 2);

      when(() => mockDb.deleteKhachHang(any()))
          .thenAnswer((_) async => 1);

      await provider.delete(1);

      expect(provider.list.length, 1);
      expect(provider.list[0].id, 2);
    });

    test('clears selectedKhach if same ID is deleted', () async {
      final kh = createTestKhachHang(id: 1);

      when(() => mockDb.getAllKhachHang(searchKeyword: any(named: 'searchKeyword')))
          .thenAnswer((_) async => [kh]);
      when(() => mockDb.getThanhVienByKhachHang(any()))
          .thenAnswer((_) async => []);
      await provider.loadAll();
      await provider.selectKhach(kh);

      expect(provider.selectedKhach, isNotNull);

      when(() => mockDb.deleteKhachHang(any()))
          .thenAnswer((_) async => 1);

      await provider.delete(1);

      expect(provider.selectedKhach, isNull);
      expect(provider.thanhVienList, isEmpty);
    });

    test('does NOT clear selectedKhach if different ID is deleted', () async {
      final kh1 = createTestKhachHang(id: 1, hoTenChu: 'Khách 1');
      final kh2 = createTestKhachHang(id: 2, hoTenChu: 'Khách 2');

      when(() => mockDb.getAllKhachHang(searchKeyword: any(named: 'searchKeyword')))
          .thenAnswer((_) async => [kh1, kh2]);
      when(() => mockDb.getThanhVienByKhachHang(any()))
          .thenAnswer((_) async => []);
      await provider.loadAll();
      await provider.selectKhach(kh1);

      when(() => mockDb.deleteKhachHang(any()))
          .thenAnswer((_) async => 1);

      await provider.delete(2); // Delete kh2, not kh1

      expect(provider.selectedKhach?.id, 1); // kh1 still selected
    });

    test('calls deleteKhachHang on DB', () async {
      when(() => mockDb.getAllKhachHang(searchKeyword: any(named: 'searchKeyword')))
          .thenAnswer((_) async => [createTestKhachHang(id: 5)]);
      await provider.loadAll();

      when(() => mockDb.deleteKhachHang(any()))
          .thenAnswer((_) async => 1);

      await provider.delete(5);

      verify(() => mockDb.deleteKhachHang(5)).called(1);
    });

    test('notifies listeners', () async {
      when(() => mockDb.getAllKhachHang(searchKeyword: any(named: 'searchKeyword')))
          .thenAnswer((_) async => [createTestKhachHang(id: 1)]);
      await provider.loadAll();

      when(() => mockDb.deleteKhachHang(any()))
          .thenAnswer((_) async => 1);

      var count = 0;
      provider.addListener(() => count++);
      await provider.delete(1);
      expect(count, 1);
    });
  });

  // ═══════════════════════════════════════════════════════
  // setSearchKeyword
  // ═══════════════════════════════════════════════════════

  group('setSearchKeyword', () {
    test('updates keyword and reloads', () async {
      when(() => mockDb.getAllKhachHang(searchKeyword: any(named: 'searchKeyword')))
          .thenAnswer((_) async => []);

      await provider.setSearchKeyword('Nguyễn');

      expect(provider.searchKeyword, 'Nguyễn');
      verify(() => mockDb.getAllKhachHang(searchKeyword: any(named: 'searchKeyword'))).called(1);
    });
  });

  // ═══════════════════════════════════════════════════════
  // selectKhach
  // ═══════════════════════════════════════════════════════

  group('selectKhach', () {
    test('selects customer and loads thanhVien', () async {
      final kh = createTestKhachHang(id: 1);
      final tvList = [createTestThanhVien(id: 1, khachHangId: 1)];

      when(() => mockDb.getThanhVienByKhachHang(1))
          .thenAnswer((_) async => tvList);

      await provider.selectKhach(kh);

      expect(provider.selectedKhach?.id, 1);
      expect(provider.thanhVienList.length, 1);
    });

    test('selecting null clears selection', () async {
      await provider.selectKhach(null);

      expect(provider.selectedKhach, isNull);
      expect(provider.thanhVienList, isEmpty);
    });
  });
}
