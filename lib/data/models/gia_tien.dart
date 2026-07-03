/// Thông tin gia tiên / người thân đã khuất
class GiaTien {
  final int? id;
  final String hoTen;
  final String? tenHuy; // tên khi sinh
  final String quanHe; // ông nội, bà ngoại, cha, mẹ...
  final DateTime? ngaySinh;
  final DateTime? ngayMat;
  final int? ngayGioAm; // ngày âm giỗ
  final int? thangGioAm; // tháng âm giỗ
  final String? noiAnTang;
  final String? ghiChu;

  GiaTien({
    this.id,
    required this.hoTen,
    this.tenHuy,
    required this.quanHe,
    this.ngaySinh,
    this.ngayMat,
    this.ngayGioAm,
    this.thangGioAm,
    this.noiAnTang,
    this.ghiChu,
  });

  Map<String, dynamic> toMap() => {
        if (id != null) 'id': id,
        'ho_ten': hoTen,
        'ten_huy': tenHuy,
        'quan_he': quanHe,
        'ngay_sinh': ngaySinh?.toIso8601String(),
        'ngay_mat': ngayMat?.toIso8601String(),
        'ngay_gio_am': ngayGioAm,
        'thang_gio_am': thangGioAm,
        'noi_an_tang': noiAnTang,
        'ghi_chu': ghiChu,
      };

  factory GiaTien.fromMap(Map<String, dynamic> map) => GiaTien(
        id: map['id'] as int?,
        hoTen: map['ho_ten'] as String,
        tenHuy: map['ten_huy'] as String?,
        quanHe: map['quan_he'] as String,
        ngaySinh: map['ngay_sinh'] != null
            ? DateTime.parse(map['ngay_sinh'] as String)
            : null,
        ngayMat: map['ngay_mat'] != null
            ? DateTime.parse(map['ngay_mat'] as String)
            : null,
        ngayGioAm: map['ngay_gio_am'] as int?,
        thangGioAm: map['thang_gio_am'] as int?,
        noiAnTang: map['noi_an_tang'] as String?,
        ghiChu: map['ghi_chu'] as String?,
      );

  GiaTien copyWith({
    int? id,
    String? hoTen,
    String? tenHuy,
    String? quanHe,
    DateTime? ngaySinh,
    DateTime? ngayMat,
    int? ngayGioAm,
    int? thangGioAm,
    String? noiAnTang,
    String? ghiChu,
  }) =>
      GiaTien(
        id: id ?? this.id,
        hoTen: hoTen ?? this.hoTen,
        tenHuy: tenHuy ?? this.tenHuy,
        quanHe: quanHe ?? this.quanHe,
        ngaySinh: ngaySinh ?? this.ngaySinh,
        ngayMat: ngayMat ?? this.ngayMat,
        ngayGioAm: ngayGioAm ?? this.ngayGioAm,
        thangGioAm: thangGioAm ?? this.thangGioAm,
        noiAnTang: noiAnTang ?? this.noiAnTang,
        ghiChu: ghiChu ?? this.ghiChu,
      );
}
