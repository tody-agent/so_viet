import 'package:flutter/material.dart';
import 'package:printing/printing.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/pdf_generator.dart';
import '../../data/models/so_template.dart';
import 'teleprompter_screen.dart';

class SoPreviewScreen extends StatefulWidget {
  final SoTemplate template;
  final ThongTinGiaChu giaChu;

  const SoPreviewScreen({super.key, required this.template, required this.giaChu});

  @override
  State<SoPreviewScreen> createState() => _SoPreviewScreenState();
}

class _SoPreviewScreenState extends State<SoPreviewScreen> {
  late SoDisplayMode _displayMode;

  @override
  void initState() {
    super.initState();
    // Auto-select best mode: Hán tự nếu có, phiên âm nếu không
    _displayMode = widget.template.hasHanTu
        ? SoDisplayMode.hanTuVaPhienAm
        : SoDisplayMode.phienAmOnly;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.template.tenSo),
        actions: [
          IconButton(
            icon: const Icon(Icons.volume_up_rounded),
            tooltip: 'Xướng đọc sớ',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => TeleprompterScreen(
                    title: widget.template.tenSo,
                    lines: _buildSpeakLines(),
                  ),
                ),
              );
            },
          ),
          // Mode selector
          PopupMenuButton<SoDisplayMode>(
            icon: const Icon(Icons.translate),
            tooltip: 'Chế độ hiển thị',
            onSelected: (v) => setState(() => _displayMode = v),
            itemBuilder: (_) => [
              CheckedPopupMenuItem(
                value: SoDisplayMode.hanTuVaPhienAm,
                checked: _displayMode == SoDisplayMode.hanTuVaPhienAm,
                enabled: widget.template.hasHanTu,
                child: Row(
                  children: [
                    const Text('漢'),
                    const SizedBox(width: 8),
                    Text(
                      'Hán tự + Phiên âm',
                      style: TextStyle(
                        color: widget.template.hasHanTu
                            ? null
                            : Theme.of(context).disabledColor,
                      ),
                    ),
                  ],
                ),
              ),
              CheckedPopupMenuItem(
                value: SoDisplayMode.phienAmOnly,
                checked: _displayMode == SoDisplayMode.phienAmOnly,
                child: const Row(
                  children: [
                    Text('Aa'),
                    SizedBox(width: 8),
                    Text('Phiên âm Hán-Việt'),
                  ],
                ),
              ),
              CheckedPopupMenuItem(
                value: SoDisplayMode.nghiaViet,
                checked: _displayMode == SoDisplayMode.nghiaViet,
                child: const Row(
                  children: [
                    Icon(Icons.abc, size: 20),
                    SizedBox(width: 8),
                    Text('Nghĩa Việt'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          // Mode indicator bar
          _buildModeIndicator(),
          // PDF Preview
          Expanded(
            child: PdfPreview(
              key: ValueKey(_displayMode),
              build: (format) async {
                final doc = await PdfGenerator.generateSo(
                  template: widget.template,
                  giaChu: widget.giaChu,
                  mode: _displayMode,
                );
                return doc.save();
              },
              canChangeOrientation: false,
              canChangePageFormat: false,
              canDebug: false,
              allowPrinting: true,
              allowSharing: true,
              pdfFileName:
                  '${widget.template.id}_${widget.giaChu.hoTen.replaceAll(' ', '_')}.pdf',
              actionBarTheme: PdfActionBarTheme(
                backgroundColor: AppColors.primary,
                iconColor: Colors.white,
                textStyle: const TextStyle(color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Thanh indicator hiển thị mode đang chọn
  Widget _buildModeIndicator() {
    final (label, icon, color) = switch (_displayMode) {
      SoDisplayMode.hanTuVaPhienAm => (
          '漢字 Hán tự + Phiên âm — Trang trọng nhất',
          Icons.auto_awesome,
          AppColors.primary,
        ),
      SoDisplayMode.phienAmOnly => (
          'Phiên âm Hán-Việt — Dễ đọc',
          Icons.text_fields,
          AppColors.info,
        ),
      SoDisplayMode.nghiaViet => (
          'Nghĩa Việt — Dành cho người mới',
          Icons.translate,
          AppColors.success,
        ),
    };

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: color.withOpacity(0.1),
      child: Row(
        children: [
          Icon(icon, size: 18, color: color),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 13,
                color: color,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          if (_displayMode == SoDisplayMode.hanTuVaPhienAm)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.secondary.withOpacity(0.2),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Text(
                'MỚI',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: AppColors.secondaryDark,
                ),
              ),
            ),
        ],
      ),
    );
  }

  List<String> _buildSpeakLines() {
    // Luôn lấy dữ liệu dạng Hán-Việt xướng âm của sớ (Phần chữ quốc ngữ)
    final data = widget.giaChu.toMap(isHanTu: false);
    final text = widget.template.renderByMode(data, _displayMode);
    return text
        .split('\n')
        .map((l) => l.trim())
        .where((l) => l.isNotEmpty)
        .toList();
  }
}
