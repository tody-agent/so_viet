import 'package:flutter/material.dart';
import 'package:mocktail/mocktail.dart';
import 'package:provider/provider.dart';

import 'package:so_viet/data/local/database_helper.dart';
import 'package:so_viet/data/models/gia_tien.dart';
import 'package:so_viet/data/models/khach_hang.dart';
import 'package:so_viet/data/models/lich_cung.dart';
import 'package:so_viet/l10n/app_localizations.dart';
import 'package:so_viet/presentation/providers/settings_provider.dart';

// ═══════════════════════════════════════════════════════
// MOCK CLASSES
// ═══════════════════════════════════════════════════════

class MockDatabaseHelper extends Mock implements DatabaseHelper {}

// ═══════════════════════════════════════════════════════
// TEST DATA FACTORIES
// ═══════════════════════════════════════════════════════

KhachHang createTestKhachHang({
  int? id,
  String hoTenChu = 'Nguyễn Văn An',
  String diaChi = '123 Đường Lê Lợi, Q.1, TP.HCM',
  String? soDienThoai = '0901234567',
  String? namSinhChu = '1985',
  String? tuoi = '41',
  String? ghiChu,
  DateTime? ngayTao,
  String? ngaySinhDuong,
  String? ngaySinhAm,
  String? gioSinhAm,
  String? quocGia = 'Việt Nam quốc',
  String? tinhThanh,
  String? quanHuyen,
  String? phuongXa,
  String? thonXom,
  String? soNha,
  String? huongGui = 'đầu vu',
  bool dungDiaChiCauTruc = false,
  String? hoTenTamLinh,
  bool dungTenTamLinh = false,
  bool isBanKhoan = false,
}) {
  return KhachHang(
    id: id,
    hoTenChu: hoTenChu,
    diaChi: diaChi,
    soDienThoai: soDienThoai,
    namSinhChu: namSinhChu,
    tuoi: tuoi,
    ghiChu: ghiChu,
    ngayTao: ngayTao ?? DateTime(2026, 1, 15),
    ngaySinhDuong: ngaySinhDuong,
    ngaySinhAm: ngaySinhAm,
    gioSinhAm: gioSinhAm,
    quocGia: quocGia,
    tinhThanh: tinhThanh,
    quanHuyen: quanHuyen,
    phuongXa: phuongXa,
    thonXom: thonXom,
    soNha: soNha,
    huongGui: huongGui,
    dungDiaChiCauTruc: dungDiaChiCauTruc,
    hoTenTamLinh: hoTenTamLinh,
    dungTenTamLinh: dungTenTamLinh,
    isBanKhoan: isBanKhoan,
  );
}

ThanhVienGiaDinh createTestThanhVien({
  int? id,
  int khachHangId = 1,
  String hoTen = 'Nguyễn Thị Bình',
  String quanHe = 'Vợ',
  String? namSinh = '1987',
  String? tuoi = '39',
  bool conSong = true,
}) {
  return ThanhVienGiaDinh(
    id: id,
    khachHangId: khachHangId,
    hoTen: hoTen,
    quanHe: quanHe,
    namSinh: namSinh,
    tuoi: tuoi,
    conSong: conSong,
  );
}

GiaTien createTestGiaTien({
  int? id,
  String hoTen = 'Nguyễn Văn Tổ',
  String quanHe = 'Ông nội',
  DateTime? ngaySinh,
  DateTime? ngayMat,
  int? ngayGioAm = 15,
  int? thangGioAm = 7,
}) {
  return GiaTien(
    id: id,
    hoTen: hoTen,
    quanHe: quanHe,
    ngaySinh: ngaySinh,
    ngayMat: ngayMat,
    ngayGioAm: ngayGioAm,
    thangGioAm: thangGioAm,
  );
}

LichCung createTestLichCung({
  int? id,
  int khachHangId = 1,
  DateTime? ngayCung,
  String? soTemplateId = 'so_001',
  String? vanKhanId = 'vk_001',
  String? ghiChu,
}) {
  return LichCung(
    id: id,
    khachHangId: khachHangId,
    ngayCung: ngayCung ?? DateTime(2026, 7, 15),
    soTemplateId: soTemplateId,
    vanKhanId: vanKhanId,
    ghiChu: ghiChu,
  );
}

// ═══════════════════════════════════════════════════════
// TEST APP WRAPPER
// ═══════════════════════════════════════════════════════

/// Wraps a widget with necessary providers and localization for testing
Widget createTestApp({
  required Widget child,
  SettingsProvider? settingsProvider,
}) {
  return MultiProvider(
    providers: [
      ChangeNotifierProvider<SettingsProvider>(
        create: (_) => settingsProvider ?? SettingsProvider(),
      ),
    ],
    child: MaterialApp(
      locale: const Locale('vi'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: child,
    ),
  );
}

// ═══════════════════════════════════════════════════════
// MOCK SETUP HELPERS
// ═══════════════════════════════════════════════════════

/// Set up a MockDatabaseHelper with default stubs for common operations
MockDatabaseHelper createMockDb() {
  final mockDb = MockDatabaseHelper();

  // Default stubs — override in individual tests as needed
  when(() => mockDb.getAllKhachHang(searchKeyword: any(named: 'searchKeyword')))
      .thenAnswer((_) async => <KhachHang>[]);
  when(() => mockDb.getAllGiaTien())
      .thenAnswer((_) async => <GiaTien>[]);
  when(() => mockDb.getUpcomingLichCung(any(), any()))
      .thenAnswer((_) async => <LichCung>[]);
  when(() => mockDb.getFavoriteVanKhanIds())
      .thenAnswer((_) async => <String>[]);

  return mockDb;
}
