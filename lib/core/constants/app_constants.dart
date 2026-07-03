class AppConstants {
  AppConstants._();

  static const String appName = 'Văn Khấn Vũ Minh';
  static const String appTagline = 'Sớ mẫu - Văn khấn - Hỗ trợ thầy cúng & người cao tuổi';
  static const String appVersion = '3.1.0';

  static const String disclaimer =
      'Nội dung trong ứng dụng mang tính tham khảo văn hóa - tín ngưỡng dân gian Việt Nam, không cổ súy mê tín dị đoan. Người dùng nên kết hợp với sự hướng dẫn của các bậc cao niên hoặc thầy có uy tín.';

  // Phân loại văn khấn
  static const Map<String, String> phanLoaiVanKhan = {
    'gia_tien': 'Cúng Gia Tiên',
    'tho_cong': 'Thổ Công - Táo Quân',
    'than_tai': 'Thần Tài - Thổ Địa',
    'den_phu': 'Đền - Phủ - Miếu',
    'chua': 'Chùa - Tam Bảo',
    'tu_phu': 'Tứ Phủ - Đạo Mẫu',
    'nghi_le_dac_biet': 'Nghi lễ đặc biệt',
    'khoa_nghi': 'Khoa nghi - Thầy cúng',
  };

  // Loại sớ
  static const Map<String, String> loaiSo = {
    'cau_an': 'Sớ Cầu An',
    'cau_sieu': 'Sớ Cầu Siêu',
    'giai_han': 'Sớ Giải Hạn',
    'ta_mo': 'Sớ Tạ Mộ',
    'gia_tien': 'Sớ Cúng Gia Tiên',
    'cau_duyen': 'Sớ Cầu Duyên',
    'cau_tu': 'Sớ Cầu Tự',
    'khai_truong': 'Sớ Khai Trương',
    'cung_phat': 'Sớ Cúng Phật',
    'cung_mau': 'Sớ Cúng Mẫu',
    'dia_mach': 'Sớ Điền Hoàn Địa Mạch',
    'cai_tang': 'Sớ Cải Táng',
    'tran_trach': 'Sớ Trấn Trạch',
    'chung_that_bach_nhat': 'Sớ Chung Thất - Bách Nhật',
  };

  // Mục đích cúng
  static const List<String> mucDichCung = [
    'Cầu bình an gia đạo',
    'Cầu sức khỏe',
    'Cầu tài lộc - công danh',
    'Cầu duyên - tình duyên',
    'Cầu tự - xin con',
    'Giải hạn - tai qua nạn khỏi',
    'Cầu siêu cho người đã khuất',
    'Tạ ơn thần linh - tổ tiên',
    'Mua nhà - nhập trạch',
    'Khai trương kinh doanh',
  ];
}
