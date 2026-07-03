import '../../core/utils/sino_vietnamese_converter.dart';

/// Khách hàng (gia chủ thuê thầy cúng làm sớ)
class KhachHang {
  final int? id;
  final String hoTenChu;
  final String diaChi;
  final String? soDienThoai;
  final String? namSinhChu;
  final String? tuoi;
  final String? ghiChu;
  final DateTime ngayTao;
  final DateTime? ngayLamLeGanNhat;
  final String? ngaySinhDuong; // YYYY-MM-DD
  final String? ngaySinhAm;   // YYYY-MM-DD (lunar)
  final String? gioSinhAm;    // e.g. "Tý (23h-1h)"

  // Địa chỉ cấu trúc sớ
  final String? quocGia;
  final String? tinhThanh;
  final String? quanHuyen;
  final String? phuongXa;
  final String? thonXom;
  final String? soNha;
  final String? huongGui; // e.g. "đầu vu", "nghệ vu", "y vu"
  final bool dungDiaChiCauTruc;

  // Thông tin tâm linh chủ hộ
  final String? hoTenTamLinh;
  final bool dungTenTamLinh;
  final bool isBanKhoan;
  final String? noiBanKhoan;
  final String? phapDanhBanKhoan;
  final String? loaiBanKhoan; // e.g. "Đức Ông", "Đức Thánh Trần", "Chùa cửa Phật", "Khác"
  final String? quanHeBanKhoan; // e.g. "Mại tử", "Mại nam", "Mại nữ", "Kí đồng", "Kí sắc"
  final String? ghiChuBanKhoan;

  KhachHang({
    this.id,
    required this.hoTenChu,
    required this.diaChi,
    this.soDienThoai,
    this.namSinhChu,
    this.tuoi,
    this.ghiChu,
    DateTime? ngayTao,
    this.ngayLamLeGanNhat,
    this.ngaySinhDuong,
    this.ngaySinhAm,
    this.gioSinhAm,
    this.quocGia = 'Việt Nam quốc',
    this.tinhThanh,
    this.quanHuyen,
    this.phuongXa,
    this.thonXom,
    this.soNha,
    this.huongGui = 'đầu vu',
    this.dungDiaChiCauTruc = false,
    this.hoTenTamLinh,
    this.dungTenTamLinh = false,
    this.isBanKhoan = false,
    this.noiBanKhoan,
    this.phapDanhBanKhoan,
    this.loaiBanKhoan,
    this.quanHeBanKhoan,
    this.ghiChuBanKhoan,
  }) : ngayTao = ngayTao ?? DateTime.now();

  /// Lấy họ tên hiển thị trong sớ (ưu tiên tên tâm linh nếu được bật)
  String getHoTenTrongSo({bool isHanTu = false}) {
    final name = (dungTenTamLinh && hoTenTamLinh != null && hoTenTamLinh!.isNotEmpty)
        ? hoTenTamLinh!
        : hoTenChu;
    
    // Nếu bán khoán Đức Ông, tùy biến thêm danh xưng
    if (isBanKhoan && quanHeBanKhoan != null && quanHeBanKhoan!.isNotEmpty) {
      final prefix = quanHeBanKhoan!;
      if (isHanTu) {
        final prefixHan = SinoVietnameseConverter.translate(prefix);
        final nameHan = SinoVietnameseConverter.translateName(name);
        return '$prefixHan$nameHan';
      }
      return '$prefix $name';
    }

    return isHanTu ? SinoVietnameseConverter.translateName(name) : name;
  }

  /// Lấy địa chỉ hiển thị trong sớ theo quy tắc đảo ngược truyền thống lớn -> nhỏ
  String getFormattedAddress({bool isHanTu = false}) {
    if (dungDiaChiCauTruc) {
      final qg = quocGia ?? 'Việt Nam quốc';
      final parts = <String>[];
      
      if (isHanTu) {
        final qgHan = SinoVietnameseConverter.translate(qg);
        final tinhHan = tinhThanh != null && tinhThanh!.isNotEmpty 
            ? '${SinoVietnameseConverter.translate(tinhThanh!)}${tinhThanh!.toLowerCase().contains("thành phố") || tinhThanh!.toLowerCase().contains("tp") ? "城庯" : "省"}'
            : '';
        final huyenHan = quanHuyen != null && quanHuyen!.isNotEmpty
            ? '${SinoVietnameseConverter.translate(quanHuyen!)}${quanHuyen!.toLowerCase().contains("quận") ? "郡" : "縣"}'
            : '';
        final xaHan = phuongXa != null && phuongXa!.isNotEmpty
            ? '${SinoVietnameseConverter.translate(phuongXa!)}${phuongXa!.toLowerCase().contains("phường") ? "坊" : "社"}'
            : '';
        final thonHan = thonXom != null && thonXom!.isNotEmpty
            ? '${SinoVietnameseConverter.translate(thonXom!)}${thonXom!.toLowerCase().contains("đường") ? "路" : (thonXom!.toLowerCase().contains("phố") ? "庯" : "村")}'
            : '';
        final nhaHan = soNha != null && soNha!.isNotEmpty
            ? '${SinoVietnameseConverter.translate(soNha!)}'
            : '';
        final huongHan = SinoVietnameseConverter.translate(huongGui ?? 'đầu vu');

        if (qgHan.isNotEmpty) parts.add(qgHan);
        if (tinhHan.isNotEmpty) parts.add(tinhHan);
        if (huyenHan.isNotEmpty) parts.add(huyenHan);
        if (xaHan.isNotEmpty) parts.add(xaHan);
        if (thonHan.isNotEmpty) parts.add(thonHan);
        if (nhaHan.isNotEmpty) parts.add(nhaHan);
        if (huongHan.isNotEmpty) parts.add(huongHan);
        
        return parts.join(' - ');
      } else {
        final tinhHV = tinhThanh != null && tinhThanh!.isNotEmpty 
            ? '$tinhThanh ${tinhThanh!.toLowerCase().contains("thành phố") || tinhThanh!.toLowerCase().contains("tp") ? "thành phố" : "tỉnh"}'
            : '';
        final huyenHV = quanHuyen != null && quanHuyen!.isNotEmpty
            ? '$quanHuyen ${quanHuyen!.toLowerCase().contains("quận") ? "quận" : "huyện"}'
            : '';
        final xaHV = phuongXa != null && phuongXa!.isNotEmpty
            ? '$phuongXa ${phuongXa!.toLowerCase().contains("phường") ? "phường" : "xã"}'
            : '';
        final thonHV = thonXom != null && thonXom!.isNotEmpty ? thonXom! : '';
        final nhaHV = soNha != null && soNha!.isNotEmpty ? soNha! : '';
        final huongHV = huongGui ?? 'đầu vu';

        if (qg.isNotEmpty) parts.add(qg);
        if (tinhHV.isNotEmpty) parts.add(tinhHV);
        if (huyenHV.isNotEmpty) parts.add(huyenHV);
        if (xaHV.isNotEmpty) parts.add(xaHV);
        if (thonHV.isNotEmpty) parts.add(thonHV);
        if (nhaHV.isNotEmpty) parts.add(nhaHV);
        if (huongHV.isNotEmpty) parts.add(huongHV);
        
        return parts.join(' - ');
      }
    } else {
      return isHanTu ? SinoVietnameseConverter.translate(diaChi) : diaChi;
    }
  }

  Map<String, dynamic> toMap() => {
        if (id != null) 'id': id,
        'ho_ten_chu': hoTenChu,
        'dia_chi': diaChi,
        'so_dien_thoai': soDienThoai,
        'nam_sinh_chu': namSinhChu,
        'tuoi': tuoi,
        'ghi_chu': ghiChu,
        'ngay_tao': ngayTao.toIso8601String(),
        'ngay_lam_le_gan_nhat': ngayLamLeGanNhat?.toIso8601String(),
        'ngay_sinh_duong': ngaySinhDuong,
        'ngay_sinh_am': ngaySinhAm,
        'gio_sinh_am': gioSinhAm,
        'quoc_gia': quocGia,
        'tinh_thanh': tinhThanh,
        'quan_huyen': quanHuyen,
        'phuong_xa': phuongXa,
        'thon_xom': thonXom,
        'so_nha': soNha,
        'huong_gui': huongGui,
        'dung_dia_chi_cau_truc': dungDiaChiCauTruc ? 1 : 0,
        'ho_ten_tam_linh': hoTenTamLinh,
        'dung_ten_tam_linh': dungTenTamLinh ? 1 : 0,
        'is_ban_khoan': isBanKhoan ? 1 : 0,
        'noi_ban_khoan': noiBanKhoan,
        'phap_danh_ban_khoan': phapDanhBanKhoan,
        'loai_ban_khoan': loaiBanKhoan,
        'quan_he_ban_khoan': quanHeBanKhoan,
        'ghi_chu_ban_khoan': ghiChuBanKhoan,
      };

  factory KhachHang.fromMap(Map<String, dynamic> m) => KhachHang(
        id: m['id'] as int?,
        hoTenChu: m['ho_ten_chu'] as String,
        diaChi: m['dia_chi'] as String,
        soDienThoai: m['so_dien_thoai'] as String?,
        namSinhChu: m['nam_sinh_chu'] as String?,
        tuoi: m['tuoi'] as String?,
        ghiChu: m['ghi_chu'] as String?,
        ngayTao: DateTime.parse(m['ngay_tao'] as String),
        ngayLamLeGanNhat: m['ngay_lam_le_gan_nhat'] != null
            ? DateTime.parse(m['ngay_lam_le_gan_nhat'] as String)
            : null,
        ngaySinhDuong: m['ngay_sinh_duong'] as String?,
        ngaySinhAm: m['ngay_sinh_am'] as String?,
        gioSinhAm: m['gio_sinh_am'] as String?,
        quocGia: m['quoc_gia'] as String? ?? 'Việt Nam quốc',
        tinhThanh: m['tinh_thanh'] as String?,
        quanHuyen: m['quan_huyen'] as String?,
        phuongXa: m['phuong_xa'] as String?,
        thonXom: m['thon_xom'] as String?,
        soNha: m['so_nha'] as String?,
        huongGui: m['huong_gui'] as String? ?? 'đầu vu',
        dungDiaChiCauTruc: (m['dung_dia_chi_cau_truc'] as int? ?? 0) == 1,
        hoTenTamLinh: m['ho_ten_tam_linh'] as String?,
        dungTenTamLinh: (m['dung_ten_tam_linh'] as int? ?? 0) == 1,
        isBanKhoan: (m['is_ban_khoan'] as int? ?? 0) == 1,
        noiBanKhoan: m['noi_ban_khoan'] as String?,
        phapDanhBanKhoan: m['phap_danh_ban_khoan'] as String?,
        loaiBanKhoan: m['loai_ban_khoan'] as String?,
        quanHeBanKhoan: m['quan_he_ban_khoan'] as String?,
        ghiChuBanKhoan: m['ghi_chu_ban_khoan'] as String?,
      );

  KhachHang copyWith({
    int? id,
    String? hoTenChu,
    String? diaChi,
    String? soDienThoai,
    String? namSinhChu,
    String? tuoi,
    String? ghiChu,
    DateTime? ngayTao,
    DateTime? ngayLamLeGanNhat,
    String? ngaySinhDuong,
    String? ngaySinhAm,
    String? gioSinhAm,
    String? quocGia,
    String? tinhThanh,
    String? quanHuyen,
    String? phuongXa,
    String? thonXom,
    String? soNha,
    String? huongGui,
    bool? dungDiaChiCauTruc,
    String? hoTenTamLinh,
    bool? dungTenTamLinh,
    bool? isBanKhoan,
    String? noiBanKhoan,
    String? phapDanhBanKhoan,
    String? loaiBanKhoan,
    String? quanHeBanKhoan,
    String? ghiChuBanKhoan,
  }) =>
      KhachHang(
        id: id ?? this.id,
        hoTenChu: hoTenChu ?? this.hoTenChu,
        diaChi: diaChi ?? this.diaChi,
        soDienThoai: soDienThoai ?? this.soDienThoai,
        namSinhChu: namSinhChu ?? this.namSinhChu,
        tuoi: tuoi ?? this.tuoi,
        ghiChu: ghiChu ?? this.ghiChu,
        ngayTao: ngayTao ?? this.ngayTao,
        ngayLamLeGanNhat: ngayLamLeGanNhat ?? this.ngayLamLeGanNhat,
        ngaySinhDuong: ngaySinhDuong ?? this.ngaySinhDuong,
        ngaySinhAm: ngaySinhAm ?? this.ngaySinhAm,
        gioSinhAm: gioSinhAm ?? this.gioSinhAm,
        quocGia: quocGia ?? this.quocGia,
        tinhThanh: tinhThanh ?? this.tinhThanh,
        quanHuyen: quanHuyen ?? this.quanHuyen,
        phuongXa: phuongXa ?? this.phuongXa,
        thonXom: thonXom ?? this.thonXom,
        soNha: soNha ?? this.soNha,
        huongGui: huongGui ?? this.huongGui,
        dungDiaChiCauTruc: dungDiaChiCauTruc ?? this.dungDiaChiCauTruc,
        hoTenTamLinh: hoTenTamLinh ?? this.hoTenTamLinh,
        dungTenTamLinh: dungTenTamLinh ?? this.dungTenTamLinh,
        isBanKhoan: isBanKhoan ?? this.isBanKhoan,
        noiBanKhoan: noiBanKhoan ?? this.noiBanKhoan,
        phapDanhBanKhoan: phapDanhBanKhoan ?? this.phapDanhBanKhoan,
        loaiBanKhoan: loaiBanKhoan ?? this.loaiBanKhoan,
        quanHeBanKhoan: quanHeBanKhoan ?? this.quanHeBanKhoan,
        ghiChuBanKhoan: ghiChuBanKhoan ?? this.ghiChuBanKhoan,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is KhachHang &&
          runtimeType == other.runtimeType &&
          id != null &&
          other.id != null &&
          id == other.id;

  @override
  int get hashCode => id != null ? id.hashCode : identityHashCode(this);
}

/// Thành viên trong gia đình của khách hàng
class ThanhVienGiaDinh {
  final int? id;
  final int khachHangId;
  final String hoTen;
  final String quanHe;
  final String? namSinh;
  final String? tuoi;
  final bool conSong;
  final int? ngayGioAm;
  final int? thangGioAm;
  final String? ghiChu;
  final String? ngaySinhDuong; // YYYY-MM-DD
  final String? ngaySinhAm;   // YYYY-MM-DD (lunar)
  final String? gioSinhAm;    // e.g. "Tý (23h-1h)"

  // Thông tin tâm linh thành viên
  final String? hoTenTamLinh;
  final bool dungTenTamLinh;
  final bool isBanKhoan;
  final String? noiBanKhoan;
  final String? phapDanhBanKhoan;
  final String? loaiBanKhoan;
  final String? quanHeBanKhoan;
  final String? ghiChuBanKhoan;

  ThanhVienGiaDinh({
    this.id,
    required this.khachHangId,
    required this.hoTen,
    required this.quanHe,
    this.namSinh,
    this.tuoi,
    this.conSong = true,
    this.ngayGioAm,
    this.thangGioAm,
    this.ghiChu,
    this.ngaySinhDuong,
    this.ngaySinhAm,
    this.gioSinhAm,
    this.hoTenTamLinh,
    this.dungTenTamLinh = false,
    this.isBanKhoan = false,
    this.noiBanKhoan,
    this.phapDanhBanKhoan,
    this.loaiBanKhoan,
    this.quanHeBanKhoan,
    this.ghiChuBanKhoan,
  });

  /// Lấy họ tên hiển thị trong sớ (ưu tiên tên tâm linh)
  String getHoTenTrongSo({bool isHanTu = false}) {
    final name = (dungTenTamLinh && hoTenTamLinh != null && hoTenTamLinh!.isNotEmpty)
        ? hoTenTamLinh!
        : hoTen;

    // Nếu bán khoán Đức Ông, tùy biến thêm danh xưng
    if (isBanKhoan && quanHeBanKhoan != null && quanHeBanKhoan!.isNotEmpty) {
      final prefix = quanHeBanKhoan!;
      if (isHanTu) {
        final prefixHan = SinoVietnameseConverter.translate(prefix);
        final nameHan = SinoVietnameseConverter.translateName(name);
        return '$prefixHan$nameHan';
      }
      return '$prefix $name';
    }

    return isHanTu ? SinoVietnameseConverter.translateName(name) : name;
  }

  Map<String, dynamic> toMap() => {
        if (id != null) 'id': id,
        'khach_hang_id': khachHangId,
        'ho_ten': hoTen,
        'quan_he': quanHe,
        'nam_sinh': namSinh,
        'tuoi': tuoi,
        'con_song': conSong ? 1 : 0,
        'ngay_gio_am': ngayGioAm,
        'thang_gio_am': thangGioAm,
        'ghi_chu': ghiChu,
        'ngay_sinh_duong': ngaySinhDuong,
        'ngay_sinh_am': ngaySinhAm,
        'gio_sinh_am': gioSinhAm,
        'ho_ten_tam_linh': hoTenTamLinh,
        'dung_ten_tam_linh': dungTenTamLinh ? 1 : 0,
        'is_ban_khoan': isBanKhoan ? 1 : 0,
        'noi_ban_khoan': noiBanKhoan,
        'phap_danh_ban_khoan': phapDanhBanKhoan,
        'loai_ban_khoan': loaiBanKhoan,
        'quan_he_ban_khoan': quanHeBanKhoan,
        'ghi_chu_ban_khoan': ghiChuBanKhoan,
      };

  factory ThanhVienGiaDinh.fromMap(Map<String, dynamic> m) => ThanhVienGiaDinh(
        id: m['id'] as int?,
        khachHangId: m['khach_hang_id'] as int,
        hoTen: m['ho_ten'] as String,
        quanHe: m['quan_he'] as String,
        namSinh: m['nam_sinh'] as String?,
        tuoi: m['tuoi'] as String?,
        conSong: (m['con_song'] as int? ?? 1) == 1,
        ngayGioAm: m['ngay_gio_am'] as int?,
        thangGioAm: m['thang_gio_am'] as int?,
        ghiChu: m['ghi_chu'] as String?,
        ngaySinhDuong: m['ngay_sinh_duong'] as String?,
        ngaySinhAm: m['ngay_sinh_am'] as String?,
        gioSinhAm: m['gio_sinh_am'] as String?,
        hoTenTamLinh: m['ho_ten_tam_linh'] as String?,
        dungTenTamLinh: (m['dung_ten_tam_linh'] as int? ?? 0) == 1,
        isBanKhoan: (m['is_ban_khoan'] as int? ?? 0) == 1,
        noiBanKhoan: m['noi_ban_khoan'] as String?,
        phapDanhBanKhoan: m['phap_danh_ban_khoan'] as String?,
        loaiBanKhoan: m['loai_ban_khoan'] as String?,
        quanHeBanKhoan: m['quan_he_ban_khoan'] as String?,
        ghiChuBanKhoan: m['ghi_chu_ban_khoan'] as String?,
      );

  ThanhVienGiaDinh copyWith({
    int? id,
    int? khachHangId,
    String? hoTen,
    String? quanHe,
    String? namSinh,
    String? tuoi,
    bool? conSong,
    int? ngayGioAm,
    int? thangGioAm,
    String? ghiChu,
    String? ngaySinhDuong,
    String? ngaySinhAm,
    String? gioSinhAm,
    String? hoTenTamLinh,
    bool? dungTenTamLinh,
    bool? isBanKhoan,
    String? noiBanKhoan,
    String? phapDanhBanKhoan,
    String? loaiBanKhoan,
    String? quanHeBanKhoan,
    String? ghiChuBanKhoan,
  }) =>
      ThanhVienGiaDinh(
        id: id ?? this.id,
        khachHangId: khachHangId ?? this.khachHangId,
        hoTen: hoTen ?? this.hoTen,
        quanHe: quanHe ?? this.quanHe,
        namSinh: namSinh ?? this.namSinh,
        tuoi: tuoi ?? this.tuoi,
        conSong: conSong ?? this.conSong,
        ngayGioAm: ngayGioAm ?? this.ngayGioAm,
        thangGioAm: thangGioAm ?? this.thangGioAm,
        ghiChu: ghiChu ?? this.ghiChu,
        ngaySinhDuong: ngaySinhDuong ?? this.ngaySinhDuong,
        ngaySinhAm: ngaySinhAm ?? this.ngaySinhAm,
        gioSinhAm: gioSinhAm ?? this.gioSinhAm,
        hoTenTamLinh: hoTenTamLinh ?? this.hoTenTamLinh,
        dungTenTamLinh: dungTenTamLinh ?? this.dungTenTamLinh,
        isBanKhoan: isBanKhoan ?? this.isBanKhoan,
        noiBanKhoan: noiBanKhoan ?? this.noiBanKhoan,
        phapDanhBanKhoan: phapDanhBanKhoan ?? this.phapDanhBanKhoan,
        loaiBanKhoan: loaiBanKhoan ?? this.loaiBanKhoan,
        quanHeBanKhoan: quanHeBanKhoan ?? this.quanHeBanKhoan,
        ghiChuBanKhoan: ghiChuBanKhoan ?? this.ghiChuBanKhoan,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ThanhVienGiaDinh &&
          runtimeType == other.runtimeType &&
          id != null &&
          other.id != null &&
          id == other.id;

  @override
  int get hashCode => id != null ? id.hashCode : identityHashCode(this);
}

class QuanHeGiaDinh {
  static const List<String> conSong = [
    'Chủ hộ', 'Chồng', 'Vợ', 'Con trai', 'Con gái',
    'Cha', 'Mẹ', 'Cha vợ / Cha chồng', 'Mẹ vợ / Mẹ chồng',
    'Anh trai', 'Chị gái', 'Em trai', 'Em gái',
    'Cháu nội', 'Cháu ngoại', 'Khác',
  ];

  static const List<String> daKhuat = [
    'Ông nội', 'Bà nội', 'Ông ngoại', 'Bà ngoại',
    'Cụ ông', 'Cụ bà', 'Cha (đã mất)', 'Mẹ (đã mất)',
    'Anh chị (đã mất)', 'Tổ tiên', 'Khác',
  ];
}

/// 12 giờ Can Chi (giờ sinh âm lịch)
class GioSinhAm {
  static const List<String> danhSach = [
    'Tý (23h-1h)',
    'Sửu (1h-3h)',
    'Dần (3h-5h)',
    'Mão (5h-7h)',
    'Thìn (7h-9h)',
    'Tỵ (9h-11h)',
    'Ngọ (11h-13h)',
    'Mùi (13h-15h)',
    'Thân (15h-17h)',
    'Dậu (17h-19h)',
    'Tuất (19h-21h)',
    'Hợi (21h-23h)',
  ];
}
