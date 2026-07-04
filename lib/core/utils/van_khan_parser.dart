import '../../data/models/khach_hang.dart';
import '../utils/lunar_calendar.dart';

class VanKhanParser {
  VanKhanParser._();

  static String parse({
    required String rawContent,
    KhachHang? khachHang,
    List<ThanhVienGiaDinh> selectedMembers = const [],
    LunarInfo? lunarInfo,
  }) {
    String result = rawContent;

    // 1. Replace date if lunarInfo is provided
    if (lunarInfo != null) {
      final monthStr = lunarInfo.isLeapMonth ? '${-lunarInfo.lunarMonth} (nhuận)' : '${lunarInfo.lunarMonth}';
      final formattedDate = '${lunarInfo.lunarDay} tháng $monthStr năm ${lunarInfo.canChiNam}';
      
      // Match: Hôm nay là ngày... tháng... năm... or Hôm nay ngày... tháng... năm...
      final dateRegex = RegExp(
        r'(Hôm nay\s*(?:là\s+)?ngày)\s*\.\.\.\s*tháng\s*\.\.\.\s*năm\s*\.\.\.',
        caseSensitive: false,
      );
      result = result.replaceAllMapped(dateRegex, (match) {
        return '${match.group(1)} $formattedDate';
      });
    }

    // If no khachHang is selected, return current result
    if (khachHang == null) {
      return result;
    }

    // 2. Format participants
    final hasMembers = selectedMembers.isNotEmpty;
    final prefix = hasMembers ? 'Gia chủ chúng con là:' : 'Gia chủ con là:';
    
    final participantsSb = StringBuffer();
    participantsSb.write(khachHang.hoTenChu);
    if (khachHang.namSinhChu != null && khachHang.namSinhChu!.isNotEmpty) {
      if (khachHang.tuoi != null && khachHang.tuoi!.isNotEmpty) {
        participantsSb.write(' tuổi ${khachHang.tuoi} (sinh năm ${khachHang.namSinhChu})');
      } else {
        participantsSb.write(' (sinh năm ${khachHang.namSinhChu})');
      }
    } else if (khachHang.tuoi != null && khachHang.tuoi!.isNotEmpty) {
      participantsSb.write(' tuổi ${khachHang.tuoi}');
    }

    if (hasMembers) {
      participantsSb.write(', cùng ');
      final membersText = selectedMembers.map((tv) {
        final rel = _mapRelationToViet(tv.quanHe);
        final name = tv.hoTen;
        final birth = tv.namSinh != null && tv.namSinh!.isNotEmpty ? ' (sinh năm ${tv.namSinh})' : '';
        return '$rel $name$birth';
      }).join(', ');
      participantsSb.write(membersText);
    }
    
    final participantReplacement = '$prefix ${participantsSb.toString()}';

    // Replace: Gia chủ (chúng) con là:.................... or Gia chủ con là:....................
    final participantRegex = RegExp(
      r'Gia chủ\s*(?:\(chúng\))?\s*con\s*là\s*:\s*\.{3,}',
      caseSensitive: false,
    );
    result = result.replaceAll(participantRegex, participantReplacement);

    // 3. Replace address
    final addressRegex = RegExp(
      r'(Ngụ tại|cư ngụ tại)\s*:\s*\.{3,}',
      caseSensitive: false,
    );
    result = result.replaceAllMapped(addressRegex, (match) {
      final label = match.group(1) ?? 'Ngụ tại';
      return '$label: ${khachHang.diaChi}';
    });

    return result;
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
}
