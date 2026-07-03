import 'package:flutter_test/flutter_test.dart';
import 'package:so_viet/data/models/van_khan.dart';

void main() {
  group('VanKhan', () {
    // ── Shared fixture ───────────────────────────────────────────────
    VanKhan fullVanKhan({int doPhoBien = 85}) => VanKhan(
          id: 'vk_tet_nguyen_dan',
          tenBai: 'Văn khấn Tết Nguyên Đán',
          phanLoai: 'Lễ Tết',
          dipDung: const [
            'Đêm giao thừa',
            'Sáng mùng 1 Tết',
          ],
          leVat: const [
            'Hương',
            'Hoa tươi',
            'Trái cây ngũ quả',
            'Trầu cau',
            'Rượu trắng',
          ],
          noiDung:
              'Nam mô A Di Đà Phật! (3 lần)\nCon lạy chín phương trời...',
          huongDanDoc:
              'Đọc chậm rãi, thành tâm. Chắp tay trước ngực.',
          kiengKy: const [
            'Không mặc đồ trắng',
            'Không quét nhà ngày mùng 1',
          ],
          nguonThamKhao: 'Sách Văn khấn cổ truyền Việt Nam',
          doPhoBien: doPhoBien,
        );

    // ── Constructor ──────────────────────────────────────────────────
    group('Constructor', () {
      test('default doPhoBien is 50', () {
        final vanKhan = VanKhan(
          id: 'vk_cung_ram',
          tenBai: 'Văn khấn cúng Rằm',
          phanLoai: 'Cúng hàng tháng',
          dipDung: const ['Ngày Rằm hàng tháng'],
          leVat: const ['Hương', 'Hoa'],
          noiDung: 'Nam mô A Di Đà Phật...',
          huongDanDoc: 'Đọc 3 lần',
          kiengKy: const ['Không sát sinh'],
          nguonThamKhao: 'Truyền khẩu dân gian',
        );

        expect(vanKhan.doPhoBien, 50);
      });

      test('with all fields populated', () {
        final vanKhan = fullVanKhan();

        expect(vanKhan.id, 'vk_tet_nguyen_dan');
        expect(vanKhan.tenBai, 'Văn khấn Tết Nguyên Đán');
        expect(vanKhan.phanLoai, 'Lễ Tết');
        expect(vanKhan.dipDung, hasLength(2));
        expect(vanKhan.leVat, hasLength(5));
        expect(vanKhan.noiDung, contains('A Di Đà Phật'));
        expect(vanKhan.huongDanDoc, isNotEmpty);
        expect(vanKhan.kiengKy, hasLength(2));
        expect(vanKhan.nguonThamKhao, contains('Việt Nam'));
        expect(vanKhan.doPhoBien, 85);
      });

      test('can be const-constructed', () {
        const vanKhan = VanKhan(
          id: 'vk_const',
          tenBai: 'Bài khấn const',
          phanLoai: 'Test',
          dipDung: ['Dịp test'],
          leVat: ['Hương'],
          noiDung: 'Nội dung test',
          huongDanDoc: 'Hướng dẫn test',
          kiengKy: [],
          nguonThamKhao: 'Test',
        );

        expect(vanKhan.doPhoBien, 50);
      });
    });

    // ── toJson ───────────────────────────────────────────────────────
    group('toJson()', () {
      test('serialises all 10 fields correctly', () {
        final json = fullVanKhan().toJson();

        expect(json.length, 10);
        expect(json['id'], 'vk_tet_nguyen_dan');
        expect(json['ten_bai'], 'Văn khấn Tết Nguyên Đán');
        expect(json['phan_loai'], 'Lễ Tết');
        expect(json['dip_dung'], ['Đêm giao thừa', 'Sáng mùng 1 Tết']);
        expect(json['le_vat'], hasLength(5));
        expect(json['le_vat'], contains('Trầu cau'));
        expect(json['noi_dung'], contains('A Di Đà Phật'));
        expect(json['huong_dan_doc'], contains('Chắp tay'));
        expect(json['kieng_ky'], hasLength(2));
        expect(json['nguon_tham_khao'], 'Sách Văn khấn cổ truyền Việt Nam');
        expect(json['do_pho_bien'], 85);
      });

      test('uses snake_case keys', () {
        final json = fullVanKhan().toJson();
        final expectedKeys = [
          'id',
          'ten_bai',
          'phan_loai',
          'dip_dung',
          'le_vat',
          'noi_dung',
          'huong_dan_doc',
          'kieng_ky',
          'nguon_tham_khao',
          'do_pho_bien',
        ];

        expect(json.keys.toList(), expectedKeys);
      });

      test('serialises doPhoBien default value of 50', () {
        final vanKhan = VanKhan(
          id: 'vk_default',
          tenBai: 'Bài mặc định',
          phanLoai: 'Khác',
          dipDung: const ['Dịp khác'],
          leVat: const ['Hương thơm'],
          noiDung: 'Nội dung',
          huongDanDoc: 'Hướng dẫn',
          kiengKy: const [],
          nguonThamKhao: 'Tự biên soạn',
        );

        expect(vanKhan.toJson()['do_pho_bien'], 50);
      });

      test('preserves List<String> types for list fields', () {
        final json = fullVanKhan().toJson();

        expect(json['dip_dung'], isA<List<String>>());
        expect(json['le_vat'], isA<List<String>>());
        expect(json['kieng_ky'], isA<List<String>>());
      });

      test('serialises empty lists correctly', () {
        final vanKhan = VanKhan(
          id: 'vk_empty',
          tenBai: 'Bài rỗng',
          phanLoai: 'Test',
          dipDung: const [],
          leVat: const [],
          noiDung: '',
          huongDanDoc: '',
          kiengKy: const [],
          nguonThamKhao: '',
        );
        final json = vanKhan.toJson();

        expect(json['dip_dung'], isEmpty);
        expect(json['le_vat'], isEmpty);
        expect(json['kieng_ky'], isEmpty);
      });
    });
  });
}
