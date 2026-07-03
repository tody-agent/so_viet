import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTheme {
  AppTheme._();

  static ThemeData lightTheme({double textScale = 1.0}) {
    final base = ThemeData.light(useMaterial3: true);
    return base.copyWith(
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        primary: AppColors.primary,
        secondary: AppColors.secondary,
        surface: AppColors.surface,
        brightness: Brightness.light,
      ),
      scaffoldBackgroundColor: AppColors.paper,
      textTheme: _textTheme(base.textTheme, AppColors.textDark, textScale),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
        ),
      ),
      cardTheme: CardThemeData(
        color: AppColors.surface,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: AppColors.secondary.withOpacity(0.3), width: 1),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColors.surface,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.textLight,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: AppColors.brownLight.withOpacity(0.5)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: AppColors.secondary.withOpacity(0.3),
        thickness: 1,
      ),
    );
  }

  static ThemeData darkTheme({double textScale = 1.0}) {
    final base = ThemeData.dark(useMaterial3: true);
    final darkPrimary = const Color(0xFFBA3C3C);
    final darkSecondary = const Color(0xFFD49A44);
    final darkScaffoldBg = const Color(0xFF261A16);
    final darkSurface = const Color(0xFF332420);
    final darkText = const Color(0xFFFAF3E0);
    final darkMutedText = const Color(0xFF9E8670);

    return base.copyWith(
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        primary: darkPrimary,
        secondary: darkSecondary,
        surface: darkSurface,
        brightness: Brightness.dark,
      ),
      scaffoldBackgroundColor: darkScaffoldBg,
      textTheme: _textTheme(base.textTheme, darkText, textScale),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFF2E1F1A),
        foregroundColor: Color(0xFFFAF3E0),
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          color: Color(0xFFFAF3E0),
          fontSize: 20,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
        ),
      ),
      cardTheme: CardThemeData(
        color: darkSurface,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: darkSecondary.withOpacity(0.2), width: 1),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF8C2323),
          foregroundColor: const Color(0xFFFAF3E0),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: Color(0xFF2E1F1A),
        selectedItemColor: Color(0xFFD49A44),
        unselectedItemColor: Color(0xFF9E8670),
        type: BottomNavigationBarType.fixed,
        elevation: 8,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: darkSurface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: darkMutedText.withOpacity(0.5)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: darkPrimary, width: 2),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: darkSecondary.withOpacity(0.2),
        thickness: 1,
      ),
    );
  }

  static TextTheme _textTheme(TextTheme base, Color color, double scale) {
    final googleTheme = GoogleFonts.beVietnamProTextTheme(base).apply(
      bodyColor: color,
      displayColor: color,
    );

    return TextTheme(
      displayLarge: _scaleStyle(googleTheme.displayLarge, 57, scale),
      displayMedium: _scaleStyle(googleTheme.displayMedium, 45, scale),
      displaySmall: _scaleStyle(googleTheme.displaySmall, 36, scale),
      headlineLarge: _scaleStyle(googleTheme.headlineLarge, 32, scale),
      headlineMedium: _scaleStyle(googleTheme.headlineMedium, 28, scale),
      headlineSmall: _scaleStyle(googleTheme.headlineSmall, 24, scale),
      titleLarge: _scaleStyle(googleTheme.titleLarge, 22, scale),
      titleMedium: _scaleStyle(googleTheme.titleMedium, 16, scale),
      titleSmall: _scaleStyle(googleTheme.titleSmall, 14, scale),
      bodyLarge: _scaleStyle(googleTheme.bodyLarge, 16, scale),
      bodyMedium: _scaleStyle(googleTheme.bodyMedium, 14, scale),
      bodySmall: _scaleStyle(googleTheme.bodySmall, 12, scale),
      labelLarge: _scaleStyle(googleTheme.labelLarge, 14, scale),
      labelMedium: _scaleStyle(googleTheme.labelMedium, 12, scale),
      labelSmall: _scaleStyle(googleTheme.labelSmall, 11, scale),
    ).copyWith(
      displayLarge: GoogleFonts.notoSerif(
        fontSize: 32 * scale,
        fontWeight: FontWeight.bold,
        color: color,
      ),
      displayMedium: GoogleFonts.notoSerif(
        fontSize: 28 * scale,
        fontWeight: FontWeight.bold,
        color: color,
      ),
      headlineMedium: GoogleFonts.notoSerif(
        fontSize: 22 * scale,
        fontWeight: FontWeight.w600,
        color: color,
      ),
    );
  }

  static TextStyle? _scaleStyle(TextStyle? style, double defaultSize, double scale) {
    if (style == null) return null;
    return style.copyWith(fontSize: (style.fontSize ?? defaultSize) * scale);
  }
}
