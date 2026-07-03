import 'package:flutter/material.dart';

/// Bảng màu truyền thống của ứng dụng Sớ Việt
class AppColors {
  AppColors._();

  // Primary - Đỏ trầm chu sa (ấm áp, tôn nghiêm)
  static const Color primary = Color(0xFF8C2323);
  static const Color primaryLight = Color(0xFFA63232);
  static const Color primaryDark = Color(0xFF5A1111);

  // Secondary - Vàng hổ phách / Đồng cổ trầm ấm
  static const Color secondary = Color(0xFFC68B59);
  static const Color secondaryLight = Color(0xFFD4A373);
  static const Color secondaryDark = Color(0xFFA86F3E);

  // Nâu gỗ trầm hương ấm
  static const Color brown = Color(0xFF5D4037);
  static const Color brownLight = Color(0xFF8D6E63);

  // Nền giấy dó sồi nhạt dịu ấm
  static const Color paper = Color(0xFFFAF6EE);
  static const Color paperDark = Color(0xFFEFE8DB);

  // Màu Tứ Phủ (Đạo Mẫu)
  static const Color phuThien = Color(0xFFD32F2F);     // Đỏ - Thượng Thiên
  static const Color phuNgan = Color(0xFF388E3C);      // Xanh - Thượng Ngàn
  static const Color phuThoai = Color(0xFFFFFFFF);     // Trắng - Thoải
  static const Color phuDia = Color(0xFFFBC02D);       // Vàng - Địa

  // Trạng thái
  static const Color success = Color(0xFF2E7D32);
  static const Color warning = Color(0xFFEF6C00);
  static const Color error = Color(0xFFC62828);
  static const Color info = Color(0xFF1565C0);

  // Text màu gỗ sẫm
  static const Color textDark = Color(0xFF3E2723);
  static const Color textMedium = Color(0xFF6D4C41);
  static const Color textLight = Color(0xFF8D6E63);

  // Surface màu sữa ấm
  static const Color surface = Color(0xFFFDFBF7);
  static const Color surfaceVariant = Color(0xFFF3EBE0);

  // Dynamic getters resolving based on Brightness
  static bool isDark(BuildContext context) => Theme.of(context).brightness == Brightness.dark;

  static Color getPrimary(BuildContext context) =>
      isDark(context) ? const Color(0xFFBA3C3C) : primary;

  static Color getSecondary(BuildContext context) =>
      isDark(context) ? const Color(0xFFD49A44) : secondary;

  static Color getPaper(BuildContext context) =>
      isDark(context) ? const Color(0xFF261A16) : paper;

  static Color getPaperDark(BuildContext context) =>
      isDark(context) ? const Color(0xFF332420) : paperDark;

  static Color getTextDark(BuildContext context) =>
      isDark(context) ? const Color(0xFFFAF3E0) : textDark;

  static Color getTextMedium(BuildContext context) =>
      isDark(context) ? const Color(0xFFC8B195) : textMedium;

  static Color getTextLight(BuildContext context) =>
      isDark(context) ? const Color(0xFF9E8670) : textLight;

  static Color getSurface(BuildContext context) =>
      isDark(context) ? const Color(0xFF332420) : surface;

  static Color getSurfaceVariant(BuildContext context) =>
      isDark(context) ? const Color(0xFF422E29) : surfaceVariant;
}
