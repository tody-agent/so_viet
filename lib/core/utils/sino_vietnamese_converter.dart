/// Tiện ích biên dịch âm tiết Hán-Việt sang Hán tự phồn thể (繁體字)
/// Hỗ trợ đắc lực dịch tên riêng, địa danh và danh xưng sớ điệp.
class SinoVietnameseConverter {
  SinoVietnameseConverter._();

  /// Bản đồ từ điển âm tiết Hán-Việt phổ thông (tên, địa danh, danh xưng)
  static const Map<String, String> _dictionary = {
    // Họ (Surnames)
    'nguyễn': '阮',
    'trần': '陳',
    'lê': '黎',
    'phạm': '范',
    'hoàng': '黃',
    'huỳnh': '黃',
    'phan': '潘',
    'vũ': '武',
    'võ': '武',
    'đặng': '鄧',
    'bùi': '裴',
    'đỗ': '杜',
    'hồ': '胡',
    'ngô': '吳',
    'dương': '楊',
    'lý': '李',
    'vương': '王',
    'phùng': '馮',
    'trương': '張',
    'mai': '梅',
    'đinh': '丁',
    'tiêu': '蕭',
    'quách': '郭',
    'lương': '梁',
    'tống': '宋',
    'đoàn': '段',
    'tạ': '謝',
    'mạc': '莫',
    'tô': '蘇',
    'nghiêm': '嚴',
    'la': '羅',
    'cao': '高',
    'đường': '唐',
    'trịnh': '鄭',
    'đào': '陶',
    'lâm': '林',

    // Tên & Lót phổ biến (Common Names & Middle Names)
    'văn': '文',
    'thị': '氏',
    'minh': '明',
    'đức': '德',
    'anh': '英',
    'quốc': '國',
    'hùng': '雄',
    'dũng': '勇',
    'ngọc': '玉',
    'kim': '金',
    'bảo': '寶',
    'gia': '嘉',
    'hữu': '有',
    'tiến': '進',
    'lực': '力',
    'thế': '世',
    'xuân': '春',
    'thu': '秋',
    'đông': '冬',
    'hạ': '夏',
    'khánh': '慶',
    'thành': '成',
    'thanh': '清',
    'sơn': '山',
    'hải': '海',
    'giang': '江',
    'hà': '河',
    'phong': '風',
    'vân': '雲',
    'vy': '薇',
    'yến': '燕',
    'oanh': '鶯',
    'diệp': '葉',
    'quỳnh': '瓊',
    'lan': '蘭',
    'cúc': '菊',
    'trúc': '竹',
    'tùng': '松',
    'sen': '蓮',
    'hồng': '紅',
    'huệ': '慧',
    'trí': '智',
    'đạo': '道',
    'nghĩa': '義',
    'nhân': '仁',
    'lễ': '禮',
    'trung': '忠',
    'tín': '信',
    'hiếu': '孝',
    'phúc': '福',
    'lộc': '祿',
    'thọ': '壽',
    'khang': '康',
    'ninh': '寧',
    'an': '安',
    'binh': '平',
    'phát': '發',
    'tài': '財',
    'thao': '操',
    'tuấn': '俊',
    'tú': '秀',
    'đạt': '達',
    'thắng': '勝',
    'lợi': '利',
    'hòa': '和',
    'hoa': '花',
    'dung': '容',
    'phương': '芳',
    'hương': '香',
    'quý': '貴',
    'long': '龍',
    'phượng': '鳳',
    'lân': '麟',
    'nguyên': '元',
    'nhật': '日',
    'nguyệt': '月',
    'tinh': '星',
    'tâm': '心',
    'kiên': '堅',
    'chính': '正',
    'quang': '光',
    'vinh': '榮',
    'hưng': '興',
    'khải': '啟',
    'tuyên': '宣',
    'chi': '芝',
    'công': '功',
    'thái': '太',
    'trực': '直',
    'mỹ': '美',
    'linh': '靈',
    'uyển': '婉',
    'thuần': '純',
    'bích': '碧',
    'liêm': '廉',
    'kiệt': '傑',
    'huy': '輝',
    'phố': '街',

    // Từ hành chính & Địa danh (Administrative & Geographical terms)
    'việt': '越',
    'nam': '南',
    'bắc': '北',
    'tây': '西',
    'tỉnh': '省',
    'quận': '郡',
    'huyện': '縣',
    'xã': '社',
    'phường': '坊',
    'trấn': '鎮',
    'thôn': '村',
    'xóm': '峝',
    'tổ': '組',
    'dân': '民',
    'làng': '廊',
    'ấp': '邑',
    'bản': '本',
    'ngõ': '巷',
    'ngách': '𡓏',
    'số': '號',
    'nhà': '家',
    'cư': '居',
    'ngụ': '寓',
    'cảnh': '景',
    'đầu': '頭',
    'vu': '于',
    'nghệ': '詣',
    'y': '依',
    'hướng': '向',

    // Phân loại Sao - Hạn (Stars & Limits)
    'sao': '星',
    'hạn': '限',
    'hầu': '睺',
    'thổ': '土',
    'thủy': '水',
    'diệu': '曜',
    'bạch': '白',
    'âm': '陰',
    'hớn': '漢',
    'hán': '漢',
    'kế': '計',
    'đô': '都',
    'mộc': '木',
    
    'tuyền': '泉',
    'tam': '三',
    'kheo': '股',
    'ngũ': '五',
    'mộ': '墓',
    'toán': '算',
    'tận': '盡',
    'địa': '地',
    'võng': '網',
    'diêm': '閻',

    // Danh xưng tâm linh & Bán khoán (Spiritual & Ban khoan titles)
    'đệ': '弟',
    'phật': '佛',
    'thánh': '聖',
    'chùa': '寺',
    'đền': '祠',
    'ông': '翁',
    'mại': '賣',
    'kí': '寄',
    'đồng': '童',
    'nhi': '兒',
    'pháp': '法',
    'danh': '名',
    'hiến': '獻',
    'chủ': '主',
    'đế': '帝',
    'mẫu': '母',
    'tướng': '將',
    'thần': '神',
    'mạch': '脈',
    'quyến': '眷',
    'phu': '夫',
    'thê': '妻',
    'tử': '子',
    'nữ': '女',
    'túc': '息',
    'phụ': '婦',
    'tế': '婿',
    'tôn': '孫',
    'ngoại': '外',
    'nội': '內',
    'con': '子',
    'nuôi': '養',
    
    // Khác
    'cúng': '供',
    'đăng': '燈',
    'quả': '果',
    'ngân': '銀',
  };

  /// Biên dịch một từ hoặc câu chữ Quốc ngữ sang Hán tự phồn thể.
  /// Bỏ qua các dấu câu đặc biệt, giữ nguyên chữ Latin nếu không tìm thấy trong từ điển.
  static String translate(String text) {
    if (text.trim().isEmpty) return '';

    // Match sequences of Unicode letters, or any sequences of non-letters
    final RegExp regex = RegExp(r'(\p{L}+|[^\p{L}]+)', unicode: true);
    final matches = regex.allMatches(text);

    final sb = StringBuffer();
    for (final match in matches) {
      final token = match.group(0)!;
      final lowerToken = token.toLowerCase();

      if (_dictionary.containsKey(lowerToken)) {
        sb.write(_dictionary[lowerToken]);
      } else {
        // Nếu là dấu câu hoặc ký tự không có trong từ điển thì giữ nguyên
        sb.write(token);
      }
    }

    return sb.toString();
  }

  /// Dịch cụ thể họ tên người sang Hán tự
  static String translateName(String fullName) {
    if (fullName.isEmpty) return '';
    final words = fullName.trim().split(RegExp(r'\s+'));
    final translatedWords = words.map((w) {
      final lower = w.toLowerCase();
      return _dictionary[lower] ?? w;
    }).toList();
    return translatedWords.join('');
  }
}