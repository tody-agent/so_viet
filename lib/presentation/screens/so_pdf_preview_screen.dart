import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:printing/printing.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/pdf_generator.dart';
import '../../data/models/so_template.dart';


class SoPdfPreviewScreen extends StatefulWidget {
  final SoTemplate template;
  final ThongTinGiaChu giaChu;
  final SoDisplayMode mode;

  const SoPdfPreviewScreen({
    super.key,
    required this.template,
    required this.giaChu,
    this.mode = SoDisplayMode.phienAmOnly,
  });

  @override
  State<SoPdfPreviewScreen> createState() => _SoPdfPreviewScreenState();
}

class _SoPdfPreviewScreenState extends State<SoPdfPreviewScreen> {
  late SoDisplayMode _activeMode;
  bool _hadFallback = false;

  @override
  void initState() {
    super.initState();
    _activeMode = widget.mode;
  }

  /// Safe PDF builder with auto-fallback from Hán tự to Phiên âm.
  Future<Uint8List> _safeBuildPdf(PdfPageFormat format) async {
    try {
      final doc = await PdfGenerator.generateSo(
        template: widget.template,
        giaChu: widget.giaChu,
        mode: _activeMode,
      );
      return doc.save();
    } catch (e) {
      // Auto-fallback from Hán tự mode to Phiên âm
      if (_activeMode == SoDisplayMode.hanTuVaPhienAm) {
        _hadFallback = true;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            setState(() => _activeMode = SoDisplayMode.phienAmOnly);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: const Text(
                  'Font Hán tự chưa sẵn sàng. Đã chuyển sang chế độ Phiên âm.',
                ),
                backgroundColor: AppColors.warning,
                behavior: SnackBarBehavior.floating,
              ),
            );
          }
        });
        final fallbackDoc = await PdfGenerator.generateSo(
          template: widget.template,
          giaChu: widget.giaChu,
          mode: SoDisplayMode.phienAmOnly,
        );
        return fallbackDoc.save();
      }
      rethrow;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isVi = Localizations.localeOf(context).languageCode == 'vi';

    return Scaffold(
      appBar: AppBar(
        title: Text('${isVi ? "In Sớ" : "Print Petition"}: ${widget.template.tenSo}'),
      ),
      body: Column(
        children: [
          // Cảnh báo nếu đã fallback từ Hán tự
          if (_hadFallback)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              color: AppColors.warning.withOpacity(0.12),
              child: Row(
                children: [
                  Icon(Icons.info_outline, size: 16, color: AppColors.warning),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Đang hiển thị chế độ Phiên âm do lỗi font Hán tự.',
                      style: TextStyle(fontSize: 12, color: AppColors.warning),
                    ),
                  ),
                ],
              ),
            ),
          // PDF Preview
          Expanded(
            child: PdfPreview(
              key: ValueKey('${widget.template.id}_$_activeMode'),
              build: _safeBuildPdf,
              canChangeOrientation: false,
              canChangePageFormat: false,
              canDebug: false,
              allowPrinting: true,
              allowSharing: true,
              pdfFileName:
                  '${widget.template.id}_${widget.giaChu.hoTen.replaceAll(' ', '_')}.pdf',
              actionBarTheme: PdfActionBarTheme(
                backgroundColor: AppColors.getPrimary(context),
                iconColor: Colors.white,
                textStyle: const TextStyle(color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
