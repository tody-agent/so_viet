import 'package:flutter_test/flutter_test.dart';
import 'package:so_viet/data/models/gia_tien.dart';

void main() {
  group('GiaTien', () {
    // ── Shared fixtures ──────────────────────────────────────────────
    final ngaySinh = DateTime(1930, 3, 15);
    final ngayMat = DateTime(2005, 12, 1);

    GiaTien fullGiaTien() => GiaTien(
          id: 42,
          hoTen: 'Nguyễn Văn An',
          tenHuy: 'An',
          quanHe: 'Ông nội',
          ngaySinh: ngaySinh,
          ngayMat: ngayMat,
          ngayGioAm: 10,
          thangGioAm: 2,
          noiAnTang: 'Nghĩa trang Bình Hưng Hoà',
          ghiChu: 'Mất do bệnh tuổi già',
        );

    GiaTien minimalGiaTien() => GiaTien(
          hoTen: 'Trần Thị Bé',
          quanHe: 'Bà ngoại',
        );

    // ── toMap / fromMap roundtrip ────────────────────────────────────
    group('toMap() / fromMap() roundtrip', () {
      test('with all fields populated', () {
        final original = fullGiaTien();
        final map = original.toMap();
        final restored = GiaTien.fromMap(map);

        expect(restored.id, original.id);
        expect(restored.hoTen, original.hoTen);
        expect(restored.tenHuy, original.tenHuy);
        expect(restored.quanHe, original.quanHe);
        expect(restored.ngaySinh, original.ngaySinh);
        expect(restored.ngayMat, original.ngayMat);
        expect(restored.ngayGioAm, original.ngayGioAm);
        expect(restored.thangGioAm, original.thangGioAm);
        expect(restored.noiAnTang, original.noiAnTang);
        expect(restored.ghiChu, original.ghiChu);
      });

      test('with nullable fields as null', () {
        final original = minimalGiaTien();
        final map = original.toMap();
        final restored = GiaTien.fromMap(map);

        expect(restored.id, isNull);
        expect(restored.hoTen, 'Trần Thị Bé');
        expect(restored.tenHuy, isNull);
        expect(restored.quanHe, 'Bà ngoại');
        expect(restored.ngaySinh, isNull);
        expect(restored.ngayMat, isNull);
        expect(restored.ngayGioAm, isNull);
        expect(restored.thangGioAm, isNull);
        expect(restored.noiAnTang, isNull);
        expect(restored.ghiChu, isNull);
      });
    });

    // ── toMap field-level checks ─────────────────────────────────────
    group('toMap()', () {
      test('should exclude id key when id is null', () {
        final map = minimalGiaTien().toMap();

        expect(map.containsKey('id'), isFalse);
      });

      test('should include id key when id is not null', () {
        final map = fullGiaTien().toMap();

        expect(map.containsKey('id'), isTrue);
        expect(map['id'], 42);
      });

      test('serialises DateTime fields as ISO 8601 strings', () {
        final map = fullGiaTien().toMap();

        expect(map['ngay_sinh'], isA<String>());
        expect(map['ngay_mat'], isA<String>());
        expect(map['ngay_sinh'], ngaySinh.toIso8601String());
        expect(map['ngay_mat'], ngayMat.toIso8601String());
      });

      test('maps every Dart field to its snake_case key', () {
        final map = fullGiaTien().toMap();

        expect(map['ho_ten'], 'Nguyễn Văn An');
        expect(map['ten_huy'], 'An');
        expect(map['quan_he'], 'Ông nội');
        expect(map['ngay_gio_am'], 10);
        expect(map['thang_gio_am'], 2);
        expect(map['noi_an_tang'], 'Nghĩa trang Bình Hưng Hoà');
        expect(map['ghi_chu'], 'Mất do bệnh tuổi già');
      });
    });

    // ── fromMap with DateTime parsing ────────────────────────────────
    group('fromMap() DateTime parsing', () {
      test('parses ngaySinh from ISO 8601 string', () {
        final map = {
          'ho_ten': 'Lê Văn Tâm',
          'quan_he': 'Cha',
          'ngay_sinh': '1955-08-20T00:00:00.000',
        };
        final model = GiaTien.fromMap(map);

        expect(model.ngaySinh, DateTime(1955, 8, 20));
      });

      test('parses ngayMat from ISO 8601 string', () {
        final map = {
          'ho_ten': 'Phạm Thị Hoa',
          'quan_he': 'Mẹ',
          'ngay_mat': '2010-01-05T00:00:00.000',
        };
        final model = GiaTien.fromMap(map);

        expect(model.ngayMat, DateTime(2010, 1, 5));
      });

      test('handles null DateTime fields gracefully', () {
        final map = {
          'ho_ten': 'Võ Văn Hùng',
          'quan_he': 'Ông ngoại',
          'ngay_sinh': null,
          'ngay_mat': null,
        };
        final model = GiaTien.fromMap(map);

        expect(model.ngaySinh, isNull);
        expect(model.ngayMat, isNull);
      });

      test('parses date-only ISO 8601 string (no time component)', () {
        final map = {
          'ho_ten': 'Đỗ Thị Mai',
          'quan_he': 'Bà nội',
          'ngay_sinh': '1928-06-15',
          'ngay_mat': '2000-11-30',
        };
        final model = GiaTien.fromMap(map);

        expect(model.ngaySinh, DateTime(1928, 6, 15));
        expect(model.ngayMat, DateTime(2000, 11, 30));
      });
    });

    // ── copyWith ─────────────────────────────────────────────────────
    group('copyWith()', () {
      test('overrides id only', () {
        final original = fullGiaTien();
        final copy = original.copyWith(id: 99);

        expect(copy.id, 99);
        expect(copy.hoTen, original.hoTen);
        expect(copy.quanHe, original.quanHe);
      });

      test('overrides hoTen only', () {
        final copy = fullGiaTien().copyWith(hoTen: 'Nguyễn Văn Bình');

        expect(copy.hoTen, 'Nguyễn Văn Bình');
        expect(copy.id, 42);
      });

      test('overrides tenHuy only', () {
        final copy = fullGiaTien().copyWith(tenHuy: 'Bình');

        expect(copy.tenHuy, 'Bình');
      });

      test('overrides quanHe only', () {
        final copy = fullGiaTien().copyWith(quanHe: 'Cha');

        expect(copy.quanHe, 'Cha');
      });

      test('overrides ngaySinh only', () {
        final newDate = DateTime(1940, 5, 1);
        final copy = fullGiaTien().copyWith(ngaySinh: newDate);

        expect(copy.ngaySinh, newDate);
        expect(copy.ngayMat, ngayMat);
      });

      test('overrides ngayMat only', () {
        final newDate = DateTime(2020, 7, 14);
        final copy = fullGiaTien().copyWith(ngayMat: newDate);

        expect(copy.ngayMat, newDate);
        expect(copy.ngaySinh, ngaySinh);
      });

      test('overrides ngayGioAm only', () {
        final copy = fullGiaTien().copyWith(ngayGioAm: 25);

        expect(copy.ngayGioAm, 25);
      });

      test('overrides thangGioAm only', () {
        final copy = fullGiaTien().copyWith(thangGioAm: 11);

        expect(copy.thangGioAm, 11);
      });

      test('overrides noiAnTang only', () {
        final copy =
            fullGiaTien().copyWith(noiAnTang: 'Nghĩa trang Thành phố');

        expect(copy.noiAnTang, 'Nghĩa trang Thành phố');
      });

      test('overrides ghiChu only', () {
        final copy = fullGiaTien().copyWith(ghiChu: 'Không rõ nguyên nhân');

        expect(copy.ghiChu, 'Không rõ nguyên nhân');
      });

      test('returns new instance preserving all original values when no args',
          () {
        final original = fullGiaTien();
        final copy = original.copyWith();

        expect(copy.id, original.id);
        expect(copy.hoTen, original.hoTen);
        expect(copy.tenHuy, original.tenHuy);
        expect(copy.quanHe, original.quanHe);
        expect(copy.ngaySinh, original.ngaySinh);
        expect(copy.ngayMat, original.ngayMat);
        expect(copy.ngayGioAm, original.ngayGioAm);
        expect(copy.thangGioAm, original.thangGioAm);
        expect(copy.noiAnTang, original.noiAnTang);
        expect(copy.ghiChu, original.ghiChu);
      });
    });
  });
}
