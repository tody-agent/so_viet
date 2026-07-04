import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/services.dart' show rootBundle;
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

/// Utility để load và cache font CJK (Hán tự) cho PDF rendering.
///
/// Font Noto Serif CJK SC được bundle trong assets/fonts/ (subset cho sớ).
/// Fallback: dùng Google Fonts online nếu font local không có.
class HanTuFontLoader {
  HanTuFontLoader._();

  static pw.Font? _cachedHanTuFont;
  static pw.Font? _cachedVietFont;
  static pw.Font? _cachedVietBold;
  static pw.Font? _cachedVietItalic;
  static bool _hanTuReallyLoaded = false;

  /// Load font Hán tự (Noto Serif CJK) — multi-tier fallback chain:
  /// 1. Local bundled font (NotoSerifCJKsc)
  /// 2. Google Fonts Noto Serif SC (Simplified Chinese - online)
  /// 3. Google Fonts Noto Serif TC (Traditional Chinese - online)
  /// 4. Graceful degrade: dùng font Vietnamese (sẽ thiếu glyph Hán nhưng không crash)
  static Future<pw.Font> loadHanTuFont() async {
    if (_cachedHanTuFont != null) return _cachedHanTuFont!;

    // Tier 1: NomNaTong font (chuẩn Hán Nôm Việt Nam)
    try {
      final fontData = await rootBundle.load(
        'assets/fonts/NomNaTong-Regular.ttf',
      );
      _cachedHanTuFont = pw.Font.ttf(fontData);
      _hanTuReallyLoaded = true;
      return _cachedHanTuFont!;
    } catch (_) {
      // NomNaTong not available, try fallback
    }

    // Tier 1b: Legacy CJK font
    try {
      final fontData = await rootBundle.load(
        'assets/fonts/NotoSerifCJKsc-Regular.otf',
      );
      _cachedHanTuFont = pw.Font.ttf(fontData);
      _hanTuReallyLoaded = true;
      return _cachedHanTuFont!;
    } catch (_) {
      // Legacy font failed too
    }

    // Tier 2: Google Fonts SC (online)
    try {
      _cachedHanTuFont = await PdfGoogleFonts.notoSerifSCRegular();
      _hanTuReallyLoaded = true;
      return _cachedHanTuFont!;
    } catch (_) {
      // Tier 2 failed
    }

    // Tier 3: Google Fonts TC / Traditional Chinese (online)
    try {
      _cachedHanTuFont = await PdfGoogleFonts.notoSerifTCRegular();
      _hanTuReallyLoaded = true;
      return _cachedHanTuFont!;
    } catch (_) {
      // All online fonts failed
    }

    // Tier 4: Graceful degrade — dùng font Vietnamese
    _hanTuReallyLoaded = false;
    _cachedHanTuFont = await loadVietFont();
    return _cachedHanTuFont!;
  }

  /// Load font tiếng Việt (Noto Serif Regular)
  static Future<pw.Font> loadVietFont() async {
    if (_cachedVietFont != null) return _cachedVietFont!;
    try {
      final fontData = await rootBundle.load(
        'assets/fonts/NotoSerif-Regular.ttf',
      );
      _cachedVietFont = pw.Font.ttf(fontData);
      return _cachedVietFont!;
    } catch (_) {
      _cachedVietFont = await PdfGoogleFonts.notoSerifRegular();
      return _cachedVietFont!;
    }
  }

  /// Load font tiếng Việt Bold
  static Future<pw.Font> loadVietBold() async {
    if (_cachedVietBold != null) return _cachedVietBold!;
    try {
      final fontData = await rootBundle.load(
        'assets/fonts/NotoSerif-Bold.ttf',
      );
      _cachedVietBold = pw.Font.ttf(fontData);
      return _cachedVietBold!;
    } catch (_) {
      _cachedVietBold = await PdfGoogleFonts.notoSerifBold();
      return _cachedVietBold!;
    }
  }

  /// Load font tiếng Việt Italic
  static Future<pw.Font> loadVietItalic() async {
    if (_cachedVietItalic != null) return _cachedVietItalic!;
    try {
      final fontData = await rootBundle.load(
        'assets/fonts/NotoSerif-Italic.ttf',
      );
      _cachedVietItalic = pw.Font.ttf(fontData);
      return _cachedVietItalic!;
    } catch (_) {
      _cachedVietItalic = await PdfGoogleFonts.notoSerifItalic();
      return _cachedVietItalic!;
    }
  }

  /// Load tất cả font cần thiết cho sớ Hán-Việt
  static Future<SoFontSet> loadAll() async {
    final isTesting = !kIsWeb && Platform.environment.containsKey('FLUTTER_TEST');
    if (isTesting) {
      final helvetica = pw.Font.helvetica();
      final helveticaBold = pw.Font.helveticaBold();
      final helveticaOblique = pw.Font.helveticaOblique();
      return SoFontSet(
        viet: helvetica,
        vietBold: helveticaBold,
        vietItalic: helveticaOblique,
        hanTu: helvetica,
        hanTuAvailable: false,
      );
    }

    final vietFont = await loadVietFont();
    final vietBold = await loadVietBold();
    final vietItalic = await loadVietItalic();
    final hanTuFont = await loadHanTuFont();
    
    return SoFontSet(
      viet: vietFont,
      vietBold: vietBold,
      vietItalic: vietItalic,
      hanTu: hanTuFont,
      hanTuAvailable: _hanTuReallyLoaded,
    );
  }

  /// Clear cache (for testing)
  static void clearCache() {
    _cachedHanTuFont = null;
    _cachedVietFont = null;
    _cachedVietBold = null;
    _cachedVietItalic = null;
    _hanTuReallyLoaded = false;
  }

  /// Kiểm tra font Hán tự đã load thành công chưa.
  /// Trả về true nếu font Hán tự thực sự được load (không phải fallback Vietnamese).
  static bool get isHanTuFontAvailable => _hanTuReallyLoaded;
}

/// Bộ font dùng cho rendering sớ PDF
class SoFontSet {
  final pw.Font viet;
  final pw.Font vietBold;
  final pw.Font vietItalic;
  final pw.Font hanTu;
  final bool hanTuAvailable;

  const SoFontSet({
    required this.viet,
    required this.vietBold,
    required this.vietItalic,
    required this.hanTu,
    this.hanTuAvailable = false,
  });
}
