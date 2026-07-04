import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTheme {
  AppTheme._();

  static ThemeData lightTheme({double textScale = 1.0}) {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      fontFamily: 'NotoSerif',
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        primary: AppColors.primary,
        secondary: AppColors.secondary,
        surface: AppColors.surface,
        brightness: Brightness.light,
      ),
      scaffoldBackgroundColor: AppColors.paper,
      textTheme: _textTheme(const TextTheme(), AppColors.textDark, textScale),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          fontFamily: 'NotoSerif',
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
        ),
      ),
      tabBarTheme: TabBarThemeData(
        labelColor: Colors.white,
        unselectedLabelColor: Colors.white.withOpacity(0.7),
        indicatorColor: AppColors.secondary,
        labelStyle: const TextStyle(fontFamily: 'NotoSerif', fontWeight: FontWeight.w600, fontSize: 16),
        unselectedLabelStyle: const TextStyle(fontFamily: 'NotoSerif', fontWeight: FontWeight.normal, fontSize: 16),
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
          textStyle: const TextStyle(fontFamily: 'NotoSerif', fontSize: 16, fontWeight: FontWeight.w600),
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
    final darkPrimary = const Color(0xFFBA3C3C);
    final darkSecondary = const Color(0xFFD49A44);
    final darkScaffoldBg = const Color(0xFF261A16);
    final darkSurface = const Color(0xFF332420);
    final darkText = const Color(0xFFFAF3E0);
    final darkMutedText = const Color(0xFF9E8670);

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      fontFamily: 'NotoSerif',
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        primary: darkPrimary,
        secondary: darkSecondary,
        surface: darkSurface,
        brightness: Brightness.dark,
      ),
      scaffoldBackgroundColor: darkScaffoldBg,
      textTheme: _textTheme(const TextTheme(), darkText, textScale),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFF2E1F1A),
        foregroundColor: Color(0xFFFAF3E0),
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          fontFamily: 'NotoSerif',
          color: Color(0xFFFAF3E0),
          fontSize: 20,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
        ),
      ),
      tabBarTheme: TabBarThemeData(
        labelColor: const Color(0xFFFAF3E0),
        unselectedLabelColor: const Color(0xFFFAF3E0).withOpacity(0.7),
        indicatorColor: darkSecondary,
        labelStyle: const TextStyle(fontFamily: 'NotoSerif', fontWeight: FontWeight.w600, fontSize: 16),
        unselectedLabelStyle: const TextStyle(fontFamily: 'NotoSerif', fontWeight: FontWeight.normal, fontSize: 16),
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
          textStyle: const TextStyle(fontFamily: 'NotoSerif', fontSize: 16, fontWeight: FontWeight.w600),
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
    final TextStyle baseStyle = TextStyle(
      fontFamily: 'NotoSerif',
      color: color,
    );

    return TextTheme(
      displayLarge: _scaleStyle(base.displayLarge?.merge(baseStyle), 57, scale)?.copyWith(fontWeight: FontWeight.bold),
      displayMedium: _scaleStyle(base.displayMedium?.merge(baseStyle), 45, scale)?.copyWith(fontWeight: FontWeight.bold),
      displaySmall: _scaleStyle(base.displaySmall?.merge(baseStyle), 36, scale),
      headlineLarge: _scaleStyle(base.headlineLarge?.merge(baseStyle), 32, scale),
      headlineMedium: _scaleStyle(base.headlineMedium?.merge(baseStyle), 28, scale)?.copyWith(fontWeight: FontWeight.w600),
      headlineSmall: _scaleStyle(base.headlineSmall?.merge(baseStyle), 24, scale),
      titleLarge: _scaleStyle(base.titleLarge?.merge(baseStyle), 22, scale),
      titleMedium: _scaleStyle(base.titleMedium?.merge(baseStyle), 16, scale),
      titleSmall: _scaleStyle(base.titleSmall?.merge(baseStyle), 14, scale),
      bodyLarge: _scaleStyle(base.bodyLarge?.merge(baseStyle), 16, scale),
      bodyMedium: _scaleStyle(base.bodyMedium?.merge(baseStyle), 14, scale),
      bodySmall: _scaleStyle(base.bodySmall?.merge(baseStyle), 12, scale),
      labelLarge: _scaleStyle(base.labelLarge?.merge(baseStyle), 14, scale),
      labelMedium: _scaleStyle(base.labelMedium?.merge(baseStyle), 12, scale),
      labelSmall: _scaleStyle(base.labelSmall?.merge(baseStyle), 11, scale),
    );
  }

  static TextStyle? _scaleStyle(TextStyle? style, double defaultSize, double scale) {
    if (style == null) return null;
    return style.copyWith(fontSize: (style.fontSize ?? defaultSize) * scale);
  }
}
