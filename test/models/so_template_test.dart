import 'package:flutter_test/flutter_test.dart';
import 'package:so_viet/data/models/so_template.dart';
import 'package:so_viet/data/models/khach_hang.dart';

void main() {
  group('ThongTinGiaChu - Family Members Mapping', () {
    test('toMap() with isHanTu = false should format family members in Hán-Việt', () {
      final family = [
        ThanhVienGiaDinh(
          khachHangId: 1,
          hoTen: 'Trần Thị B',
          quanHe: 'Vợ',
          namSinh: 'Kỷ Tỵ 1989',
        ),
        ThanhVienGiaDinh(
          khachHangId: 1,
          hoTen: 'Nguyễn Văn C',
          quanHe: 'Con trai',
          namSinh: 'Ất Mùi 2015',
        ),
      ];

      final giaChu = ThongTinGiaChu(
        hoTen: 'Nguyễn Văn A',
        namSinh: 'Đinh Mão 1987',
        diaChi: 'Hà Nội',
        mucDich: 'Cầu an',
        ngayLamLe: DateTime(2026, 7, 3),
        thanhViens: family,
      );

      final map = giaChu.toMap(isHanTu: false);
      expect(map['ho_ten'], 'Nguyễn Văn A');
      expect(
        map['nam_sinh'],
        'Đinh Mão 1987, hiệp đồng bản gia quyến thê Trần Thị B sinh thời Kỷ Tỵ 1989 hành canh 38 tuổi bản niên hạn Vân Hớn tinh quân hạn ngộ Huỳnh Tuyền, nam tử Nguyễn Văn C sinh thời Ất Mùi 2015 hành canh 12 tuổi bản niên hạn Thủy Diệu tinh quân hạn ngộ Ngũ Mộ',
      );
    });

    test('toMap() with isHanTu = true should format family members in Hán tự', () {
      final family = [
        ThanhVienGiaDinh(
          khachHangId: 1,
          hoTen: 'Trần Thị B',
          quanHe: 'Vợ',
          namSinh: 'Kỷ Tỵ 1989',
        ),
        ThanhVienGiaDinh(
          khachHangId: 1,
          hoTen: 'Nguyễn Văn C',
          quanHe: 'Con trai',
          namSinh: 'Ất Mùi 2015',
        ),
      ];

      final giaChu = ThongTinGiaChu(
        hoTen: 'Nguyễn Văn A',
        namSinh: 'Đinh Mão 1987',
        diaChi: 'Hà Nội',
        mucDich: 'Cầu an',
        ngayLamLe: DateTime(2026, 7, 3),
        thanhViens: family,
      );

      final map = giaChu.toMap(isHanTu: true);
      expect(map['ho_ten'], '阮文A');
      expect(
        map['nam_sinh'],
        'Đinh Mão 1987、協同本家眷妻：陳氏B 生時Kỷ Tỵ 1989行年38歲本年限雲漢星君照臨限遇黃泉、男子：阮文C 生時Ất Mùi 2015行年12歲本年限水曜星君照臨限遇五墓',
      );
    });
  });
}
