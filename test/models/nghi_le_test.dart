import 'package:flutter_test/flutter_test.dart';
import 'package:so_viet/data/models/nghi_le.dart';

void main() {
  group('NghiLe', () {
    // ── Shared fixture ───────────────────────────────────────────────
    NghiLe fullNghiLe() => const NghiLe(
          id: 'nl_cung_tat_nien',
          tenNghiLe: 'Cúng Tất niên',
          dipCung: 'Chiều 30 Tết âm lịch',
          thoiGian: 'Giờ Mùi (13h-15h)',
          huongDat: 'Hướng Nam',
          leVatChay: ['Hương', 'Hoa cúc vàng', 'Trái cây ngũ quả', 'Xôi'],
          leVatMan: ['Gà luộc', 'Thịt heo luộc', 'Giò chả', 'Bánh chưng'],
          doMa: ['Tiền vàng', 'Quần áo giấy'],
          trinhTuCung: [
            'Bày lễ lên bàn thờ',
            'Thắp hương',
            'Đọc văn khấn',
            'Lạy 3 lạy',
            'Đợi hương tàn, hạ lễ',
          ],
          soLay: 4,
          kiengKy: [
            'Không để bàn thờ bẩn',
            'Không cúng hoa giả',
          ],
          ghiChu: 'Nên mời cả gia đình cùng tham dự',
        );

    // ── Constructor with required + optional fields ──────────────────
    group('Constructor', () {
      test('with all required and optional fields', () {
        final nghiLe = fullNghiLe();

        expect(nghiLe.id, 'nl_cung_tat_nien');
        expect(nghiLe.tenNghiLe, 'Cúng Tất niên');
        expect(nghiLe.dipCung, 'Chiều 30 Tết âm lịch');
        expect(nghiLe.thoiGian, 'Giờ Mùi (13h-15h)');
        expect(nghiLe.huongDat, 'Hướng Nam');
        expect(nghiLe.leVatChay, hasLength(4));
        expect(nghiLe.leVatMan, hasLength(4));
        expect(nghiLe.doMa, hasLength(2));
        expect(nghiLe.trinhTuCung, hasLength(5));
        expect(nghiLe.soLay, 4);
        expect(nghiLe.kiengKy, hasLength(2));
        expect(nghiLe.ghiChu, 'Nên mời cả gia đình cùng tham dự');
      });

      test('with only required fields uses correct defaults', () {
        final nghiLe = NghiLe(
          id: 'nl_cung_ram',
          tenNghiLe: 'Cúng Rằm tháng Giêng',
          dipCung: 'Rằm tháng Giêng',
          thoiGian: 'Giờ Ngọ (11h-13h)',
          huongDat: 'Hướng Đông',
          leVatChay: const ['Hương', 'Hoa', 'Quả'],
          leVatMan: const ['Xôi gấc', 'Gà luộc'],
          trinhTuCung: const ['Thắp hương', 'Đọc văn khấn', 'Lạy'],
          kiengKy: const ['Không nói tục'],
        );

        // defaults
        expect(nghiLe.soLay, 3);
        expect(nghiLe.doMa, isEmpty);
        expect(nghiLe.ghiChu, '');
      });

      test('list fields hold the correct Vietnamese content', () {
        final nghiLe = fullNghiLe();

        expect(nghiLe.leVatChay, contains('Hoa cúc vàng'));
        expect(nghiLe.leVatMan, contains('Bánh chưng'));
        expect(nghiLe.doMa, contains('Tiền vàng'));
        expect(nghiLe.trinhTuCung.first, 'Bày lễ lên bàn thờ');
        expect(nghiLe.kiengKy, contains('Không cúng hoa giả'));
      });
    });

    // ── Default values ───────────────────────────────────────────────
    group('Default values', () {
      test('soLay defaults to 3', () {
        final nghiLe = NghiLe(
          id: 'nl_test_default',
          tenNghiLe: 'Test mặc định',
          dipCung: 'Dịp test',
          thoiGian: 'Sáng',
          huongDat: 'Bắc',
          leVatChay: const ['Hương'],
          leVatMan: const ['Thịt'],
          trinhTuCung: const ['Lạy'],
          kiengKy: const [],
        );

        expect(nghiLe.soLay, 3);
      });

      test('doMa defaults to empty list (const [])', () {
        final nghiLe = NghiLe(
          id: 'nl_test_doma',
          tenNghiLe: 'Test đồ mã',
          dipCung: 'Dịp test',
          thoiGian: 'Trưa',
          huongDat: 'Tây',
          leVatChay: const ['Hoa'],
          leVatMan: const ['Giò'],
          trinhTuCung: const ['Khấn'],
          kiengKy: const ['Kiêng'],
        );

        expect(nghiLe.doMa, isA<List<String>>());
        expect(nghiLe.doMa, isEmpty);
      });

      test('ghiChu defaults to empty string', () {
        final nghiLe = NghiLe(
          id: 'nl_test_ghichu',
          tenNghiLe: 'Test ghi chú',
          dipCung: 'Dịp test',
          thoiGian: 'Chiều',
          huongDat: 'Đông',
          leVatChay: const ['Quả'],
          leVatMan: const ['Cá'],
          trinhTuCung: const ['Vái'],
          kiengKy: const [],
        );

        expect(nghiLe.ghiChu, '');
      });

      test('soLay can be overridden', () {
        final nghiLe = NghiLe(
          id: 'nl_override',
          tenNghiLe: 'Cúng giỗ tổ',
          dipCung: 'Ngày giỗ',
          thoiGian: 'Giờ Dần (3h-5h)',
          huongDat: 'Hướng Bắc',
          leVatChay: const ['Hương', 'Hoa'],
          leVatMan: const ['Gà', 'Xôi'],
          trinhTuCung: const ['Thắp hương', 'Khấn'],
          soLay: 5,
          kiengKy: const [],
        );

        expect(nghiLe.soLay, 5);
      });
    });

    // ── Immutability (const constructor) ─────────────────────────────
    group('Immutability', () {
      test('can be created as compile-time const', () {
        const nghiLe = NghiLe(
          id: 'nl_const',
          tenNghiLe: 'Nghi lễ const',
          dipCung: 'Dịp const',
          thoiGian: 'Giờ Tý',
          huongDat: 'Nam',
          leVatChay: ['Hương'],
          leVatMan: ['Gà'],
          trinhTuCung: ['Lạy'],
          kiengKy: [],
        );

        expect(nghiLe.id, 'nl_const');
        expect(nghiLe.soLay, 3);
        expect(nghiLe.doMa, isEmpty);
        expect(nghiLe.ghiChu, '');
      });

      test('two identical const instances are the same object', () {
        const a = NghiLe(
          id: 'nl_identical',
          tenNghiLe: 'Giống nhau',
          dipCung: 'Dịp',
          thoiGian: 'Sáng',
          huongDat: 'Bắc',
          leVatChay: ['Hương'],
          leVatMan: ['Thịt'],
          trinhTuCung: ['Vái'],
          kiengKy: [],
        );
        const b = NghiLe(
          id: 'nl_identical',
          tenNghiLe: 'Giống nhau',
          dipCung: 'Dịp',
          thoiGian: 'Sáng',
          huongDat: 'Bắc',
          leVatChay: ['Hương'],
          leVatMan: ['Thịt'],
          trinhTuCung: ['Vái'],
          kiengKy: [],
        );

        expect(identical(a, b), isTrue);
      });

      test('all fields are final', () {
        // This test verifies the model compiles with final fields.
        // If any field were non-final, the const constructor would fail.
        const nghiLe = NghiLe(
          id: 'nl_final_check',
          tenNghiLe: 'Kiểm tra final',
          dipCung: 'Test',
          thoiGian: 'Tối',
          huongDat: 'Tây',
          leVatChay: [],
          leVatMan: [],
          trinhTuCung: [],
          kiengKy: [],
        );

        // If this compiles and runs, all fields are indeed final.
        expect(nghiLe, isA<NghiLe>());
      });
    });
  });
}
