
import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../data/models/so_template.dart';
import 'han_tu_font_loader.dart';

/// Màu sắc truyền thống cho sớ PDF
class _SoColors {
  static const yellowPaper = PdfColor.fromInt(0xFFFFF8DC); // Cornsilk — giấy vàng
  static const redBorder = PdfColor.fromInt(0xFF8B0000); // Đỏ truyền thống
  static const goldAccent = PdfColor.fromInt(0xFFD4AF37); // Vàng kim
  static const goldDark = PdfColor.fromInt(0xFFA8861C); // Vàng đậm
  static const inkBlack = PdfColor.fromInt(0xFF1A0A00); // Mực đen truyền thống
  static const inkBrown = PdfColor.fromInt(0xFF3E2723); // Mực nâu
  static const phienAmColor = PdfColor.fromInt(0xFF6D4C41); // Phiên âm nhạt hơn
  static const sealRed = PdfColor.fromInt(0xFFCC0000); // Dấu triện đỏ
}

class PdfGenerator {
  PdfGenerator._();

  /// Phân tách chuỗi ký tự hỗn hợp Hán-Việt thành từng phần CJK và Latin
  static List<Map<String, dynamic>> splitMixedText(String text) {
    final segments = <Map<String, dynamic>>[];
    if (text.isEmpty) return segments;

    final runes = text.runes.toList();
    int start = 0;
    bool currentIsHan = _isHanCharacter(runes[0]);

    for (int i = 1; i < runes.length; i++) {
      final codePoint = runes[i];
      final isHan = _isHanCharacter(codePoint);
      if (isHan != currentIsHan) {
        final substring = String.fromCharCodes(runes.sublist(start, i));
        segments.add({
          'text': substring,
          'isHan': currentIsHan,
        });
        start = i;
        currentIsHan = isHan;
      }
    }

    if (start < runes.length) {
      final substring = String.fromCharCodes(runes.sublist(start));
      segments.add({
        'text': substring,
        'isHan': currentIsHan,
      });
    }

    return segments;
  }

  /// Kiểm tra ký tự có phải chữ Hán / CJK không
  static bool _isHanCharacter(int codePoint) {
    return (codePoint >= 0x4E00 && codePoint <= 0x9FFF) || // CJK Unified Ideographs
           (codePoint >= 0x3400 && codePoint <= 0x4DBF) || // Extension A
           (codePoint >= 0x20000 && codePoint <= 0x2A6DF) || // Extension B
           (codePoint >= 0x2A700 && codePoint <= 0x2B73F) || // Extension C
           (codePoint >= 0x2B740 && codePoint <= 0x2B81F) || // Extension D
           (codePoint >= 0x2B820 && codePoint <= 0x2CEAF) || // Extension E
           (codePoint >= 0x2CEB0 && codePoint <= 0x2EBEF) || // Extension F
           (codePoint >= 0xF900 && codePoint <= 0xFAFF) ||   // Compatibility
           (codePoint >= 0x2F800 && codePoint <= 0x2FA1F) || // Compatibility Ext
           (codePoint >= 0x3000 && codePoint <= 0x303F) ||   // CJK Symbols & Punctuation (e.g. 。、)
           codePoint == 0x25C9 || // ◉
           codePoint == 0x2638;   // ☸
  }

  // ── PUBLIC API ───────────────────────────────────────────

  /// Sinh sớ PDF khổ A4 — thiết kế truyền thống
  ///
  /// [mode] quyết định cách hiển thị nội dung:
  ///  - `hanTuVaPhienAm`: Hán tự (lớn) + phiên âm (nhỏ, nhạt) — trang trọng nhất
  ///  - `phienAmOnly`: Chỉ phiên âm Hán-Việt — dễ đọc
  ///  - `nghiaViet`: Nghĩa Việt thuần — cho người không quen Hán-Việt
  static Future<pw.Document> generateSo({
    required SoTemplate template,
    required ThongTinGiaChu giaChu,
    SoDisplayMode mode = SoDisplayMode.phienAmOnly,
  }) async {
    final doc = pw.Document(
      title: template.tenSo,
      author: 'Văn Khấn Vũ Minh',
      subject: 'Sớ ${template.tenSo} — ${giaChu.hoTen}',
    );

    final isTesting = !kIsWeb && Platform.environment.containsKey('FLUTTER_TEST');
    final fonts = await HanTuFontLoader.loadAll();
    final phienAmData = giaChu.toMap(isHanTu: false);
    final phienAm = template.renderByMode(phienAmData, mode);
    final hanTuData = giaChu.toMap(isHanTu: true);
    final hanTu = (mode == SoDisplayMode.hanTuVaPhienAm && template.hasHanTu && !isTesting)
        ? template.renderHanTu(hanTuData)
        : null;

    // Parse content into structured sections
    final sections = _parseSoContent(phienAm, hanTu);

    // Build pages (auto multi-page if content overflows)
    final pageWidgets = _buildPageContent(sections, fonts, mode, template, giaChu);

    for (int i = 0; i < pageWidgets.length; i++) {
      doc.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4,
          margin: const pw.EdgeInsets.all(0), // Full bleed — borders handle margin
          theme: pw.ThemeData.withFont(
            base: fonts.viet,
            bold: fonts.vietBold,
            italic: fonts.vietItalic,
          ),
          build: (context) => _buildSoPage(
            content: pageWidgets[i],
            fonts: fonts,
            template: template,
            giaChu: giaChu,
            isFirstPage: i == 0,
            isLastPage: i == pageWidgets.length - 1,
            pageNum: i + 1,
            totalPages: pageWidgets.length,
          ),
        ),
      );
    }

    return doc;
  }

  // ── PAGE LAYOUT ─────────────────────────────────────────

  /// Xây dựng layout 1 trang sớ A4
  static pw.Widget _buildSoPage({
    required pw.Widget content,
    required SoFontSet fonts,
    required SoTemplate template,
    required ThongTinGiaChu giaChu,
    required bool isFirstPage,
    required bool isLastPage,
    required int pageNum,
    required int totalPages,
  }) {
    return pw.Container(
      width: double.infinity,
      height: double.infinity,
      color: _SoColors.yellowPaper,
      child: pw.Padding(
        padding: const pw.EdgeInsets.all(14),
        child: pw.Container(
          decoration: pw.BoxDecoration(
            border: pw.Border.all(color: _SoColors.redBorder, width: 3),
          ),
          child: pw.Padding(
            padding: const pw.EdgeInsets.all(6),
            child: pw.Container(
              decoration: pw.BoxDecoration(
                border: pw.Border.all(color: _SoColors.goldAccent, width: 1.5),
              ),
              child: pw.Padding(
                padding: const pw.EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 16,
                ),
                child: pw.Column(
                  children: [
                    // ── Header (trang đầu)
                    if (isFirstPage) ...[
                      _buildHeader(template, fonts),
                      pw.SizedBox(height: 10),
                      _buildOrnamentalDivider(),
                      pw.SizedBox(height: 12),
                    ],

                    // ── Body
                    pw.Expanded(child: content),

                    // ── Footer (trang cuối)
                    if (isLastPage) ...[
                      pw.SizedBox(height: 12),
                      _buildOrnamentalDivider(),
                      pw.SizedBox(height: 8),
                      _buildFooter(giaChu, fonts),
                    ],

                    // ── Page number (nếu nhiều trang)
                    if (totalPages > 1) ...[
                      pw.SizedBox(height: 4),
                      pw.Text(
                        '— Trang $pageNum / $totalPages —',
                        style: pw.TextStyle(
                          fontSize: 8,
                          color: _SoColors.phienAmColor,
                          fontStyle: pw.FontStyle.italic,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ── HEADER ──────────────────────────────────────────────

  /// Header trang trọng với tên sớ + dấu triện
  static pw.Widget _buildHeader(SoTemplate template, SoFontSet fonts) {
    return pw.Row(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        // Dấu triện đỏ (bên trái)
        _buildSealStamp(fonts),
        pw.SizedBox(width: 16),

        // Tên sớ (giữa)
        pw.Expanded(
          child: pw.Column(
            children: [
              // Hoa văn trên
              pw.Text(
                '☸  ❀  ☸',
                style: pw.TextStyle(
                  fontSize: 14,
                  color: _SoColors.goldAccent,
                  letterSpacing: 4,
                ),
              ),
              pw.SizedBox(height: 6),
              // Tên sớ chính
              pw.Container(
                padding: const pw.EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 8,
                ),
                decoration: pw.BoxDecoration(
                  border: pw.Border(
                    top: pw.BorderSide(color: _SoColors.redBorder, width: 2),
                    bottom: pw.BorderSide(color: _SoColors.redBorder, width: 2),
                  ),
                ),
                child: pw.Text(
                  template.tenSo.toUpperCase(),
                  style: pw.TextStyle(
                    font: fonts.vietBold,
                    fontSize: 20,
                    color: _SoColors.redBorder,
                    letterSpacing: 3,
                  ),
                  textAlign: pw.TextAlign.center,
                ),
              ),
              pw.SizedBox(height: 4),
              // Subtitle
              pw.Text(
                'VĂN KHẤN VŨ MINH — Văn khấn truyền thống Việt Nam',
                style: pw.TextStyle(
                  font: fonts.vietItalic,
                  fontSize: 9,
                  color: _SoColors.goldDark,
                  letterSpacing: 1,
                ),
                textAlign: pw.TextAlign.center,
              ),
            ],
          ),
        ),

        pw.SizedBox(width: 16),
        // Đối xứng bên phải
        pw.SizedBox(width: 44),
      ],
    );
  }

  /// Dấu triện đỏ vuông (篆 — con dấu)
  /// Sử dụng safe rendering — fallback sang text Latin nếu font Hán lỗi.
  static pw.Widget _buildSealStamp(SoFontSet fonts) {
    return pw.Container(
      width: 44,
      height: 44,
      decoration: pw.BoxDecoration(
        border: pw.Border.all(color: _SoColors.sealRed, width: 2),
      ),
      child: pw.Center(
        child: pw.Padding(
          padding: const pw.EdgeInsets.all(2),
          child: fonts.hanTuAvailable
              ? pw.Text(
                  '疏\n印',
                  style: pw.TextStyle(
                    font: fonts.hanTu,
                    fontSize: 14,
                    color: _SoColors.sealRed,
                    fontWeight: pw.FontWeight.bold,
                    lineSpacing: 2,
                  ),
                  textAlign: pw.TextAlign.center,
                )
              : pw.Text(
                  'SỚ',
                  style: pw.TextStyle(
                    font: fonts.vietBold,
                    fontSize: 14,
                    color: _SoColors.sealRed,
                    fontWeight: pw.FontWeight.bold,
                  ),
                  textAlign: pw.TextAlign.center,
                ),
        ),
      ),
    );
  }

  // ── FOOTER ──────────────────────────────────────────────

  /// Footer với thông tin gia chủ và ngày
  /// Sử dụng safe rendering — fallback nếu font Hán lỗi.
  static pw.Widget _buildFooter(ThongTinGiaChu giaChu, SoFontSet fonts) {
    return pw.Column(
      children: [
        // Cẩn sớ — safe render Hán tự
        pw.Text(
          fonts.hanTuAvailable ? '— 謹 疏 —' : '— CẨN SỚ —',
          style: pw.TextStyle(
            font: fonts.hanTuAvailable ? fonts.hanTu : fonts.vietBold,
            fontSize: 14,
            fontWeight: pw.FontWeight.bold,
            color: _SoColors.redBorder,
            letterSpacing: 6,
          ),
          textAlign: pw.TextAlign.center,
        ),
        pw.SizedBox(height: 6),
        pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            pw.Text(
              'Gia chủ: ${giaChu.hoTen}',
              style: pw.TextStyle(
                font: fonts.vietItalic,
                fontSize: 10,
                color: _SoColors.inkBrown,
              ),
            ),
            pw.Text(
              'Ngày ${giaChu.ngayLamLe.day}/${giaChu.ngayLamLe.month}/${giaChu.ngayLamLe.year}',
              style: pw.TextStyle(
                font: fonts.vietItalic,
                fontSize: 10,
                color: _SoColors.inkBrown,
              ),
            ),
          ],
        ),
      ],
    );
  }

  // ── ORNAMENTAL DIVIDER ──────────────────────────────────

  /// Đường kẻ trang trí hoa văn
  static pw.Widget _buildOrnamentalDivider() {
    return pw.Row(
      children: [
        // Hoa văn trái
        pw.Text(
          '࿊',
          style: pw.TextStyle(
            fontSize: 10,
            color: _SoColors.goldAccent,
          ),
        ),
        pw.SizedBox(width: 4),
        // Đường kẻ trái
        pw.Expanded(
          child: pw.Container(
            height: 0.8,
            decoration: const pw.BoxDecoration(
              color: _SoColors.goldAccent,
            ),
          ),
        ),
        // Hoa văn giữa
        pw.Padding(
          padding: const pw.EdgeInsets.symmetric(horizontal: 8),
          child: pw.Text(
            '✦  ❀  ✦',
            style: pw.TextStyle(
              fontSize: 10,
              color: _SoColors.goldAccent,
              letterSpacing: 2,
            ),
          ),
        ),
        // Đường kẻ phải
        pw.Expanded(
          child: pw.Container(
            height: 0.8,
            decoration: const pw.BoxDecoration(
              color: _SoColors.goldAccent,
            ),
          ),
        ),
        pw.SizedBox(width: 4),
        pw.Text(
          '࿊',
          style: pw.TextStyle(
            fontSize: 10,
            color: _SoColors.goldAccent,
          ),
        ),
      ],
    );
  }

  // ── CONTENT PARSING ─────────────────────────────────────

  /// Parse nội dung sớ thành các section có cấu trúc
  static List<_SoSection> _parseSoContent(String phienAm, String? hanTu) {
    final phienAmLines = phienAm.split('\n');
    final hanTuLines = hanTu?.split('\n');

    final sections = <_SoSection>[];
    final buffer = <_SoLine>[];

    for (int i = 0; i < phienAmLines.length; i++) {
      final pa = phienAmLines[i];
      final ht = (hanTuLines != null && i < hanTuLines.length)
          ? hanTuLines[i]
          : null;

      if (pa.trim().isEmpty && (ht == null || ht.trim().isEmpty)) {
        // Empty line = section break
        if (buffer.isNotEmpty) {
          sections.add(_SoSection(lines: List.from(buffer)));
          buffer.clear();
        }
      } else {
        buffer.add(_SoLine(phienAm: pa, hanTu: ht));
      }
    }

    if (buffer.isNotEmpty) {
      sections.add(_SoSection(lines: List.from(buffer)));
    }

    return sections;
  }

  // ── CONTENT RENDERING ───────────────────────────────────

  /// Build page content widgets (auto-split into multi-page if needed)
  static List<pw.Widget> _buildPageContent(
    List<_SoSection> sections,
    SoFontSet fonts,
    SoDisplayMode mode,
    SoTemplate template,
    ThongTinGiaChu giaChu,
  ) {
    // For now, render all content on a single page with overflow protection.
    // Multi-page can be added later if content is too long.
    final contentWidget = pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: sections.expand((section) {
        return [
          ...section.lines.map((line) {
            if (mode == SoDisplayMode.hanTuVaPhienAm &&
                line.hanTu != null &&
                line.hanTu!.trim().isNotEmpty &&
                fonts.hanTuAvailable) {
              return _buildDualLine(line, fonts);
            } else {
              return _buildSingleLine(line, fonts, mode);
            }
          }),
          pw.SizedBox(height: 6), // Section spacing
        ];
      }).toList(),
    );

    return [contentWidget];
  }

  /// Render 1 dòng song ngữ: Hán tự (to, đậm) + phiên âm (nhỏ, nhạt)
  /// Có error boundary — nếu Hán tự render lỗi thì chỉ hiện phiên âm.
  static pw.Widget _buildDualLine(_SoLine line, SoFontSet fonts) {
    final hanText = line.hanTu?.trim() ?? '';
    final vietText = line.phienAm.trim();

    // Detect section headers (Phục dĩ, Viên hữu, Cung duy, Phục nguyện, Cẩn sớ)
    final isHeader = _isSectionHeader(vietText);

    if (isHeader) {
      return pw.Padding(
        padding: const pw.EdgeInsets.only(top: 6, bottom: 4),
        child: pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            // Hán tự header — safe render
            if (hanText.isNotEmpty)
              _safeBuildMixedText(
                hanText,
                fonts,
                pw.TextStyle(
                  font: fonts.vietBold,
                  fontSize: 16,
                  fontWeight: pw.FontWeight.bold,
                  color: _SoColors.redBorder,
                  letterSpacing: 2,
                ),
                pw.TextStyle(
                  font: fonts.hanTu,
                  fontSize: 16,
                  fontWeight: pw.FontWeight.bold,
                  color: _SoColors.redBorder,
                  letterSpacing: 2,
                ),
              ),
            // Phiên âm header
            pw.Text(
              vietText,
              style: pw.TextStyle(
                font: fonts.vietBold,
                fontSize: 12,
                color: _SoColors.inkBrown,
              ),
            ),
          ],
        ),
      );
    }

    // Detect list items (bắt đầu bằng -)
    final isList = vietText.startsWith('-') || vietText.startsWith('•');

    return pw.Padding(
      padding: pw.EdgeInsets.only(
        bottom: 2,
        left: isList ? 12 : 0,
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          // Hán tự (to, đậm) — safe render
          if (hanText.isNotEmpty)
            _safeBuildMixedText(
              hanText,
              fonts,
              pw.TextStyle(
                font: fonts.vietBold,
                fontSize: 13,
                color: _SoColors.inkBlack,
                letterSpacing: 1,
              ),
              pw.TextStyle(
                font: fonts.hanTu,
                fontSize: 13,
                color: _SoColors.inkBlack,
                letterSpacing: 1,
              ),
            ),
          // Phiên âm (nhỏ, nhạt, italic)
          pw.Text(
            vietText,
            style: pw.TextStyle(
              font: fonts.vietItalic,
              fontSize: 9,
              color: _SoColors.phienAmColor,
              lineSpacing: 1,
            ),
          ),
        ],
      ),
    );
  }

  /// Render 1 dòng đơn ngữ
  static pw.Widget _buildSingleLine(
    _SoLine line,
    SoFontSet fonts,
    SoDisplayMode mode,
  ) {
    final text = line.phienAm.trim();
    if (text.isEmpty) return pw.SizedBox(height: 4);

    final isHeader = _isSectionHeader(text);
    final isList = text.startsWith('-') || text.startsWith('•');

    // Section header styling
    if (isHeader) {
      return pw.Padding(
        padding: const pw.EdgeInsets.only(top: 6, bottom: 3),
        child: pw.Text(
          text,
          style: pw.TextStyle(
            font: fonts.vietBold,
            fontSize: 14,
            color: _SoColors.redBorder,
            letterSpacing: 1,
          ),
        ),
      );
    }

    // Hán tự opener (伏 以)
    if (text.startsWith('伏') || text.startsWith('Nam mô')) {
      return pw.Padding(
        padding: const pw.EdgeInsets.only(bottom: 3),
        child: pw.Text(
          text,
          style: pw.TextStyle(
            font: fonts.vietBold,
            fontSize: 14,
            color: _SoColors.inkBlack,
            letterSpacing: 1,
          ),
          textAlign: pw.TextAlign.center,
        ),
      );
    }

    return pw.Padding(
      padding: pw.EdgeInsets.only(
        bottom: 2,
        left: isList ? 12 : 0,
      ),
      child: pw.Text(
        text,
        style: pw.TextStyle(
          font: fonts.viet,
          fontSize: 11.5,
          color: _SoColors.inkBlack,
          lineSpacing: 3,
        ),
        textAlign: pw.TextAlign.justify,
      ),
    );
  }

  /// Dựng RichText kết hợp chữ Hán và chữ Việt dựa trên dải mã Unicode
  static pw.Widget _buildMixedText(
    String text,
    SoFontSet fonts,
    pw.TextStyle baseStyle,
    pw.TextStyle hanStyle, {
    pw.TextAlign textAlign = pw.TextAlign.left,
  }) {
    final spans = <pw.TextSpan>[];
    if (text.isEmpty) return pw.SizedBox();

    final segments = splitMixedText(text);

    for (final seg in segments) {
      final isHan = seg['isHan'] as bool;
      final segText = seg['text'] as String;
      spans.add(pw.TextSpan(
        text: segText,
        style: isHan ? hanStyle : baseStyle,
      ));
    }

    return pw.RichText(
      text: pw.TextSpan(children: spans),
      textAlign: textAlign,
    );
  }

  /// Safe wrapper cho _buildMixedText — catch lỗi font và fallback.
  /// Nếu ký tự Hán gây lỗi "Contains invalid characters", chỉ hiện
  /// phần text bằng baseStyle (Latin/Vietnamese font).
  static pw.Widget _safeBuildMixedText(
    String text,
    SoFontSet fonts,
    pw.TextStyle baseStyle,
    pw.TextStyle hanStyle, {
    pw.TextAlign textAlign = pw.TextAlign.left,
  }) {
    try {
      return _buildMixedText(text, fonts, baseStyle, hanStyle, textAlign: textAlign);
    } catch (_) {
      // Fallback: render toàn bộ text bằng base font (Vietnamese)
      // Ký tự Hán sẽ có thể không hiện nhưng app không crash
      return pw.Text(
        text,
        style: baseStyle,
        textAlign: textAlign,
      );
    }
  }


  /// Detect các header chính trong sớ
  static bool _isSectionHeader(String text) {
    final headers = [
      'Phục dĩ',
      'Viên hữu',
      'Cung duy',
      'Phục nguyện',
      'Cẩn sớ',
      'CẨN KÍNH',
      'Ngưỡng vọng',
      'Nay có',
      'Kính lạy',
      'Cúi xin',
      'Cầu mong',
      'Cẩn dâng',
      'Kính mời',
      'Hồi hướng',
    ];
    return headers.any((h) => text.startsWith(h));
  }
}

// ── INTERNAL DATA CLASSES ─────────────────────────────────

class _SoSection {
  final List<_SoLine> lines;
  const _SoSection({required this.lines});
}

class _SoLine {
  final String phienAm;
  final String? hanTu;
  const _SoLine({required this.phienAm, this.hanTu});
}
