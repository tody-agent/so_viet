import 'package:flutter_test/flutter_test.dart';
import 'package:so_viet/core/utils/pdf_generator.dart';
import 'package:so_viet/core/utils/sino_vietnamese_converter.dart';
import 'package:so_viet/data/datasources/so_han_tu_data.dart';
import 'package:so_viet/data/datasources/so_han_tu_data_part2.dart';
import 'package:so_viet/data/datasources/so_templates_data.dart';
import 'package:so_viet/data/models/so_template.dart';

void main() {
  group('splitMixedText', () {
    test('splits pure CJK text correctly', () {
      final segments = PdfGenerator.splitMixedText('謹疏');
      expect(segments.length, 1);
      expect(segments[0]['isHan'], true);
      expect(segments[0]['text'], '謹疏');
    });

    test('splits pure Latin text correctly', () {
      final segments = PdfGenerator.splitMixedText('Hello World');
      expect(segments.length, 1);
      expect(segments[0]['isHan'], false);
    });

    test('splits mixed CJK and Latin correctly', () {
      final segments = PdfGenerator.splitMixedText('信主Nguyễn Văn A');
      expect(segments.length, 2);
      expect(segments[0]['isHan'], true);
      expect(segments[0]['text'], '信主');
      expect(segments[1]['isHan'], false);
      expect(segments[1]['text'], 'Nguyễn Văn A');
    });

    test('handles alternating CJK-Latin-CJK', () {
      final segments = PdfGenerator.splitMixedText('越南國 - ABC - 信主');
      // 越南國 (Han), " - ABC - " (Latin), 信主 (Han)
      expect(segments.length, 3);
      expect(segments[0]['isHan'], true);
      expect(segments[1]['isHan'], false);
      expect(segments[2]['isHan'], true);
    });

    test('handles empty string', () {
      final segments = PdfGenerator.splitMixedText('');
      expect(segments, isEmpty);
    });

    test('handles Vietnamese diacritics as non-CJK', () {
      final segments = PdfGenerator.splitMixedText('Nguyễn Thị Ắ');
      expect(segments.length, 1);
      expect(segments[0]['isHan'], false);
    });

    test('handles CJK Extension B characters (U+20000+)', () {
      // 𡓏 is Extension B character used in 'ngách' mapping
      final segments = PdfGenerator.splitMixedText('𡓏');
      expect(segments.length, 1);
      expect(segments[0]['isHan'], true);
    });

    test('handles seal stamp text 疏\\n印', () {
      final segments = PdfGenerator.splitMixedText('疏\n印');
      // Should have: 疏 (Han), \n (non-Han), 印 (Han)
      expect(segments.isNotEmpty, true);
      // At least one segment should be Han
      expect(segments.any((s) => s['isHan'] == true), true);
    });

    test('handles footer text — 謹 疏 —', () {
      final segments = PdfGenerator.splitMixedText('— 謹 疏 —');
      expect(segments.isNotEmpty, true);
      // Should contain both Han and non-Han segments
      expect(segments.any((s) => s['isHan'] == true), true);
      expect(segments.any((s) => s['isHan'] == false), true);
    });
  });

  group('SinoVietnameseConverter', () {
    test('translates common surnames', () {
      expect(SinoVietnameseConverter.translateName('Nguyễn Văn Minh'), '阮文明');
    });

    test('translates common first names', () {
      expect(SinoVietnameseConverter.translate('minh'), '明');
      expect(SinoVietnameseConverter.translate('đức'), '德');
      expect(SinoVietnameseConverter.translate('anh'), '英');
    });

    test('handles untranslatable words by keeping original', () {
      final result = SinoVietnameseConverter.translate('xyzzy');
      expect(result, 'xyzzy');
    });

    test('handles empty string', () {
      expect(SinoVietnameseConverter.translate(''), '');
      expect(SinoVietnameseConverter.translateName(''), '');
    });

    test('handles mixed translatable and non-translatable', () {
      // 'việt' translates, 'xyz' does not
      final result = SinoVietnameseConverter.translate('việt xyz nam');
      expect(result.contains('越'), true);
      expect(result.contains('南'), true);
      expect(result.contains('xyz'), true);
    });

    test('hasTranslation returns correct results', () {
      expect(SinoVietnameseConverter.hasTranslation('nguyễn'), true);
      expect(SinoVietnameseConverter.hasTranslation('Nguyễn'), true); // case insensitive
      expect(SinoVietnameseConverter.hasTranslation('xyzzy'), false);
    });

    test('Can Chi entries exist', () {
      expect(SinoVietnameseConverter.hasTranslation('giáp'), true);
      expect(SinoVietnameseConverter.hasTranslation('ất'), true);
      expect(SinoVietnameseConverter.hasTranslation('tý'), true);
      expect(SinoVietnameseConverter.hasTranslation('sửu'), true);
      expect(SinoVietnameseConverter.hasTranslation('dần'), true);
    });

    test('Sớ terminology entries exist', () {
      expect(SinoVietnameseConverter.hasTranslation('cẩn'), true);
      expect(SinoVietnameseConverter.hasTranslation('sớ'), true);
      expect(SinoVietnameseConverter.hasTranslation('bái'), true);
    });

    test('Number entries exist', () {
      expect(SinoVietnameseConverter.hasTranslation('nhất'), true);
      expect(SinoVietnameseConverter.hasTranslation('nhị'), true);
      expect(SinoVietnameseConverter.hasTranslation('vạn'), true);
    });
  });

  group('Hán tự data validation', () {
    test('all 24 sớ Hán tự content are non-empty', () {
      final allHanTu = {
        ...SoHanTuData.hanTuContent,
        ...SoHanTuDataPart2.hanTuContent,
      };
      expect(allHanTu.length, greaterThanOrEqualTo(20));
      for (final entry in allHanTu.entries) {
        expect(entry.value.trim().isNotEmpty, true,
            reason: 'Hán tự content for ${entry.key} should not be empty');
      }
    });

    test('every character in Hán tự data is valid Unicode', () {
      final allHanTu = {
        ...SoHanTuData.hanTuContent,
        ...SoHanTuDataPart2.hanTuContent,
      };
      for (final entry in allHanTu.entries) {
        final content = entry.value;
        // Should not contain replacement character U+FFFD
        expect(content.contains('\uFFFD'), false,
            reason: '${entry.key} contains replacement character');
      }
    });

    test('Hán tự data contains expected CJK characters', () {
      final cau_an = SoHanTuData.hanTuContent['so_001']!;
      expect(cau_an.contains('伏'), true, reason: 'Should contain 伏 (Phục)');
      expect(cau_an.contains('謹'), true, reason: 'Should contain 謹 (Cẩn)');
      expect(cau_an.contains('疏'), true, reason: 'Should contain 疏 (Sớ)');
      expect(cau_an.contains('越南'), true, reason: 'Should contain 越南 (Việt Nam)');
    });

    test('all SoTemplate IDs have matching Hán tự content', () {
      final allHanTu = {
        ...SoHanTuData.hanTuContent,
        ...SoHanTuDataPart2.hanTuContent,
      };
      final templates = SoTemplatesData.all;
      for (final t in templates) {
        if (t.hasHanTu) {
          expect(allHanTu.containsKey(t.id), true,
              reason: 'Template ${t.id} (${t.tenSo}) claims hasHanTu but no data found');
        }
      }
    });

    test('phienAm and hanTu line counts are compatible', () {
      final templates = SoTemplatesData.all;
      for (final t in templates) {
        if (!t.hasHanTu) continue;
        final phienAmLines = t.noiDungHanViet.split('\n');
        final hanTuLines = t.noiDungHanTu!.split('\n');
        // They should be approximately the same length
        // Allow some tolerance for formatting differences
        expect(
          (phienAmLines.length - hanTuLines.length).abs(),
          lessThanOrEqualTo(5),
          reason: 'Template ${t.id} (${t.tenSo}): phienAm has ${phienAmLines.length} lines, hanTu has ${hanTuLines.length} lines',
        );
      }
    });
  });

  group('SoTemplate rendering', () {
    test('render replaces all placeholders', () {
      final template = SoTemplatesData.findById('so_001')!;
      final data = {
        'ho_ten': 'Nguyễn Văn A',
        'nam_sinh': 'Quý Hợi (1983)',
        'dia_chi': 'Hà Nội',
        'muc_dich': 'cầu bình an',
        'ngay_lam_le': '15/1/2026',
      };
      final rendered = template.render(data);
      expect(rendered.contains('{ho_ten}'), false);
      expect(rendered.contains('{nam_sinh}'), false);
      expect(rendered.contains('{dia_chi}'), false);
      expect(rendered.contains('Nguyễn Văn A'), true);
    });

    test('renderHanTu replaces placeholders in Hán tự', () {
      final template = SoTemplatesData.findById('so_001')!;
      if (!template.hasHanTu) return;
      final data = {
        'ho_ten': '阮文A',
        'nam_sinh': '癸亥',
        'dia_chi': '河內',
        'muc_dich': '祈安',
        'ngay_lam_le': '15/1/2026',
      };
      final rendered = template.renderHanTu(data)!;
      expect(rendered.contains('{ho_ten}'), false);
      expect(rendered.contains('阮文A'), true);
    });

    test('renderByMode works for all modes', () {
      final template = SoTemplatesData.findById('so_001')!;
      final data = {
        'ho_ten': 'Test',
        'nam_sinh': '2000',
        'dia_chi': 'Test',
        'muc_dich': 'test',
        'ngay_lam_le': '1/1/2026',
      };
      for (final mode in SoDisplayMode.values) {
        final rendered = template.renderByMode(data, mode);
        expect(rendered.isNotEmpty, true, reason: 'Mode $mode should produce non-empty output');
      }
    });
  });
}
