/// Mô hình bài văn khấn
class VanKhan {
  final String id;
  final String tenBai;
  final String phanLoai;
  final List<String> dipDung;
  final List<String> leVat;
  final String noiDung;
  final String huongDanDoc;
  final List<String> kiengKy;
  final String nguonThamKhao;
  final int doPhoBien;

  const VanKhan({
    required this.id,
    required this.tenBai,
    required this.phanLoai,
    required this.dipDung,
    required this.leVat,
    required this.noiDung,
    required this.huongDanDoc,
    required this.kiengKy,
    required this.nguonThamKhao,
    this.doPhoBien = 50,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'ten_bai': tenBai,
        'phan_loai': phanLoai,
        'dip_dung': dipDung,
        'le_vat': leVat,
        'noi_dung': noiDung,
        'huong_dan_doc': huongDanDoc,
        'kieng_ky': kiengKy,
        'nguon_tham_khao': nguonThamKhao,
        'do_pho_bien': doPhoBien,
      };
}
