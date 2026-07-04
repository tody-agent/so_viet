import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:so_viet/core/utils/pdf_generator.dart';
import 'package:so_viet/core/utils/han_tu_font_loader.dart';
import 'package:so_viet/data/models/so_template.dart';
import 'package:so_viet/data/datasources/so_templates_data.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('PDF Actual Font Rendering Smoke Test', () {
    test('Should load NomNaTong-Regular.ttf and render Hán-Nôm to PDF without errors', () async {
      // 1. Load the actual TTF font from disk
      final fontFile = File('assets/fonts/NomNaTong-Regular.ttf');
      expect(fontFile.existsSync(), isTrue);

      final fontBytes = await fontFile.readAsBytes();
      final fontData = fontBytes.buffer.asByteData();
      final pw.Font hanTuFont = pw.Font.ttf(fontData);
      expect(hanTuFont, isNotNull);

      // 2. Load standard Vietnamese fonts
      final vietRegularFile = File('assets/fonts/NotoSerif-Regular.ttf');
      final vietBoldFile = File('assets/fonts/NotoSerif-Bold.ttf');
      final vietItalicFile = File('assets/fonts/NotoSerif-Italic.ttf');

      final vietRegular = pw.Font.ttf((await vietRegularFile.readAsBytes()).buffer.asByteData());
      final vietBold = pw.Font.ttf((await vietBoldFile.readAsBytes()).buffer.asByteData());
      final vietItalic = pw.Font.ttf((await vietItalicFile.readAsBytes()).buffer.asByteData());

      // 3. Generate PDF content using standard layout
      final pdf = pw.Document();
      pdf.addPage(
        pw.Page(
          build: (context) {
            final mixedSegments = PdfGenerator.splitMixedText('越南國 - Nguyễn Văn Minh - 謹疏 疏印');
            final spans = <pw.TextSpan>[];
            
            for (final seg in mixedSegments) {
              final isHan = seg['isHan'] as bool;
              final text = seg['text'] as String;
              spans.add(
                pw.TextSpan(
                  text: text,
                  style: pw.TextStyle(
                    font: isHan ? hanTuFont : vietRegular,
                    fontSize: 14,
                  ),
                ),
              );
            }

            return pw.Center(
              child: pw.RichText(
                text: pw.TextSpan(children: spans),
              ),
            );
          },
        ),
      );

      final pdfBytes = await pdf.save();
      expect(pdfBytes, isNotNull);
      expect(pdfBytes.length, greaterThan(0));

      final outputDir = Directory('/Users/hailm/.gemini/antigravity/brain/c28d2ca9-661b-4600-a9d2-d7233c83a219/scratch');
      if (!outputDir.existsSync()) {
        outputDir.createSync(recursive: true);
      }
      
      final outputFile = File('${outputDir.path}/output_test_so.pdf');
      await outputFile.writeAsBytes(pdfBytes);
      expect(outputFile.existsSync(), isTrue);
      
      print('✅ Real font PDF generation smoke test passed! File saved to: ${outputFile.path}');
    });

    group('CJK Characters Validation', () {
      test('Should successfully encode high-unicode ranges without throwing errors', () async {
        final fontFile = File('assets/fonts/NomNaTong-Regular.ttf');
        final fontBytes = await fontFile.readAsBytes();
        final fontData = fontBytes.buffer.asByteData();
        final pw.Font hanTuFont = pw.Font.ttf(fontData);

        final pdf = pw.Document();
        pdf.addPage(
          pw.Page(
            build: (context) {
              return pw.Column(
                children: [
                  pw.Text('疏', style: pw.TextStyle(font: hanTuFont)),
                  pw.Text('印', style: pw.TextStyle(font: hanTuFont)),
                  pw.Text('謹', style: pw.TextStyle(font: hanTuFont)),
                  pw.Text('阮', style: pw.TextStyle(font: hanTuFont)), // Nguyễn
                  pw.Text('陳', style: pw.TextStyle(font: hanTuFont)), // Trần
                  pw.Text('黎', style: pw.TextStyle(font: hanTuFont)), // Lê
                ],
              );
            },
          ),
        );

        final bytes = await pdf.save();
        expect(bytes.length, greaterThan(0));
        print('✅ successfully encoded glyphs 疏, 印, 謹, 阮, 陳, 黎 without crash!');
      });
    });
  });
}
