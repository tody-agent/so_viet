import 'package:flutter_test/flutter_test.dart';

import 'package:so_viet/data/datasources/van_khan_data.dart';
import 'package:so_viet/data/datasources/so_templates_data.dart';
import 'package:so_viet/data/datasources/nghi_le_data.dart';

void main() {
  group('VanKhanData integrity', () {
    test('all entries have non-empty IDs', () {
      for (final vk in VanKhanData.all) {
        expect(vk.id.isNotEmpty, isTrue,
            reason: 'VanKhan "${vk.tenBai}" has empty ID');
      }
    });

    test('all entries have unique IDs', () {
      final ids = VanKhanData.all.map((vk) => vk.id).toList();
      expect(ids.toSet().length, equals(ids.length),
          reason: 'VanKhan IDs are not unique');
    });

    test('all entries have non-empty tenBai', () {
      for (final vk in VanKhanData.all) {
        expect(vk.tenBai.isNotEmpty, isTrue,
            reason: 'VanKhan ${vk.id} has empty tenBai');
      }
    });

    test('all entries have non-empty phanLoai', () {
      for (final vk in VanKhanData.all) {
        expect(vk.phanLoai.isNotEmpty, isTrue,
            reason: 'VanKhan ${vk.id} has empty phanLoai');
      }
    });

    test('all entries have non-empty noiDung', () {
      for (final vk in VanKhanData.all) {
        expect(vk.noiDung.isNotEmpty, isTrue,
            reason: 'VanKhan ${vk.id} has empty noiDung');
      }
    });

    test('data has reasonable number of entries', () {
      expect(VanKhanData.all.length, greaterThanOrEqualTo(50),
          reason: 'Expected at least 50 van khan entries');
    });
  });

  group('SoTemplatesData integrity', () {
    test('all entries have non-empty IDs', () {
      for (final st in SoTemplatesData.all) {
        expect(st.id.isNotEmpty, isTrue,
            reason: 'SoTemplate "${st.tenSo}" has empty ID');
      }
    });

    test('all entries have unique IDs', () {
      final ids = SoTemplatesData.all.map((st) => st.id).toList();
      expect(ids.toSet().length, equals(ids.length),
          reason: 'SoTemplate IDs are not unique');
    });

    test('all entries have non-empty tenSo', () {
      for (final st in SoTemplatesData.all) {
        expect(st.tenSo.isNotEmpty, isTrue,
            reason: 'SoTemplate ${st.id} has empty tenSo');
      }
    });

    test('all entries have non-empty noiDung', () {
      for (final st in SoTemplatesData.all) {
        expect(st.noiDungHanViet.isNotEmpty, isTrue,
            reason: 'SoTemplate ${st.id} has empty noiDungHanViet');
      }
    });
  });

  group('NghiLeData integrity', () {
    test('all entries have non-empty IDs', () {
      for (final nl in NghiLeData.all) {
        expect(nl.id.isNotEmpty, isTrue,
            reason: 'NghiLe "${nl.tenNghiLe}" has empty ID');
      }
    });

    test('all entries have unique IDs', () {
      final ids = NghiLeData.all.map((nl) => nl.id).toList();
      expect(ids.toSet().length, equals(ids.length),
          reason: 'NghiLe IDs are not unique');
    });

    test('all entries have non-empty tenNghiLe', () {
      for (final nl in NghiLeData.all) {
        expect(nl.tenNghiLe.isNotEmpty, isTrue,
            reason: 'NghiLe ${nl.id} has empty tenNghiLe');
      }
    });

    test('all entries have positive soLay', () {
      for (final nl in NghiLeData.all) {
        expect(nl.soLay, greaterThan(0),
            reason: 'NghiLe ${nl.id} has non-positive soLay');
      }
    });

    test('all entries have non-empty trinhTuCung', () {
      for (final nl in NghiLeData.all) {
        expect(nl.trinhTuCung.isNotEmpty, isTrue,
            reason: 'NghiLe ${nl.id} has empty trinhTuCung');
      }
    });
  });
}
