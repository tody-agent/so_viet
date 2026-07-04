import 'package:flutter_test/flutter_test.dart';
import 'package:so_viet/core/utils/lunar_calendar.dart';
import 'package:so_viet/core/utils/van_khan_parser.dart';
import 'package:so_viet/data/models/khach_hang.dart';

void main() {
  group('VanKhanParser Tests', () {
    test('Should keep text unchanged if no customer and date are provided', () {
      const raw = 'Gia chủ con là:.................... Ngụ tại:....................';
      final parsed = VanKhanParser.parse(rawContent: raw);
      expect(parsed, raw);
    });

    test('Should replace date if lunarInfo is provided', () {
      const raw = 'Hôm nay là ngày... tháng... năm... âm lịch. Con kính lạy...';
      final info = LunarInfo(
        solarDate: DateTime(2026, 7, 4),
        lunarDay: 20,
        lunarMonth: 5,
        lunarYear: 2026,
        canChiNgay: 'Mậu Tý',
        canChiThang: 'Giáp Ngọ',
        canChiNam: 'Bính Ngọ',
        tietKhi: 'Hạ Chí',
        isLeapMonth: false,
      );

      final parsed = VanKhanParser.parse(rawContent: raw, lunarInfo: info);
      expect(parsed, contains('Hôm nay là ngày 20 tháng 5 năm Bính Ngọ'));
    });

    test('Should replace customer details and family members', () {
      const raw = 'Gia chủ con là:................................................\nNgụ tại:.........................................................................';
      
      final kh = KhachHang(
        id: 1,
        hoTenChu: 'Nguyễn Văn A',
        diaChi: 'Hà Nội',
        namSinhChu: '1980',
        tuoi: '47',
      );

      final members = [
        ThanhVienGiaDinh(
          id: 2,
          khachHangId: 1,
          hoTen: 'Trần Thị B',
          quanHe: 'Vợ',
          namSinh: '1982',
        ),
        ThanhVienGiaDinh(
          id: 3,
          khachHangId: 1,
          hoTen: 'Nguyễn Văn C',
          quanHe: 'Con trai',
          namSinh: '2010',
        ),
      ];

      final parsed = VanKhanParser.parse(
        rawContent: raw,
        khachHang: kh,
        selectedMembers: members,
      );

      expect(parsed, contains('Gia chủ chúng con là: Nguyễn Văn A tuổi 47 (sinh năm 1980), cùng thê Trần Thị B (sinh năm 1982), nam tử Nguyễn Văn C (sinh năm 2010)'));
      expect(parsed, contains('Ngụ tại: Hà Nội'));
    });
  });
}
