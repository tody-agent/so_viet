import 'package:flutter_test/flutter_test.dart';
import 'package:so_viet/data/models/khach_hang.dart';

void main() {
  group('KhachHang - new date fields', () {
    test('should support ngaySinhDuong, ngaySinhAm, gioSinhAm fields', () {
      final kh = KhachHang(
        hoTenChu: 'Nguyễn Văn A',
        diaChi: 'Hà Nội',
        ngaySinhDuong: '1983-11-02',
        ngaySinhAm: '1983-09-28',
        gioSinhAm: 'Tý (23h-1h)',
      );

      expect(kh.ngaySinhDuong, '1983-11-02');
      expect(kh.ngaySinhAm, '1983-09-28');
      expect(kh.gioSinhAm, 'Tý (23h-1h)');
    });

    test('toMap should include new date fields', () {
      final kh = KhachHang(
        hoTenChu: 'Nguyễn Văn A',
        diaChi: 'Hà Nội',
        ngaySinhDuong: '1983-11-02',
        ngaySinhAm: '1983-09-28',
        gioSinhAm: 'Tý (23h-1h)',
      );

      final map = kh.toMap();
      expect(map['ngay_sinh_duong'], '1983-11-02');
      expect(map['ngay_sinh_am'], '1983-09-28');
      expect(map['gio_sinh_am'], 'Tý (23h-1h)');
    });

    test('fromMap should read new date fields', () {
      final map = {
        'ho_ten_chu': 'Nguyễn Văn A',
        'dia_chi': 'Hà Nội',
        'ngay_tao': DateTime.now().toIso8601String(),
        'ngay_sinh_duong': '1983-11-02',
        'ngay_sinh_am': '1983-09-28',
        'gio_sinh_am': 'Tý (23h-1h)',
      };

      final kh = KhachHang.fromMap(map);
      expect(kh.ngaySinhDuong, '1983-11-02');
      expect(kh.ngaySinhAm, '1983-09-28');
      expect(kh.gioSinhAm, 'Tý (23h-1h)');
    });

    test('fromMap should handle null date fields gracefully', () {
      final map = {
        'ho_ten_chu': 'Nguyễn Văn A',
        'dia_chi': 'Hà Nội',
        'ngay_tao': DateTime.now().toIso8601String(),
      };

      final kh = KhachHang.fromMap(map);
      expect(kh.ngaySinhDuong, isNull);
      expect(kh.ngaySinhAm, isNull);
      expect(kh.gioSinhAm, isNull);
    });

    test('copyWith should support new date fields', () {
      final kh = KhachHang(
        hoTenChu: 'Nguyễn Văn A',
        diaChi: 'Hà Nội',
      );

      final updated = kh.copyWith(
        ngaySinhDuong: '1983-11-02',
        ngaySinhAm: '1983-09-28',
        gioSinhAm: 'Tý (23h-1h)',
      );

      expect(updated.ngaySinhDuong, '1983-11-02');
      expect(updated.ngaySinhAm, '1983-09-28');
      expect(updated.gioSinhAm, 'Tý (23h-1h)');
      // Original fields preserved
      expect(updated.hoTenChu, 'Nguyễn Văn A');
      expect(updated.diaChi, 'Hà Nội');
    });
  });

  group('ThanhVienGiaDinh - new date fields', () {
    test('should support ngaySinhDuong, ngaySinhAm, gioSinhAm fields', () {
      final tv = ThanhVienGiaDinh(
        khachHangId: 1,
        hoTen: 'Nguyễn Thị B',
        quanHe: 'Vợ',
        ngaySinhDuong: '1985-03-15',
        ngaySinhAm: '1985-01-24',
        gioSinhAm: 'Mão (5h-7h)',
      );

      expect(tv.ngaySinhDuong, '1985-03-15');
      expect(tv.ngaySinhAm, '1985-01-24');
      expect(tv.gioSinhAm, 'Mão (5h-7h)');
    });

    test('toMap should include new date fields', () {
      final tv = ThanhVienGiaDinh(
        khachHangId: 1,
        hoTen: 'Nguyễn Thị B',
        quanHe: 'Vợ',
        ngaySinhDuong: '1985-03-15',
        ngaySinhAm: '1985-01-24',
        gioSinhAm: 'Mão (5h-7h)',
      );

      final map = tv.toMap();
      expect(map['ngay_sinh_duong'], '1985-03-15');
      expect(map['ngay_sinh_am'], '1985-01-24');
      expect(map['gio_sinh_am'], 'Mão (5h-7h)');
    });

    test('fromMap should read new date fields', () {
      final map = {
        'khach_hang_id': 1,
        'ho_ten': 'Nguyễn Thị B',
        'quan_he': 'Vợ',
        'ngay_sinh_duong': '1985-03-15',
        'ngay_sinh_am': '1985-01-24',
        'gio_sinh_am': 'Mão (5h-7h)',
      };

      final tv = ThanhVienGiaDinh.fromMap(map);
      expect(tv.ngaySinhDuong, '1985-03-15');
      expect(tv.ngaySinhAm, '1985-01-24');
      expect(tv.gioSinhAm, 'Mão (5h-7h)');
    });

    test('fromMap should handle null date fields gracefully', () {
      final map = {
        'khach_hang_id': 1,
        'ho_ten': 'Nguyễn Thị B',
        'quan_he': 'Vợ',
      };

      final tv = ThanhVienGiaDinh.fromMap(map);
      expect(tv.ngaySinhDuong, isNull);
      expect(tv.ngaySinhAm, isNull);
      expect(tv.gioSinhAm, isNull);
    });

    test('copyWith should support new date fields', () {
      final tv = ThanhVienGiaDinh(
        khachHangId: 1,
        hoTen: 'Nguyễn Thị B',
        quanHe: 'Vợ',
      );

      final updated = tv.copyWith(
        ngaySinhDuong: '1985-03-15',
        ngaySinhAm: '1985-01-24',
        gioSinhAm: 'Mão (5h-7h)',
      );

      expect(updated.ngaySinhDuong, '1985-03-15');
      expect(updated.ngaySinhAm, '1985-01-24');
      expect(updated.gioSinhAm, 'Mão (5h-7h)');
    });
  });

  group('GioSinhAm constants', () {
    test('should have 12 giờ can chi', () {
      expect(GioSinhAm.danhSach.length, 12);
      expect(GioSinhAm.danhSach.first, contains('Tý'));
      expect(GioSinhAm.danhSach.last, contains('Hợi'));
    });
  });
}
