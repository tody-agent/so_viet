import 'khach_hang.dart';

/// Lịch cúng (Khóa lễ được lên lịch hẹn trước)
class LichCung {
  final int? id;
  final int khachHangId;
  final DateTime ngayCung;
  final String? soTemplateId;
  final String? vanKhanId;
  final String? ghiChu;

  // Trường bổ sung từ kết quả JOIN với bảng khach_hang
  final String? hoTenChu;
  final String? diaChi;

  LichCung({
    this.id,
    required this.khachHangId,
    required this.ngayCung,
    this.soTemplateId,
    this.vanKhanId,
    this.ghiChu,
    this.hoTenChu,
    this.diaChi,
  });

  Map<String, dynamic> toMap() => {
        if (id != null) 'id': id,
        'khach_hang_id': khachHangId,
        'ngay_cung': ngayCung.toIso8601String(),
        'so_template_id': soTemplateId,
        'van_khan_id': vanKhanId,
        'ghi_chu': ghiChu,
      };

  factory LichCung.fromMap(Map<String, dynamic> m) => LichCung(
        id: m['id'] as int?,
        khachHangId: m['khach_hang_id'] as int,
        ngayCung: DateTime.parse(m['ngay_cung'] as String),
        soTemplateId: m['so_template_id'] as String?,
        vanKhanId: m['van_khan_id'] as String?,
        ghiChu: m['ghi_chu'] as String?,
        hoTenChu: m['ho_ten_chu'] as String?,
        diaChi: m['dia_chi'] as String?,
      );

  LichCung copyWith({
    int? id,
    int? khachHangId,
    DateTime? ngayCung,
    String? soTemplateId,
    String? vanKhanId,
    String? ghiChu,
    String? hoTenChu,
    String? diaChi,
  }) =>
      LichCung(
        id: id ?? this.id,
        khachHangId: khachHangId ?? this.khachHangId,
        ngayCung: ngayCung ?? this.ngayCung,
        soTemplateId: soTemplateId ?? this.soTemplateId,
        vanKhanId: vanKhanId ?? this.vanKhanId,
        ghiChu: ghiChu ?? this.ghiChu,
        hoTenChu: hoTenChu ?? this.hoTenChu,
        diaChi: diaChi ?? this.diaChi,
      );
}
