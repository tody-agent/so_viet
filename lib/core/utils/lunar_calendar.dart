import 'package:lunar/lunar.dart';

/// Tiện ích chuyển đổi và truy vấn lịch âm Việt Nam
class LunarCalendarUtil {
  LunarCalendarUtil._();

  /// Dịch Can Chi và Tiết khí từ chữ Hán sang tiếng Việt
  static String translateText(String text) {
    if (text.isEmpty) return text;
    
    // Bản dịch cho Tiết khí
    final jieQiMap = {
      '立春': 'Lập Xuân', '雨水': 'Vũ Thủy', '惊蛰': 'Kinh Trập', '春分': 'Xuân Phân',
      '清明': 'Thanh Minh', '谷雨': 'Cốc Vũ', '立夏': 'Lập Hạ', '小满': 'Tiểu Mãn',
      '芒种': 'Mang Chủng', '夏至': 'Hạ Chí', '小暑': 'Tiểu Thử', '大暑': 'Đại Thử',
      '立秋': 'Lập Thu', '处暑': 'Xử Thử', '白露': 'Bạch Lộ', '秋分': 'Thu Phân',
      '寒露': 'Hàn Lộ', '霜降': 'Sương Giáng', '立冬': 'Lập Đông', '小雪': 'Tiểu Tuyết',
      '大雪': 'Đại Tuyết', '冬至': 'Đông Chí', '小寒': 'Tiểu Hàn', '大寒': 'Đại Hàn'
    };
    
    if (jieQiMap.containsKey(text)) {
      return jieQiMap[text]!;
    }
    
    final map = {
      '甲': 'Giáp', '乙': 'Ất', '丙': 'Bính', '丁': 'Đinh', '戊': 'Mậu',
      '己': 'Kỷ', '庚': 'Canh', '辛': 'Tân', '壬': 'Nhâm', '癸': 'Quý',
      '子': 'Tý', '丑': 'Sửu', '寅': 'Dần', '卯': 'Mão', '辰': 'Thìn',
      '巳': 'Tỵ', '午': 'Ngọ', '未': 'Mùi', '申': 'Thân', '酉': 'Dậu',
      '戌': 'Tuất', '亥': 'Hợi'
    };
    
    final sb = StringBuffer();
    for (int i = 0; i < text.length; i++) {
      final char = text[i];
      final trans = map[char];
      if (trans != null) {
        if (sb.isNotEmpty) sb.write(' ');
        sb.write(trans);
      } else {
        sb.write(char);
      }
    }
    return sb.toString();
  }

  /// Lấy thông tin ngày âm từ ngày dương
  static LunarInfo getLunarInfo(DateTime solarDate) {
    final solar = Solar.fromYmd(solarDate.year, solarDate.month, solarDate.day);
    final lunar = solar.getLunar();

    return LunarInfo(
      solarDate: solarDate,
      lunarDay: lunar.getDay(),
      lunarMonth: lunar.getMonth(),
      lunarYear: lunar.getYear(),
      canChiNgay: translateText(lunar.getDayInGanZhi()),
      canChiThang: translateText(lunar.getMonthInGanZhi()),
      canChiNam: translateText(lunar.getYearInGanZhi()),
      tietKhi: translateText(lunar.getJieQi()),
      isLeapMonth: lunar.getMonth() < 0,
    );
  }

  /// Định dạng ngày âm dạng "Ngày DD tháng MM năm Can Chi"
  static String formatLunarDate(LunarInfo info) {
    final month = info.isLeapMonth ? '${-info.lunarMonth} (nhuận)' : '${info.lunarMonth}';
    return 'Ngày ${info.lunarDay} tháng $month năm ${info.canChiNam}';
  }

  /// Chuyển ngày dương → thông tin ngày âm (dùng cho nhập ngày sinh)
  static LunarInfo? solarToLunarDateString(int year, int month, int day) {
    try {
      final solar = Solar.fromYmd(year, month, day);
      final lunar = solar.getLunar();
      return LunarInfo(
        solarDate: DateTime(year, month, day),
        lunarDay: lunar.getDay(),
        lunarMonth: lunar.getMonth(),
        lunarYear: lunar.getYear(),
        canChiNgay: translateText(lunar.getDayInGanZhi()),
        canChiThang: translateText(lunar.getMonthInGanZhi()),
        canChiNam: translateText(lunar.getYearInGanZhi()),
        tietKhi: translateText(lunar.getJieQi()),
        isLeapMonth: lunar.getMonth() < 0,
      );
    } catch (_) {
      return null;
    }
  }

  /// Chuyển ngày âm → ngày dương (dùng cho nhập ngày sinh âm lịch)
  static DateTime? lunarToSolarDate(int lunarYear, int lunarMonth, int lunarDay, {bool isLeapMonth = false}) {
    try {
      final month = isLeapMonth ? -lunarMonth : lunarMonth;
      final lunar = Lunar.fromYmd(lunarYear, month, lunarDay);
      final solar = lunar.getSolar();
      return DateTime(solar.getYear(), solar.getMonth(), solar.getDay());
    } catch (_) {
      return null;
    }
  }

  /// Tính Can Chi năm từ năm dương lịch
  static String getCanChiYear(int year) {
    const can = ['Canh', 'Tân', 'Nhâm', 'Quý', 'Giáp', 'Ất', 'Bính', 'Đinh', 'Mậu', 'Kỷ'];
    const chi = ['Thân', 'Dậu', 'Tuất', 'Hợi', 'Tý', 'Sửu', 'Dần', 'Mão', 'Thìn', 'Tỵ', 'Ngọ', 'Mùi'];
    return '${can[year % 10]} ${chi[year % 12]}';
  }

  /// Định dạng ngày sinh âm lịch (dạng thân thiện)
  static String formatLunarBirthDate(int lunarDay, int lunarMonth, int lunarYear, {bool isLeapMonth = false}) {
    final canChi = getCanChiYear(lunarYear);
    final monthStr = isLeapMonth ? '$lunarMonth (nhuận)' : '$lunarMonth';
    return 'Ngày $lunarDay tháng $monthStr năm $canChi ($lunarYear)';
  }

  /// Kiểm tra ngày có phải ngày lễ lớn không
  static String? getLeTietName(int lunarDay, int lunarMonth) {
    final leTiet = <String, String>{
      '1-1': 'Tết Nguyên Đán',
      '15-1': 'Rằm tháng Giêng (Tết Nguyên Tiêu)',
      '3-3': 'Tết Hàn Thực',
      '10-3': 'Giỗ Tổ Hùng Vương',
      '15-4': 'Lễ Phật Đản',
      '5-5': 'Tết Đoan Ngọ',
      '15-7': 'Lễ Vu Lan - Rằm tháng 7',
      '15-8': 'Tết Trung Thu',
      '9-9': 'Tết Trùng Cửu',
      '15-10': 'Rằm tháng 10 (Hạ Nguyên)',
      '23-12': 'Cúng Ông Công Ông Táo',
      '30-12': 'Tất Niên - Giao Thừa',
    };
    return leTiet['$lunarDay-$lunarMonth'];
  }

  /// Lấy giờ hoàng đạo trong ngày
  static List<String> getHoangDaoHours(DateTime solarDate) {
    final solar = Solar.fromYmd(solarDate.year, solarDate.month, solarDate.day);
    final lunar = solar.getLunar();
    final hours = <String>[];
    for (final t in lunar.getTimes()) {
      if (t.getTianShenLuck() == '吉') {
        hours.add('${translateText(t.getZhi())} (${t.getMinHm()}-${t.getMaxHm()})');
      }
    }
    return hours;
  }

  /// Kiểm tra ngày tốt/xấu (sơ lược)
  static bool isGoodDay(DateTime solarDate) {
    final solar = Solar.fromYmd(solarDate.year, solarDate.month, solarDate.day);
    final lunar = solar.getLunar();
    // Đơn giản: dựa vào ngày sao tốt
    return lunar.getDayYi().isNotEmpty;
  }

  /// Lấy các ngày vía Phật/Thánh trong tháng âm
  static List<NgayVia> getNgayViaInMonth(int lunarMonth) {
    final viasByMonth = <int, List<NgayVia>>{
      1: [
        NgayVia(1, 'Vía Đức Di Lặc'),
        NgayVia(15, 'Vía Quan Thánh Đế Quân'),
      ],
      2: [
        NgayVia(2, 'Vía Thổ Công'),
        NgayVia(19, 'Vía Quan Thế Âm Bồ Tát (Đản Sinh)'),
      ],
      3: [
        NgayVia(3, 'Vía Mẫu Liễu Hạnh'),
        NgayVia(6, 'Vía Bà Chúa Kho'),
        NgayVia(15, 'Hội đền Hùng'),
      ],
      4: [
        NgayVia(4, 'Vía Văn Thù Bồ Tát'),
        NgayVia(15, 'Lễ Phật Đản'),
        NgayVia(28, 'Vía Dược Sư Phật'),
      ],
      6: [
        NgayVia(19, 'Vía Quan Thế Âm Bồ Tát (Thành Đạo)'),
      ],
      7: [
        NgayVia(7, 'Vía Đức Thánh Trần (giỗ)'),
        NgayVia(15, 'Lễ Vu Lan'),
      ],
      8: [
        NgayVia(20, 'Vía Đức Thánh Trần (sinh)'),
      ],
      9: [
        NgayVia(9, 'Vía Quan Hoàng Mười'),
        NgayVia(19, 'Vía Quan Thế Âm Bồ Tát (Xuất Gia)'),
      ],
      10: [
        NgayVia(10, 'Vía Quan Hoàng Bảy'),
        NgayVia(15, 'Hạ Nguyên'),
      ],
      11: [
        NgayVia(17, 'Vía A Di Đà Phật'),
      ],
      12: [
        NgayVia(8, 'Vía Phật Thích Ca Thành Đạo'),
        NgayVia(23, 'Cúng Ông Công Ông Táo'),
      ],
    };
    return viasByMonth[lunarMonth] ?? [];
  }

  /// Danh sách nhu cầu cuộc sống chính
  static const List<NhuCauViec> nhuCauViecList = [
    NhuCauViec(
      key: 'te_tu',
      ten: 'Tế tự, cúng bái',
      icon: '📿',
      vanKhanIds: ['vk_001', 'vk_002', 'vk_009'],
      soTemplateIds: ['so_001', 'so_002', 'so_009'],
    ),
    NhuCauViec(
      key: 'dong_tho',
      ten: 'Động thổ, làm nhà',
      icon: '🏗️',
      vanKhanIds: ['vk_015', 'vk_016'],
      soTemplateIds: ['so_006', 'so_021'],
    ),
    NhuCauViec(
      key: 'khai_truong',
      ten: 'Khai trương, mở tiệm',
      icon: '🏪',
      vanKhanIds: ['vk_018'],
      soTemplateIds: ['so_005'],
    ),
    NhuCauViec(
      key: 'cuoi_hoi',
      ten: 'Cưới hỏi, dạm ngõ',
      icon: '💍',
      vanKhanIds: ['vk_020'],
      soTemplateIds: ['so_012'],
    ),
    NhuCauViec(
      key: 'xuat_hanh',
      ten: 'Xuất hành, đi xa',
      icon: '🚗',
      vanKhanIds: ['vk_019'],
      soTemplateIds: ['so_001'],
    ),
    NhuCauViec(
      key: 'cat_tang',
      ten: 'Cải táng, tạ mộ',
      icon: '🏯',
      vanKhanIds: ['vk_013', 'vk_014'],
      soTemplateIds: ['so_011', 'so_022'],
    ),
  ];

  /// Dịch tên Thần Sát (Sao Hoàng Đạo / Hắc Đạo)
  static String translateTianShen(String ts) {
    final map = {
      '金匮': 'Kim Quỹ',
      '天德': 'Thiên Đức',
      '白虎': 'Bạch Hổ',
      '玉堂': 'Ngọc Đường',
      '天牢': 'Thiên Lao',
      '玄武': 'Huyền Vũ',
      '司命': 'Tư Mệnh',
      '勾陈': 'Câu Trận',
      '青龙': 'Thanh Long',
      '明堂': 'Minh Đường',
      '朱雀': 'Chu Tước',
      '天刑': 'Thiên Hình',
    };
    return map[ts] ?? ts;
  }

  /// Đánh giá ngày tốt/xấu cho nhu cầu cuộc sống cụ thể
  static bool isGoodDayFor(DateTime solarDate, String nhuCauKey) {
    if (nhuCauKey == 'all') {
      return isGoodDay(solarDate);
    }

    final solar = Solar.fromYmd(solarDate.year, solarDate.month, solarDate.day);
    final lunar = solar.getLunar();
    final day = lunar.getDay();

    // 1. Kiểm tra ngày kỵ chung lớn (Tam Nương và Nguyệt Kỵ)
    final isTamNuong = [3, 7, 13, 18, 22, 27].contains(day);
    final isNguyetKy = [5, 14, 23].contains(day);

    if (isTamNuong || isNguyetKy) {
      if (['dong_tho', 'khai_truong', 'cuoi_hoi'].contains(nhuCauKey)) {
        return false;
      }
    }

    // 2. Tra cứu danh sách Yi và Ji của ngày từ thư viện lunar
    final yi = lunar.getDayYi();
    final ji = lunar.getDayJi();

    switch (nhuCauKey) {
      case 'dong_tho':
        if (ji.contains('动土') || ji.contains('破土') || ji.contains('修造')) return false;
        if (yi.contains('动土') || yi.contains('修造')) return true;
        break;
      case 'khai_truong':
        if (ji.contains('开市') || ji.contains('开张') || ji.contains('交易')) return false;
        if (yi.contains('开市') || yi.contains('交易')) return true;
        break;
      case 'cuoi_hoi':
        if (ji.contains('嫁娶') || ji.contains('纳采') || ji.contains('订盟')) return false;
        if (yi.contains('嫁娶') || yi.contains('纳采')) return true;
        break;
      case 'te_tu':
        if (ji.contains('祭祀') || ji.contains('祈福')) return false;
        if (yi.contains('祭祀') || yi.contains('祈福')) return true;
        break;
      case 'xuat_hanh':
        if (ji.contains('出行') || ji.contains('出外')) return false;
        if (yi.contains('出行')) return true;
        break;
      case 'cat_tang':
        if (ji.contains('安葬') || ji.contains('破土')) return false;
        if (yi.contains('安葬') || yi.contains('破土')) return true;
        break;
    }

    // 3. Fallback: Nếu không rơi vào kỵ lớn và ngày là Hoàng Đạo
    return lunar.getDayTianShenType() == '黄道';
  }

  /// Trả về lý do Trạch cát chi tiết
  static String getTrachCatReason(DateTime solarDate, String nhuCauKey) {
    final solar = Solar.fromYmd(solarDate.year, solarDate.month, solarDate.day);
    final lunar = solar.getLunar();
    final day = lunar.getDay();

    final isTamNuong = [3, 7, 13, 18, 22, 27].contains(day);
    final isNguyetKy = [5, 14, 23].contains(day);

    final List<String> reasons = [];

    final tianShenViet = translateTianShen(lunar.getDayTianShen());
    final type = lunar.getDayTianShenType() == '黄道' ? 'Hoàng Đạo' : 'Hắc Đạo';
    reasons.add('Ngày $tianShenViet ($type)');

    if (isTamNuong) reasons.add('Phạm Tam Nương');
    if (isNguyetKy) reasons.add('Phạm Nguyệt Kỵ');

    if (nhuCauKey != 'all') {
      final isGood = isGoodDayFor(solarDate, nhuCauKey);
      if (isGood) {
        reasons.add('Cát lành');
      } else {
        reasons.add('Kiêng kỵ/Xấu');
      }
    } else {
      if (lunar.getDayTianShenType() == '黄道') {
        reasons.add('Cát');
      } else {
        reasons.add('Bình thường/Hắc Đạo');
      }
    }

    return reasons.join(' - ');
  }

  /// Lấy danh sách tên tất cả ngày lễ trong ngày (Lễ tiết lớn + Ngày vía)
  static List<String> getHolidaysForDate(DateTime solarDate) {
    final solar = Solar.fromYmd(solarDate.year, solarDate.month, solarDate.day);
    final lunar = solar.getLunar();
    final lunarDay = lunar.getDay();
    final lunarMonth = lunar.getMonth().abs();

    final List<String> holidays = [];

    // 1. Kiểm tra Lễ tiết lớn
    final leTiet = getLeTietName(lunarDay, lunarMonth);
    if (leTiet != null) {
      holidays.add(leTiet);
    }

    // 2. Kiểm tra Ngày vía
    final vias = getNgayViaInMonth(lunarMonth);
    for (final via in vias) {
      if (via.ngayAm == lunarDay) {
        if (!holidays.contains(via.tenLe)) {
          holidays.add(via.tenLe);
        }
      }
    }

    return holidays;
  }

  /// Lấy danh sách các ngày lễ hội sắp tới
  static List<HolidayInfo> getUpcomingHolidays(DateTime startDate, {int count = 10}) {
    final List<HolidayInfo> upcoming = [];
    DateTime currentDate = DateTime(startDate.year, startDate.month, startDate.day);
    int daysChecked = 0;

    // Quét tối đa 90 ngày để tránh vòng lặp vô hạn
    while (upcoming.length < count && daysChecked < 90) {
      final holidays = getHolidaysForDate(currentDate);
      if (holidays.isNotEmpty) {
        final solar = Solar.fromYmd(currentDate.year, currentDate.month, currentDate.day);
        final lunar = solar.getLunar();
        final isMajor = holidays.any((h) => getLeTietName(lunar.getDay(), lunar.getMonth().abs()) != null);
        
        upcoming.add(HolidayInfo(
          solarDate: currentDate,
          lunarDay: lunar.getDay(),
          lunarMonth: lunar.getMonth().abs(),
          holidayNames: holidays,
          isMajorFestival: isMajor,
        ));
      }
      currentDate = currentDate.add(const Duration(days: 1));
      daysChecked++;
    }

    return upcoming;
  }
}

class HolidayInfo {
  final DateTime solarDate;
  final int lunarDay;
  final int lunarMonth;
  final List<String> holidayNames;
  final bool isMajorFestival;

  HolidayInfo({
    required this.solarDate,
    required this.lunarDay,
    required this.lunarMonth,
    required this.holidayNames,
    required this.isMajorFestival,
  });
}


class NhuCauViec {
  final String key;
  final String ten;
  final String icon;
  final List<String> vanKhanIds;
  final List<String> soTemplateIds;

  const NhuCauViec({
    required this.key,
    required this.ten,
    required this.icon,
    required this.vanKhanIds,
    required this.soTemplateIds,
  });
}


class LunarInfo {
  final DateTime solarDate;
  final int lunarDay;
  final int lunarMonth;
  final int lunarYear;
  final String canChiNgay;
  final String canChiThang;
  final String canChiNam;
  final String tietKhi;
  final bool isLeapMonth;

  LunarInfo({
    required this.solarDate,
    required this.lunarDay,
    required this.lunarMonth,
    required this.lunarYear,
    required this.canChiNgay,
    required this.canChiThang,
    required this.canChiNam,
    required this.tietKhi,
    required this.isLeapMonth,
  });
}

class NgayVia {
  final int ngayAm;
  final String tenLe;
  NgayVia(this.ngayAm, this.tenLe);
}
