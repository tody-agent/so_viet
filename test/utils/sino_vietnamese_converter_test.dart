import 'package:flutter_test/flutter_test.dart';
import 'package:so_viet/core/utils/sino_vietnamese_converter.dart';

void main() {
  group('SinoVietnameseConverter', () {
    // ── translate() ─────────────────────────────────────────────────────

    group('translate()', () {
      test('translates known full name "Nguyễn Văn Minh" with correct Hán tự',
          () {
        final result = SinoVietnameseConverter.translate('Nguyễn Văn Minh');
        expect(result, contains('阮')); // Nguyễn
        expect(result, contains('文')); // Văn
        expect(result, contains('明')); // Minh
      });

      test('translates known phrase "Trần Thị Hoa"', () {
        final result = SinoVietnameseConverter.translate('Trần Thị Hoa');
        expect(result, contains('陳')); // Trần
        expect(result, contains('氏')); // Thị
        expect(result, contains('花')); // Hoa
      });

      test('keeps unknown words as-is in mixed input', () {
        final result =
            SinoVietnameseConverter.translate('Nguyễn Supercalifragilistic');
        expect(result, contains('阮'));
        expect(result, contains('Supercalifragilistic'));
      });

      test('keeps all words as-is when none are in dictionary', () {
        final result = SinoVietnameseConverter.translate('Hello World');
        expect(result, equals('Hello World'));
      });

      test('preserves punctuation between words', () {
        final result = SinoVietnameseConverter.translate('Nguyễn, Trần');
        expect(result, contains('阮'));
        expect(result, contains(','));
        expect(result, contains('陳'));
      });

      test('handles dash-separated words', () {
        final result = SinoVietnameseConverter.translate('Nguyễn-Trần');
        expect(result, contains('阮'));
        expect(result, contains('-'));
        expect(result, contains('陳'));
      });

      test('returns empty string for empty input', () {
        expect(SinoVietnameseConverter.translate(''), equals(''));
      });

      test('translates single known word', () {
        expect(SinoVietnameseConverter.translate('phật'), equals('佛'));
      });

      test('is case-insensitive for dictionary lookup', () {
        final lower = SinoVietnameseConverter.translate('nguyễn');
        final upper = SinoVietnameseConverter.translate('Nguyễn');
        final allCaps = SinoVietnameseConverter.translate('NGUYỄN');
        // All should map to 阮 (case insensitive via toLowerCase)
        expect(lower, contains('阮'));
        expect(upper, contains('阮'));
        // Note: NGUYỄN in full uppercase — toLowerCase may not match
        // because the dictionary key uses Vietnamese diacritics in lowercase.
        // The regex captures alphabetic chars including Vietnamese.
        // 'nguyễn'.toLowerCase() == 'nguyễn' ✓
        // 'NGUYỄN'.toLowerCase() == 'nguyễn' ✓ (Dart handles Unicode)
        expect(allCaps, contains('阮'));
      });

      test('handles whitespace-only input', () {
        final result = SinoVietnameseConverter.translate('   ');
        // Whitespace is not captured by the word regex, so result is empty
        expect(result, equals(''));
      });

      test('translates multiple sequential known words', () {
        final result =
            SinoVietnameseConverter.translate('Phúc Lộc Thọ');
        expect(result, contains('福')); // Phúc
        expect(result, contains('祿')); // Lộc
        expect(result, contains('壽')); // Thọ
      });
    });

    // ── translateName() ─────────────────────────────────────────────────

    group('translateName()', () {
      test('translates full name "Trần Thị Hoa" to "陳氏花"', () {
        expect(
          SinoVietnameseConverter.translateName('Trần Thị Hoa'),
          equals('陳氏花'),
        );
      });

      test('translates "Nguyễn Văn Minh" to "阮文明"', () {
        expect(
          SinoVietnameseConverter.translateName('Nguyễn Văn Minh'),
          equals('阮文明'),
        );
      });

      test('translates "Lê Đức Anh" to "黎德英"', () {
        expect(
          SinoVietnameseConverter.translateName('Lê Đức Anh'),
          equals('黎德英'),
        );
      });

      test('keeps unknown syllables as-is', () {
        final result =
            SinoVietnameseConverter.translateName('Nguyễn Xyz Minh');
        expect(result, equals('阮Xyz明'));
      });

      test('returns empty string for empty input', () {
        expect(SinoVietnameseConverter.translateName(''), equals(''));
      });

      test('handles single-word name', () {
        expect(SinoVietnameseConverter.translateName('Kim'), equals('金'));
      });

      test('handles name with extra whitespace', () {
        final result =
            SinoVietnameseConverter.translateName('  Trần   Thị   Hoa  ');
        // After trim() and split on \\s+, should still produce correct result
        expect(result, contains('陳'));
        expect(result, contains('氏'));
        expect(result, contains('花'));
      });

      test('concatenates characters without spaces', () {
        final result = SinoVietnameseConverter.translateName('Phạm Văn Đức');
        // Result should be joined without spaces
        expect(result, equals('范文德'));
        expect(result, isNot(contains(' ')));
      });
    });

    // ── Dictionary coverage: Surnames (Họ) ──────────────────────────────

    group('Dictionary - Surnames (Họ)', () {
      final surnameTests = <String, String>{
        'nguyễn': '阮',
        'trần': '陳',
        'lê': '黎',
        'phạm': '范',
        'hoàng': '黃',
        'huỳnh': '黃',
        'phan': '潘',
        'vũ': '武',
        'võ': '武',
        'đặng': '鄧',
        'bùi': '裴',
        'đỗ': '杜',
        'hồ': '胡',
        'ngô': '吳',
        'dương': '楊',
        'lý': '李',
        'trương': '張',
        'đinh': '丁',
        'trịnh': '鄭',
        'lâm': '林',
      };

      for (final entry in surnameTests.entries) {
        test('maps "${entry.key}" → "${entry.value}"', () {
          expect(
            SinoVietnameseConverter.translate(entry.key),
            equals(entry.value),
          );
        });
      }
    });

    // ── Dictionary coverage: Common Names & Middle Names ─────────────────

    group('Dictionary - Names & Middle Names (Tên & Lót)', () {
      final nameTests = <String, String>{
        'văn': '文',
        'thị': '氏',
        'minh': '明',
        'đức': '德',
        'anh': '英',
        'quốc': '國',
        'hùng': '雄',
        'dũng': '勇',
        'ngọc': '玉',
        'kim': '金',
        'bảo': '寶',
        'xuân': '春',
        'thu': '秋',
        'đông': '冬',
        'hạ': '夏',
        'sơn': '山',
        'hải': '海',
        'phong': '風',
        'lan': '蘭',
        'hồng': '紅',
        'trí': '智',
        'phúc': '福',
        'lộc': '祿',
        'thọ': '壽',
        'long': '龍',
        'phượng': '鳳',
      };

      for (final entry in nameTests.entries) {
        test('maps "${entry.key}" → "${entry.value}"', () {
          expect(
            SinoVietnameseConverter.translate(entry.key),
            equals(entry.value),
          );
        });
      }
    });

    // ── Dictionary coverage: Administrative & Geographical terms ─────────

    group('Dictionary - Administrative terms (Hành chính)', () {
      final adminTests = <String, String>{
        'việt': '越',
        'nam': '南',
        'bắc': '北',
        'tây': '西',
        'tỉnh': '省',
        'quận': '郡',
        'huyện': '縣',
        'xã': '社',
        'phường': '坊',
        'thôn': '村',
        'số': '號',
        'nhà': '家',
      };

      for (final entry in adminTests.entries) {
        test('maps "${entry.key}" → "${entry.value}"', () {
          expect(
            SinoVietnameseConverter.translate(entry.key),
            equals(entry.value),
          );
        });
      }
    });

    // ── Dictionary coverage: Spiritual & Ban Khoan titles ────────────────

    group('Dictionary - Spiritual terms (Tâm linh)', () {
      final spiritualTests = <String, String>{
        'phật': '佛',
        'thánh': '聖',
        'chùa': '寺',
        'đền': '祠',
        'thần': '神',
        'đế': '帝',
        'mẫu': '母',
        'pháp': '法',
        'danh': '名',
        'chủ': '主',
        'tử': '子',
        'nữ': '女',
        'tôn': '孫',
        'ngoại': '外',
        'nội': '內',
      };

      for (final entry in spiritualTests.entries) {
        test('maps "${entry.key}" → "${entry.value}"', () {
          expect(
            SinoVietnameseConverter.translate(entry.key),
            equals(entry.value),
          );
        });
      }
    });

    // ── Dictionary coverage: Star & Limit terms (Sao - Hạn) ─────────────

    group('Dictionary - Star/Limit terms (Sao - Hạn)', () {
      final starTests = <String, String>{
        'sao': '星',
        'hạn': '限',
        'thổ': '土',
        'thủy': '水',
        'mộc': '木',
        'diệu': '曜',
        'tam': '三',
        'ngũ': '五',
        'địa': '地',
      };

      for (final entry in starTests.entries) {
        test('maps "${entry.key}" → "${entry.value}"', () {
          expect(
            SinoVietnameseConverter.translate(entry.key),
            equals(entry.value),
          );
        });
      }
    });

    // ── Variant mappings ────────────────────────────────────────────────

    group('Variant mappings', () {
      test('huỳnh and hoàng both map to 黃', () {
        expect(SinoVietnameseConverter.translate('huỳnh'), equals('黃'));
        expect(SinoVietnameseConverter.translate('hoàng'), equals('黃'));
      });

      test('vũ and võ both map to 武', () {
        expect(SinoVietnameseConverter.translate('vũ'), equals('武'));
        expect(SinoVietnameseConverter.translate('võ'), equals('武'));
      });

      test('hớn and hán both map to 漢', () {
        expect(SinoVietnameseConverter.translate('hớn'), equals('漢'));
        expect(SinoVietnameseConverter.translate('hán'), equals('漢'));
      });
    });
  });
}
