/// Mô hình một nghi lễ (cách cúng)
class NghiLe {
  final String id;
  final String tenNghiLe;
  final String dipCung;
  final String thoiGian; // giờ hoàng đạo
  final String huongDat; // hướng đặt bàn thờ
  final List<String> leVatChay;
  final List<String> leVatMan;
  final List<String> doMa;
  final List<String> trinhTuCung; // các bước
  final int soLay;
  final List<String> kiengKy;
  final String ghiChu;
  final String? soTemplateId;

  const NghiLe({
    required this.id,
    required this.tenNghiLe,
    required this.dipCung,
    required this.thoiGian,
    required this.huongDat,
    required this.leVatChay,
    required this.leVatMan,
    this.doMa = const [],
    required this.trinhTuCung,
    this.soLay = 3,
    required this.kiengKy,
    this.ghiChu = '',
    this.soTemplateId,
  });
}
