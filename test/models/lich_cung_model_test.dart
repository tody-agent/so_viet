import 'package:flutter_test/flutter_test.dart';
import 'package:so_viet/data/models/lich_cung.dart';

void main() {
  group('LichCung Model Tests', () {
    test('toMap and fromMap conversion works correctly', () {
      final now = DateTime.now();
      final lc = LichCung(
        id: 1,
        khachHangId: 42,
        ngayCung: now,
        soTemplateId: 'so_001',
        vanKhanId: 'vk_001',
        ghiChu: 'Lễ cầu an gia đạo',
        hoTenChu: 'Nguyễn Văn A',
        diaChi: 'Hà Nội',
      );

      final map = lc.toMap();
      expect(map['id'], 1);
      expect(map['khach_hang_id'], 42);
      expect(map['ngay_cung'], now.toIso8601String());
      expect(map['so_template_id'], 'so_001');
      expect(map['van_khan_id'], 'vk_001');
      expect(map['ghi_chu'], 'Lễ cầu an gia đạo');
      // hoTenChu and diaChi are read-only joined fields, not saved in toMap
      expect(map.containsKey('ho_ten_chu'), isFalse);
      expect(map.containsKey('dia_chi'), isFalse);

      final mapFromDb = {
        'id': 1,
        'khach_hang_id': 42,
        'ngay_cung': now.toIso8601String(),
        'so_template_id': 'so_001',
        'van_khan_id': 'vk_001',
        'ghi_chu': 'Lễ cầu an gia đạo',
        'ho_ten_chu': 'Nguyễn Văn A',
        'dia_chi': 'Hà Nội',
      };

      final lcFromMap = LichCung.fromMap(mapFromDb);
      expect(lcFromMap.id, 1);
      expect(lcFromMap.khachHangId, 42);
      expect(lcFromMap.ngayCung.isAtSameMomentAs(now), isTrue);
      expect(lcFromMap.soTemplateId, 'so_001');
      expect(lcFromMap.vanKhanId, 'vk_001');
      expect(lcFromMap.ghiChu, 'Lễ cầu an gia đạo');
      expect(lcFromMap.hoTenChu, 'Nguyễn Văn A');
      expect(lcFromMap.diaChi, 'Hà Nội');
    });

    test('copyWith works correctly', () {
      final now = DateTime.now();
      final lc = LichCung(
        id: 1,
        khachHangId: 42,
        ngayCung: now,
        soTemplateId: 'so_001',
        vanKhanId: 'vk_001',
        ghiChu: 'Lễ cầu an gia đạo',
      );

      final updatedLc = lc.copyWith(
        id: 2,
        ghiChu: 'Động thổ làm nhà',
        hoTenChu: 'Trần Thị B',
      );

      expect(updatedLc.id, 2);
      expect(updatedLc.khachHangId, 42);
      expect(updatedLc.ngayCung, now);
      expect(updatedLc.soTemplateId, 'so_001');
      expect(updatedLc.vanKhanId, 'vk_001');
      expect(updatedLc.ghiChu, 'Động thổ làm nhà');
      expect(updatedLc.hoTenChu, 'Trần Thị B');
    });
  });
}
