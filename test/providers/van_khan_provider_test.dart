import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:so_viet/data/datasources/van_khan_data.dart';
import 'package:so_viet/presentation/providers/van_khan_provider.dart';

import '../helpers/test_helpers.dart';

void main() {
  late MockDatabaseHelper mockDb;
  late VanKhanProvider provider;

  setUp(() {
    mockDb = createMockDb();
    provider = VanKhanProvider(db: mockDb);
  });

  // ═══════════════════════════════════════════════════════
  // filteredList — no filter
  // ═══════════════════════════════════════════════════════

  group('filteredList — no filter', () {
    test('returns all items when no filter is set', () {
      final all = provider.filteredList;
      expect(all.length, VanKhanData.all.length);
    });

    test('each item matches VanKhanData.all', () {
      final filtered = provider.filteredList;
      final all = VanKhanData.all;
      for (int i = 0; i < all.length; i++) {
        expect(filtered[i].id, all[i].id);
      }
    });
  });

  // ═══════════════════════════════════════════════════════
  // filteredList — category filter
  // ═══════════════════════════════════════════════════════

  group('filteredList — category filter', () {
    test('filters by gia_tien category', () {
      provider.setCategory('gia_tien');
      final filtered = provider.filteredList;
      expect(filtered, isNotEmpty);
      for (final vk in filtered) {
        expect(vk.phanLoai, 'gia_tien');
      }
    });

    test('filters by chua category', () {
      provider.setCategory('chua');
      final filtered = provider.filteredList;
      expect(filtered, isNotEmpty);
      for (final vk in filtered) {
        expect(vk.phanLoai, 'chua');
      }
    });

    test('returns empty for non-existent category', () {
      provider.setCategory('khong_ton_tai_xyz');
      final filtered = provider.filteredList;
      expect(filtered, isEmpty);
    });

    test('setting category to null returns all items', () {
      provider.setCategory('gia_tien');
      expect(provider.filteredList.length, lessThan(VanKhanData.all.length));

      provider.setCategory(null);
      expect(provider.filteredList.length, VanKhanData.all.length);
    });
  });

  // ═══════════════════════════════════════════════════════
  // filteredList — keyword search
  // ═══════════════════════════════════════════════════════

  group('filteredList — keyword search', () {
    test('searches by tenBai (case-insensitive)', () {
      // Use a known keyword from the first van khan
      provider.setSearchKeyword('Gia Tiên');
      final filtered = provider.filteredList;
      expect(filtered, isNotEmpty);
      for (final vk in filtered) {
        final matchesTen = vk.tenBai.toLowerCase().contains('gia tiên');
        final matchesNoi = vk.noiDung.toLowerCase().contains('gia tiên');
        expect(matchesTen || matchesNoi, true);
      }
    });

    test('searches by noiDung', () {
      // 'Nam mô' appears in the content of all van khan
      provider.setSearchKeyword('Nam mô');
      final filtered = provider.filteredList;
      expect(filtered, isNotEmpty);
    });

    test('empty keyword returns all items', () {
      provider.setSearchKeyword('test');
      provider.setSearchKeyword('');
      expect(provider.filteredList.length, VanKhanData.all.length);
    });

    test('non-matching keyword returns empty', () {
      provider.setSearchKeyword('xyznoexist123456');
      expect(provider.filteredList, isEmpty);
    });

    test('combined category + keyword filter', () {
      provider.setCategory('gia_tien');
      provider.setSearchKeyword('Giỗ');

      final filtered = provider.filteredList;
      for (final vk in filtered) {
        expect(vk.phanLoai, 'gia_tien');
        final matchesTen = vk.tenBai.toLowerCase().contains('giỗ');
        final matchesNoi = vk.noiDung.toLowerCase().contains('giỗ');
        expect(matchesTen || matchesNoi, true);
      }
    });
  });

  // ═══════════════════════════════════════════════════════
  // setSearchKeyword / setCategory — state changes
  // ═══════════════════════════════════════════════════════

  group('setSearchKeyword', () {
    test('updates searchKeyword', () {
      provider.setSearchKeyword('test keyword');
      expect(provider.searchKeyword, 'test keyword');
    });

    test('notifies listeners', () {
      var count = 0;
      provider.addListener(() => count++);
      provider.setSearchKeyword('abc');
      expect(count, 1);
    });
  });

  group('setCategory', () {
    test('updates selectedCategory', () {
      provider.setCategory('chua');
      expect(provider.selectedCategory, 'chua');
    });

    test('notifies listeners', () {
      var count = 0;
      provider.addListener(() => count++);
      provider.setCategory('den_phu');
      expect(count, 1);
    });

    test('can be set to null to clear filter', () {
      provider.setCategory('chua');
      provider.setCategory(null);
      expect(provider.selectedCategory, isNull);
    });
  });

  // ═══════════════════════════════════════════════════════
  // Favorites
  // ═══════════════════════════════════════════════════════

  group('loadFavorites', () {
    test('loads favorite IDs from database', () async {
      when(() => mockDb.getFavoriteVanKhanIds())
          .thenAnswer((_) async => ['vk_001', 'vk_003']);

      await provider.loadFavorites();

      expect(provider.favorites, {'vk_001', 'vk_003'});
      expect(provider.isFavorite('vk_001'), true);
      expect(provider.isFavorite('vk_002'), false);
    });

    test('empty favorites from DB results in empty set', () async {
      when(() => mockDb.getFavoriteVanKhanIds())
          .thenAnswer((_) async => []);

      await provider.loadFavorites();
      expect(provider.favorites, isEmpty);
    });
  });

  group('toggleFavorite', () {
    test('adds to favorites when DB returns true', () async {
      when(() => mockDb.toggleFavoriteVanKhan('vk_005'))
          .thenAnswer((_) async => true);

      await provider.toggleFavorite('vk_005');
      expect(provider.isFavorite('vk_005'), true);
    });

    test('removes from favorites when DB returns false', () async {
      // First add
      when(() => mockDb.toggleFavoriteVanKhan('vk_005'))
          .thenAnswer((_) async => true);
      await provider.toggleFavorite('vk_005');
      expect(provider.isFavorite('vk_005'), true);

      // Then remove
      when(() => mockDb.toggleFavoriteVanKhan('vk_005'))
          .thenAnswer((_) async => false);
      await provider.toggleFavorite('vk_005');
      expect(provider.isFavorite('vk_005'), false);
    });
  });
}
