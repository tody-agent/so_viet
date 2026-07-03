import 'package:flutter_test/flutter_test.dart';
import 'package:so_viet/core/constants/app_constants.dart';
import 'package:so_viet/data/datasources/so_templates_data.dart';
import 'package:so_viet/data/datasources/van_khan_data.dart';

void main() {
  group('Nghi lễ chuyên nghiệp (Thầy cúng) - TDD Tests', () {
    test('AppConstants must contain new category and sớ types', () {
      expect(AppConstants.phanLoaiVanKhan['khoa_nghi'], 'Khoa nghi - Thầy cúng');
      expect(AppConstants.loaiSo['dia_mach'], 'Sớ Điền Hoàn Địa Mạch');
      expect(AppConstants.loaiSo['cai_tang'], 'Sớ Cải Táng');
      expect(AppConstants.loaiSo['tran_trach'], 'Sớ Trấn Trạch');
      expect(AppConstants.loaiSo['chung_that_bach_nhat'], 'Sớ Chung Thất - Bách Nhật');
    });

    test('SoTemplatesData must contain new templates (so_021 -> so_024)', () {
      final so021 = SoTemplatesData.findById('so_021');
      expect(so021, isNotNull);
      expect(so021!.tenSo, 'Sớ Điền Hoàn Địa Mạch');
      expect(so021.loaiSo, 'dia_mach');
      expect(so021.noiDungHanTu, isNotNull);
      expect(so021.noiDungHanTu, contains('地靈人傑'));

      final so022 = SoTemplatesData.findById('so_022');
      expect(so022, isNotNull);
      expect(so022!.tenSo, 'Sớ Cải Táng');
      expect(so022.loaiSo, 'cai_tang');
      expect(so022.noiDungHanTu, isNotNull);
      expect(so022.noiDungHanTu, contains('改葬遷移'));

      final so023 = SoTemplatesData.findById('so_023');
      expect(so023, isNotNull);
      expect(so023!.tenSo, 'Sớ Trấn Trạch');
      expect(so023.loaiSo, 'tran_trach');
      expect(so023.noiDungHanTu, isNotNull);
      expect(so023.noiDungHanTu, contains('宅吉人安'));

      final so024 = SoTemplatesData.findById('so_024');
      expect(so024, isNotNull);
      expect(so024!.tenSo, 'Sớ Chung Thất - Bách Nhật');
      expect(so024.loaiSo, 'chung_that_bach_nhat');
      expect(so024.noiDungHanTu, isNotNull);
      expect(so024.noiDungHanTu, contains('頭七七七 / 百日'));
    });

    test('VanKhanData must contain new prayers (vk_057 -> vk_062)', () {
      final list = VanKhanData.all;
      final ids = ['vk_057', 'vk_058', 'vk_059', 'vk_060', 'vk_061', 'vk_062'];
      
      for (final id in ids) {
        final vk = list.firstWhere((item) => item.id == id, orElse: () => null as dynamic);
        expect(vk, isNotNull, reason: 'Văn khấn $id không tồn tại');
        expect(vk.phanLoai, 'khoa_nghi');
      }
    });
  });
}
