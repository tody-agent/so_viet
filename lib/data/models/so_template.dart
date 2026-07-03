import '../../core/utils/sino_vietnamese_converter.dart';
import 'khach_hang.dart';

/// Chế độ hiển thị sớ
enum SoDisplayMode {
  /// Hán tự (漢字) + phiên âm Quốc ngữ bên dưới
  hanTuVaPhienAm,

  /// Chỉ phiên âm Hán-Việt (noiDungHanViet)
  phienAmOnly,

  /// Nghĩa Việt thuần (noiDungNghiaViet)
  nghiaViet,
}

/// Mẫu sớ - có placeholder để điền thông tin gia chủ
class SoTemplate {
  final String id;
  final String tenSo;
  final String loaiSo;
  final String moTa;

  /// Nội dung sớ với placeholder dạng {ho_ten}, {nam_sinh}, {dia_chi}...
  final String noiDungHanViet;
  final String noiDungNghiaViet;

  /// Nội dung Hán tự (漢字) thuần — nullable cho backward compatibility.
  /// Mỗi dòng tương ứng 1:1 với dòng trong noiDungHanViet.
  final String? noiDungHanTu;

  /// Các placeholder cần điền
  final List<String> placeholders;

  /// Cách dùng sớ
  final String huongDanSuDung;

  const SoTemplate({
    required this.id,
    required this.tenSo,
    required this.loaiSo,
    required this.moTa,
    required this.noiDungHanViet,
    required this.noiDungNghiaViet,
    this.noiDungHanTu,
    required this.placeholders,
    required this.huongDanSuDung,
  });

  /// Template có nội dung Hán tự hay không
  bool get hasHanTu => noiDungHanTu != null && noiDungHanTu!.isNotEmpty;

  /// Điền thông tin vào sớ
  String render(Map<String, String> data, {bool useHanViet = true}) {
    String content = useHanViet ? noiDungHanViet : noiDungNghiaViet;
    data.forEach((key, value) {
      content = content.replaceAll('{$key}', value);
    });
    return content;
  }

  /// Điền thông tin vào sớ theo chế độ hiển thị
  String renderByMode(Map<String, String> data, SoDisplayMode mode) {
    switch (mode) {
      case SoDisplayMode.hanTuVaPhienAm:
      case SoDisplayMode.phienAmOnly:
        return render(data, useHanViet: true);
      case SoDisplayMode.nghiaViet:
        return render(data, useHanViet: false);
    }
  }

  /// Render nội dung Hán tự với placeholder
  String? renderHanTu(Map<String, String> data) {
    if (!hasHanTu) return null;
    String content = noiDungHanTu!;
    data.forEach((key, value) {
      content = content.replaceAll('{$key}', value);
    });
    return content;
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SoTemplate &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}

/// Dữ liệu gia chủ để điền sớ
class ThongTinGiaChu {
  final String hoTen;
  final String namSinh; // năm sinh âm lịch hoặc tuổi (ví dụ: "Quý Hợi (1983)")
  final String diaChi; // thôn xã huyện tỉnh
  final String mucDich;
  final DateTime ngayLamLe;
  final String? tenNguoiDuocCung; // cho sớ giỗ, cầu siêu
  final String? leVat;
  final List<ThanhVienGiaDinh>? thanhViens;

  // Đối tượng KhachHang và danh sách chọn tay của người dùng để tùy biến sớ chính xác
  final KhachHang? khachHang;

  final String? hoTenHanTuOverride;
  final String? diaChiHanTuOverride;
  final String? mucDichHanTuOverride;

  ThongTinGiaChu({
    required this.hoTen,
    required this.namSinh,
    required this.diaChi,
    required this.mucDich,
    required this.ngayLamLe,
    this.tenNguoiDuocCung,
    this.leVat,
    this.thanhViens,
    this.khachHang,
    this.hoTenHanTuOverride,
    this.diaChiHanTuOverride,
    this.mucDichHanTuOverride,
  });

  Map<String, String> toMap({bool isHanTu = false}) {
    String formattedNamSinh = namSinh;
    String formattedHoTen = hoTen;
    String formattedDiaChi = diaChi;
    String formattedMucDich = mucDich;

    // 1. Định dạng Địa chỉ tự động nếu có KhachHang và dungDiaChiCauTruc là true
    if (khachHang != null) {
      formattedDiaChi = khachHang!.getFormattedAddress(isHanTu: isHanTu);
    } else if (isHanTu) {
      formattedDiaChi = SinoVietnameseConverter.translate(diaChi);
    }

    // 2. Dịch các trường văn bản tự do sang Hán tự nếu chế độ Hán tự được chọn
    if (isHanTu) {
      formattedHoTen = hoTenHanTuOverride != null && hoTenHanTuOverride!.isNotEmpty
          ? hoTenHanTuOverride!
          : SinoVietnameseConverter.translateName(hoTen);
      formattedMucDich = mucDichHanTuOverride != null && mucDichHanTuOverride!.isNotEmpty
          ? mucDichHanTuOverride!
          : SinoVietnameseConverter.translate(mucDich);
      if (diaChiHanTuOverride != null && diaChiHanTuOverride!.isNotEmpty) {
        formattedDiaChi = diaChiHanTuOverride!;
      }
    }

    // 3. Xử lý các thành viên gia đình (Gia quyến còn sống & Hương linh đã khuất)
    if (thanhViens != null && thanhViens!.isNotEmpty) {
      // Phân tách thành viên sống / chết
      final livingMembers = thanhViens!.where((tv) => tv.conSong).toList();
      final deceasedMembers = thanhViens!.where((tv) => !tv.conSong).toList();

      // RENDER GIA QUYẾN CÒN SỐNG (Hiệp đồng bản gia quyến) vào phần {nam_sinh}
      final livingList = <String>[];
      for (final tv in livingMembers) {
        final rel = tv.quanHe;
        final name = tv.getHoTenTrongSo(isHanTu: isHanTu);
        
        // Tính tuổi và Sao-Hạn chiếu mệnh cho sớ giải hạn
        int? ageInt;
        String star = '';
        String limit = '';
        if (tv.namSinh != null && tv.namSinh!.isNotEmpty) {
          final birthYear = int.tryParse(tv.namSinh!.replaceAll(RegExp(r'\D'), ''));
          if (birthYear != null) {
            final calculatedAge = ngayLamLe.year - birthYear + 1;
            ageInt = calculatedAge;
            final isMale = _isRelationMale(rel);
            star = _getStar(calculatedAge, isMale);
            limit = _getLimit(calculatedAge, isMale);
          }
        }

        if (isHanTu) {
          final relHan = _mapRelationToHan(rel);
          String infoHan = '';
          if (ageInt != null) {
            infoHan += '生時${tv.namSinh}行年$ageInt歲';
            if (star.isNotEmpty) infoHan += '本年限${SinoVietnameseConverter.translate(star).replaceAll(' ', '')}星君照臨';
            if (limit.isNotEmpty) infoHan += '限遇${SinoVietnameseConverter.translate(limit).replaceAll(' ', '')}';
          }
          livingList.add('$relHan$name $infoHan');
        } else {
          final relViet = _mapRelationToViet(rel);
          String infoViet = '';
          if (ageInt != null) {
            infoViet += 'sinh thời ${tv.namSinh} hành canh $ageInt tuổi';
            if (star.isNotEmpty) infoViet += ' bản niên hạn $star tinh quân';
            if (limit.isNotEmpty) infoViet += ' hạn ngộ $limit';
          }
          livingList.add('$relViet $name $infoViet');
        }
      }

      if (livingList.isNotEmpty) {
        if (isHanTu) {
          formattedNamSinh = '$namSinh、協同本家眷${livingList.join('、')}';
        } else {
          formattedNamSinh = '$namSinh, hiệp đồng bản gia quyến ${livingList.join(', ')}';
        }
      } else {
        formattedNamSinh = namSinh;
      }

      // RENDER HƯƠNG LINH ĐÃ KHUẤT vào phần {ten_nguoi} (cho sớ cầu siêu / cúng giỗ)
      if (deceasedMembers.isNotEmpty) {
        final deceasedList = <String>[];
        for (final tv in deceasedMembers) {
          final rel = tv.quanHe;
          final name = tv.getHoTenTrongSo(isHanTu: isHanTu);
          final birthYear = tv.namSinh ?? '';
          final ngayGio = tv.ngayGioAm;
          final thangGio = tv.thangGioAm;

          if (isHanTu) {
            final relHan = _mapDeceasedRelationToHan(rel);
            final birthHan = birthYear.isNotEmpty ? '原生$birthYear' : '';
            final giothat = (ngayGio != null && thangGio != null) ? '逝於$thangGio月$ngayGio日' : '';
            deceasedList.add('亡靈$relHan$name $birthHan $giothat 正魂');
          } else {
            final relViet = _mapDeceasedRelationToViet(rel);
            final birthViet = birthYear.isNotEmpty ? 'nguyên sinh $birthYear' : '';
            final giothat = (ngayGio != null && thangGio != null) ? 'tạ thế ngày $ngayGio tháng $thangGio âm lịch' : '';
            deceasedList.add('Vong linh $relViet $name $birthViet $giothat chính hồn');
          }
        }
        
        // Cập nhật trường tenNguoiDuocCung tự động
        // (Nếu ngoài giao diện không gõ gì thì sẽ lấy danh sách hương linh đã khuất này làm nội dung chính)
        if (tenNguoiDuocCung == null || tenNguoiDuocCung!.isEmpty) {
          return {
            'ho_ten': formattedHoTen,
            'nam_sinh': formattedNamSinh,
            'dia_chi': formattedDiaChi,
            'muc_dich': formattedMucDich,
            'ngay_lam_le': '${ngayLamLe.day}/${ngayLamLe.month}/${ngayLamLe.year}',
            'ten_nguoi': deceasedList.join(isHanTu ? '、' : ', '),
            'le_vat': leVat ?? (isHanTu ? '香燈花果' : 'hương đăng hoa quả'),
          };
        }
      }
    }

    return {
      'ho_ten': formattedHoTen,
      'nam_sinh': formattedNamSinh,
      'dia_chi': formattedDiaChi,
      'muc_dich': formattedMucDich,
      'ngay_lam_le': '${ngayLamLe.day}/${ngayLamLe.month}/${ngayLamLe.year}',
      'ten_nguoi': tenNguoiDuocCung ?? '',
      'le_vat': leVat ?? (isHanTu ? '香燈花果' : 'hương đăng hoa quả'),
    };
  }

  // Tiện ích phụ kiểm tra giới tính theo mối quan hệ để tính sao hạn
  bool _isRelationMale(String rel) {
    const maleRelations = [
      'Chủ hộ', 'Chồng', 'Con trai', 'Cha', 'Cha vợ / Cha chồng',
      'Anh trai', 'Em trai', 'Cháu nội', 'Ông nội', 'Ông ngoại', 'Cụ ông', 'Cha (đã mất)'
    ];
    return maleRelations.contains(rel);
  }

  // Tính Sao chiếu mệnh
  String _getStar(int age, bool isMale) {
    const starsMale = ['La Hầu', 'Thổ Tú', 'Thủy Diệu', 'Thái Bạch', 'Thái Dương', 'Vân Hớn', 'Kế Đô', 'Thái Âm', 'Mộc Đức'];
    const starsFemale = ['Kế Đô', 'Vân Hớn', 'Mộc Đức', 'Thái Âm', 'Thổ Tú', 'La Hầu', 'Thái Dương', 'Thái Bạch', 'Thủy Diệu'];
    if (age < 10) return '';
    final index = (age - 10) % 9;
    return isMale ? starsMale[index] : starsFemale[index];
  }

  // Tính Hạn tuổi
  String _getLimit(int age, bool isMale) {
    const limitsMale = ['Huỳnh Tuyền', 'Tam Kheo', 'Ngũ Mộ', 'Thiên La', 'Toán Tận', 'Thiên Tinh', 'Địa Võng', 'Diêm Vương'];
    const limitsFemale = ['Toán Tận', 'Thiên Tinh', 'Địa Võng', 'Diêm Vương', 'Huỳnh Tuyền', 'Tam Kheo', 'Ngũ Mộ', 'Thiên La'];
    if (age < 10) return '';
    final index = (age - 10) % 8;
    return isMale ? limitsMale[index] : limitsFemale[index];
  }

  static String _mapRelationToHan(String rel) {
    return switch (rel) {
      'Chồng' => '夫：',
      'Vợ' => '妻：',
      'Con trai' => '男子：',
      'Con gái' => '女子：',
      'Cha' => '父：',
      'Mẹ' => '母：',
      'Cha vợ / Cha chồng' => '翁：',
      'Mẹ vợ / Mẹ chồng' => '姑：',
      'Anh trai' => '兄：',
      'Chị gái' => '姊：',
      'Em trai' => 'đệ：', // 弟
      'Em gái' => '妹：',
      'Cháu nội' => '孫：',
      'Cháu ngoại' => '外孫：',
      _ => '眷：',
    };
  }

  static String _mapRelationToViet(String rel) {
    return switch (rel) {
      'Chồng' => 'phu',
      'Vợ' => 'thê',
      'Con trai' => 'nam tử',
      'Con gái' => 'nữ tử',
      'Cha' => 'phụ',
      'Mẹ' => 'mẫu',
      'Cha vợ / Cha chồng' => 'nhạc phụ',
      'Mẹ vợ / Mẹ chồng' => 'nhạc mẫu',
      'Anh trai' => 'huynh',
      'Chị gái' => 'tỷ',
      'Em trai' => 'đệ',
      'Em gái' => 'muội',
      'Cháu nội' => 'tôn tử',
      'Cháu ngoại' => 'ngoại tôn',
      _ => 'quyến',
    };
  }

  static String _mapDeceasedRelationToHan(String rel) {
    return switch (rel) {
      'Ông nội' => '祖考',
      'Bà nội' => '祖妣',
      'Ông ngoại' => '外祖考',
      'Bà ngoại' => '外祖妣',
      'Cụ ông' => '曾祖考',
      'Cụ bà' => '曾祖妣',
      'Cha (đã mất)' => '顯考',
      'Mẹ (đã mất)' => '顯妣',
      'Anh chị (đã mất)' => '亡兄/亡姊',
      _ => '亡靈',
    };
  }

  static String _mapDeceasedRelationToViet(String rel) {
    return switch (rel) {
      'Ông nội' => 'tổ khảo',
      'Bà nội' => 'tổ tỷ',
      'Ông ngoại' => 'ngoại tổ khảo',
      'Bà ngoại' => 'ngoại tổ tỷ',
      'Cụ ông' => 'tằng tổ khảo',
      'Cụ bà' => 'tằng tổ tỷ',
      'Cha (đã mất)' => 'hiển khảo',
      'Mẹ (đã mất)' => 'hiển tỷ',
      'Anh chị (đã mất)' => 'vong huynh/vong tỷ',
      _ => 'vong linh',
    };
  }
}
