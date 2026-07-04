import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:printing/printing.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/pdf_generator.dart';
import '../../core/utils/lunar_calendar.dart';
import '../../core/utils/sino_vietnamese_converter.dart';
import '../../data/datasources/so_templates_data.dart';
import '../../data/models/khach_hang.dart';
import '../../data/models/so_template.dart';
import '../../l10n/app_localizations.dart';
import '../providers/khach_hang_provider.dart';
import '../providers/settings_provider.dart';
import '../providers/lich_am_provider.dart';
import '../widgets/lunar_month_grid.dart';
import 'khach_hang/thanh_vien_edit_dialog.dart';
import '../mixins/ux_feedback_mixin.dart';

class SoCreateScreen extends StatefulWidget {
  const SoCreateScreen({super.key});

  @override
  State<SoCreateScreen> createState() => _SoCreateScreenState();
}

class _SoCreateScreenState extends State<SoCreateScreen> with UxFeedbackMixin<SoCreateScreen> {
  final _formKey = GlobalKey<FormState>();
  final _hoTenCtrl = TextEditingController();
  final _namSinhCtrl = TextEditingController();
  final _diaChiCtrl = TextEditingController();
  final _mucDichCtrl = TextEditingController(text: AppConstants.mucDichCung.first);
  final _tenNguoiCtrl = TextEditingController();

  DateTime _ngayLamLe = DateTime.now();
  SoTemplate _selectedTemplate = SoTemplatesData.all.first;
  KhachHang? _selectedKhachHang;
  ThanhVienGiaDinh? _selectedThanhVien;
  final Set<int> _selectedThanhVienIds = {};
  late SoDisplayMode _displayMode;

  // Custom Hán tự controllers
  bool _tuyChinhHanTu = false;
  final _hoTenHanTuCtrl = TextEditingController();
  final _diaChiHanTuCtrl = TextEditingController();
  final _mucDichHanTuCtrl = TextEditingController();

  void _updateHanTuPrefills() {
    if (_hoTenCtrl.text.trim().isNotEmpty) {
      _hoTenHanTuCtrl.text = _selectedKhachHang?.getHoTenTrongSo(isHanTu: true) 
          ?? SinoVietnameseConverter.translateName(_hoTenCtrl.text.trim());
    }
    if (_diaChiCtrl.text.trim().isNotEmpty) {
      _diaChiHanTuCtrl.text = _selectedKhachHang?.getFormattedAddress(isHanTu: true)
          ?? SinoVietnameseConverter.translate(_diaChiCtrl.text.trim());
    }
    _mucDichHanTuCtrl.text = SinoVietnameseConverter.translate(_mucDichCtrl.text.trim());
  }

  @override
  void initState() {
    super.initState();
    _displayMode = _selectedTemplate.hasHanTu
        ? SoDisplayMode.hanTuVaPhienAm
        : SoDisplayMode.phienAmOnly;

    _hoTenCtrl.addListener(_onFormChange);
    _namSinhCtrl.addListener(_onFormChange);
    _diaChiCtrl.addListener(_onFormChange);
    _tenNguoiCtrl.addListener(_onFormChange);
    _mucDichCtrl.addListener(_onFormChange);
  }

  void _onFormChange() {
    if (mounted) {
      if (!_tuyChinhHanTu) {
        _updateHanTuPrefills();
      }
      setState(() {});
    }
  }

  @override
  void dispose() {
    _hoTenCtrl.removeListener(_onFormChange);
    _namSinhCtrl.removeListener(_onFormChange);
    _diaChiCtrl.removeListener(_onFormChange);
    _tenNguoiCtrl.removeListener(_onFormChange);
    _mucDichCtrl.removeListener(_onFormChange);

    _hoTenCtrl.dispose();
    _namSinhCtrl.dispose();
    _diaChiCtrl.dispose();
    _mucDichCtrl.dispose();
    _tenNguoiCtrl.dispose();
    _hoTenHanTuCtrl.dispose();
    _diaChiHanTuCtrl.dispose();
    _mucDichHanTuCtrl.dispose();
    super.dispose();
  }

  bool get _requiresTenNguoi =>
      _selectedTemplate.placeholders.contains('ten_nguoi');

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();
    final khachHangProvider = context.watch<KhachHangProvider>();
    final l10n = AppLocalizations.of(context)!;

    // Xử lý điền sớ tự động từ Lịch hoặc Văn Khấn
    final lichAmProvider = context.watch<LichAmProvider>();
    if (lichAmProvider.prefilledSoTemplateId != null) {
      final tId = lichAmProvider.prefilledSoTemplateId;
      final date = lichAmProvider.prefilledDate;
      final khId = lichAmProvider.prefilledKhachHangId;
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        if (mounted) {
          if (khId != null) {
            try {
              final kh = khachHangProvider.list.firstWhere(
                (e) => e.id == khId,
              );
              await khachHangProvider.selectKhach(kh);
              if (mounted) {
                setState(() {
                  _selectedKhachHang = kh;
                  _selectedThanhVien = null;
                  _selectedThanhVienIds.clear();
                  for (final tv in khachHangProvider.thanhVienList) {
                    if (tv.id != null) _selectedThanhVienIds.add(tv.id!);
                  }
                  _fillFromKhachHang(kh);
                  _selectedTemplate = SoTemplatesData.all.firstWhere(
                    (t) => t.id == tId,
                    orElse: () => SoTemplatesData.all.first,
                  );
                  _ngayLamLe = date ?? DateTime.now();
                  _displayMode = _selectedTemplate.hasHanTu
                      ? SoDisplayMode.hanTuVaPhienAm
                      : SoDisplayMode.phienAmOnly;
                });
              }
            } catch (e) {
              debugPrint('Lỗi tự động điền thông tin gia chủ: $e');
            }
          } else {
            setState(() {
              _selectedTemplate = SoTemplatesData.all.firstWhere(
                (t) => t.id == tId,
                orElse: () => SoTemplatesData.all.first,
              );
              _ngayLamLe = date ?? DateTime.now();
              _displayMode = _selectedTemplate.hasHanTu
                  ? SoDisplayMode.hanTuVaPhienAm
                  : SoDisplayMode.phienAmOnly;
            });
          }
          lichAmProvider.clearPrefill();
        }
      });
    }

    return Scaffold(
      appBar: AppBar(title: Text(l10n.petitionCreateTitle)),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isDesktop = constraints.maxWidth > 600;
          final formContent = Form(
            key: _formKey,
            child: _buildFormFields(context, isDesktop, settings, khachHangProvider, l10n),
          );

          if (isDesktop) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 2,
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(settings.defaultPadding),
                    child: formContent,
                  ),
                ),
                const VerticalDivider(width: 1),
                Expanded(
                  flex: 3,
                  child: Container(
                    color: Colors.grey.shade200,
                    child: Column(
                      children: [
                        Container(
                          color: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          child: Row(
                            children: [
                              Text(
                                l10n.petitionPreviewTitle,
                                style: const TextStyle(fontWeight: FontWeight.bold),
                              ),
                              const Spacer(),
                              DropdownButton<SoDisplayMode>(
                                value: _displayMode,
                                items: [
                                  DropdownMenuItem(
                                    value: SoDisplayMode.hanTuVaPhienAm,
                                    enabled: _selectedTemplate.hasHanTu,
                                    child: Text(l10n.petitionDisplayHanTuVaPhienAm),
                                  ),
                                  DropdownMenuItem(
                                    value: SoDisplayMode.phienAmOnly,
                                    child: Text(l10n.petitionDisplayPhienAmOnly),
                                  ),
                                  DropdownMenuItem(
                                    value: SoDisplayMode.nghiaViet,
                                    child: Text(l10n.petitionDisplayNghiaVietOnly),
                                  ),
                                ],
                                onChanged: (mode) {
                                  if (mode != null) {
                                    setState(() => _displayMode = mode);
                                  }
                                },
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: PdfPreview(
                            key: ValueKey('${_selectedTemplate.id}_$_displayMode'),
                            build: (format) async {
                              try {
                                final doc = await PdfGenerator.generateSo(
                                  template: _selectedTemplate,
                                  giaChu: _currentGiaChu,
                                  mode: _displayMode,
                                );
                                return doc.save();
                              } catch (e) {
                                // Fallback to phiên âm if Hán tự mode fails
                                if (_displayMode == SoDisplayMode.hanTuVaPhienAm) {
                                  final doc = await PdfGenerator.generateSo(
                                    template: _selectedTemplate,
                                    giaChu: _currentGiaChu,
                                    mode: SoDisplayMode.phienAmOnly,
                                  );
                                  return doc.save();
                                }
                                rethrow;
                              }
                            },
                            canChangeOrientation: false,
                            canChangePageFormat: false,
                            canDebug: false,
                            allowPrinting: true,
                            allowSharing: true,
                            pdfFileName:
                                '${_selectedTemplate.id}_${_hoTenCtrl.text.replaceAll(' ', '_')}.pdf',
                            actionBarTheme: PdfActionBarTheme(
                              backgroundColor: AppColors.primary,
                              iconColor: Colors.white,
                              textStyle: const TextStyle(color: Colors.white),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          }

          return SingleChildScrollView(
            padding: EdgeInsets.all(settings.defaultPadding),
            child: formContent,
          );
        },
      ),
    );
  }

  Widget _buildKhachHangSelector(
    BuildContext context,
    KhachHangProvider provider,
    SettingsProvider settings,
    AppLocalizations l10n,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (provider.list.isEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.warning.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              l10n.petitionCustEmpty,
              style: const TextStyle(height: 1.5),
            ),
          )
        else ...[
          DropdownButtonFormField<KhachHang>(
            value: _selectedKhachHang,
            isExpanded: true,
            decoration: InputDecoration(
              labelText: l10n.petitionCustLabel,
              prefixIcon: const Icon(Icons.people_alt_rounded),
            ),
            items: provider.list
                .map(
                  (kh) => DropdownMenuItem(
                    value: kh,
                    child: Text(
                      '${kh.hoTenChu} • ${kh.diaChi}',
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 15 * settings.effectiveTextScale),
                    ),
                  ),
                )
                .toList(),
            onChanged: (kh) async {
              if (kh == null) return;
              await provider.selectKhach(kh);
              if (!mounted) return;
              setState(() {
                _selectedKhachHang = kh;
                _selectedThanhVien = null;
                _selectedThanhVienIds.clear();
                _fillFromKhachHang(kh);
              });
            },
          ),
          const SizedBox(height: 10),
          // Multi-select family members with checkbox chips
          if (_selectedKhachHang != null && provider.thanhVienList.isNotEmpty) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  l10n.petitionFamilySelect(_selectedThanhVienIds.length.toString(), provider.thanhVienList.length.toString()),
                  style: TextStyle(
                    fontSize: 14 * settings.effectiveTextScale,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryDark,
                  ),
                ),
                TextButton(
                  onPressed: () {
                    setState(() {
                      if (_selectedThanhVienIds.length == provider.thanhVienList.length) {
                        _selectedThanhVienIds.clear();
                      } else {
                        for (final tv in provider.thanhVienList) {
                          if (tv.id != null) _selectedThanhVienIds.add(tv.id!);
                        }
                      }
                    });
                  },
                  child: Text(
                    _selectedThanhVienIds.length == provider.thanhVienList.length
                        ? l10n.petitionDeselectAll
                        : l10n.petitionSelectAll,
                    style: const TextStyle(fontSize: 13),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: provider.thanhVienList.map((tv) {
                final isSelected = tv.id != null && _selectedThanhVienIds.contains(tv.id);
                return FilterChip(
                  selected: isSelected,
                  label: Text(
                    '${tv.hoTen} (${tv.quanHe})',
                    style: TextStyle(fontSize: 14 * settings.effectiveTextScale),
                  ),
                  avatar: Icon(
                    tv.conSong ? Icons.person : Icons.spa,
                    size: 18,
                    color: tv.conSong ? AppColors.success : AppColors.brown,
                  ),
                  selectedColor: AppColors.primary.withValues(alpha: 0.15),
                  checkmarkColor: AppColors.primary,
                  onSelected: (selected) {
                    setState(() {
                      if (selected) {
                        if (tv.id != null) _selectedThanhVienIds.add(tv.id!);
                      } else {
                        if (tv.id != null) _selectedThanhVienIds.remove(tv.id!);
                      }
                    });
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 8),
          ],
          // Inline add member button
          if (_selectedKhachHang != null)
            OutlinedButton.icon(
              onPressed: () async {
                final newTv = await showThanhVienBottomSheet(
                  context,
                  khachHangId: _selectedKhachHang!.id!,
                );
                if (newTv != null && newTv.id != null && mounted) {
                  setState(() {
                    _selectedThanhVienIds.add(newTv.id!);
                  });
                }
              },
              icon: const Icon(Icons.person_add, size: 20),
              label: Text(l10n.petitionQuickAddThanhVien),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.primary,
                side: BorderSide(color: AppColors.primary.withValues(alpha: 0.5)),
              ),
            ),
          const SizedBox(height: 10),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.success.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              _selectedThanhVienIds.length > 1
                  ? l10n.petitionHintSelectMulti(_selectedThanhVienIds.length.toString())
                  : l10n.petitionHintSelectPrompt,
              style: TextStyle(
                color: _selectedThanhVienIds.length > 1 ? AppColors.success : AppColors.textMedium,
                fontSize: 13 * settings.effectiveTextScale,
                fontWeight: _selectedThanhVienIds.length > 1 ? FontWeight.w600 : FontWeight.normal,
                height: 1.5,
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildFormFields(
    BuildContext context,
    bool isDesktop,
    SettingsProvider settings,
    KhachHangProvider khachHangProvider,
    AppLocalizations l10n,
  ) {
    final isThayCung = settings.isThayCung;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (isThayCung) ...[
          _sectionTitle(l10n.petitionTitleChonTinChu, settings),
          const SizedBox(height: 10),
          _buildKhachHangSelector(context, khachHangProvider, settings, l10n),
          const SizedBox(height: 24),
        ],
        _sectionTitle(l10n.petitionTitleChonLoaiSo, settings),
        const SizedBox(height: 8),
        DropdownButtonFormField<SoTemplate>(
          value: _selectedTemplate,
          isExpanded: true,
          decoration: const InputDecoration(
            prefixIcon: Icon(Icons.description_rounded),
          ),
          items: SoTemplatesData.all
              .map(
                (t) => DropdownMenuItem(
                  value: t,
                  child: Text(
                    t.tenSo,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 15 * settings.effectiveTextScale),
                  ),
                ),
              )
              .toList(),
          onChanged: (v) {
            if (v == null) return;
            setState(() {
              _selectedTemplate = v;
              _displayMode = v.hasHanTu
                  ? SoDisplayMode.hanTuVaPhienAm
                  : SoDisplayMode.phienAmOnly;
              if (!_requiresTenNguoi) {
                _selectedThanhVien = null;
                _tenNguoiCtrl.clear();
              }
            });
          },
        ),
        const SizedBox(height: 10),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.info.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            _selectedTemplate.moTa,
            style: TextStyle(
              fontSize: 14 * settings.effectiveTextScale,
              fontStyle: FontStyle.italic,
            ),
          ),
        ),
        const SizedBox(height: 24),
        _sectionTitle('2. ' + l10n.petitionTitleGiaChu, settings),
        const SizedBox(height: 12),
        TextFormField(
          controller: _hoTenCtrl,
          style: TextStyle(fontSize: 17 * settings.effectiveTextScale),
          decoration: InputDecoration(
            labelText: l10n.petitionFormHoTen,
            prefixIcon: const Icon(Icons.person),
            helperText: l10n.petitionFormHoTenHelper,
          ),
          validator: (v) => (v == null || v.trim().isEmpty)
              ? l10n.petitionFormHoTenError
              : null,
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: _namSinhCtrl,
          style: TextStyle(fontSize: 17 * settings.effectiveTextScale),
          decoration: InputDecoration(
            labelText: l10n.petitionFormNamSinh,
            prefixIcon: const Icon(Icons.calendar_today),
            hintText: 'VD: Quý Hợi (1983)',
            helperText: l10n.petitionFormNamSinhHelper,
          ),
          validator: (v) => (v == null || v.trim().isEmpty)
              ? l10n.petitionFormNamSinhError
              : null,
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: _diaChiCtrl,
          maxLines: settings.isCaoTuoi ? 3 : 2,
          style: TextStyle(fontSize: 17 * settings.effectiveTextScale),
          decoration: InputDecoration(
            labelText: l10n.petitionFormDiaChi,
            prefixIcon: const Icon(Icons.home),
            hintText: 'VD: Phường Định Công, quận Hoàng Mai, Hà Nội',
            helperText: l10n.petitionFormDiaChiHelper,
          ),
          validator: (v) => (v == null || v.trim().isEmpty)
              ? l10n.petitionFormDiaChiError
              : null,
        ),
        const SizedBox(height: 24),
        _sectionTitle(l10n.petitionTitleChiTietLe, settings),
        const SizedBox(height: 12),
        if (_requiresTenNguoi) ...[
          TextFormField(
            controller: _tenNguoiCtrl,
            style: TextStyle(fontSize: 17 * settings.effectiveTextScale),
            decoration: InputDecoration(
              labelText: l10n.petitionFormTenNguoi,
              prefixIcon: const Icon(Icons.spa),
              hintText: _selectedThanhVien == null
                  ? 'VD: Cụ Nguyễn Văn A (cha)'
                  : null,
              helperText: l10n.petitionFormTenNguoiHelper,
            ),
            validator: (v) => (v == null || v.trim().isEmpty)
                ? l10n.petitionFormTenNguoiError
                : null,
          ),
          const SizedBox(height: 12),
        ],
        DropdownButtonFormField<String>(
          value: _mucDichCtrl.text,
          isExpanded: true,
          decoration: InputDecoration(
            labelText: l10n.petitionFormMucDich,
            prefixIcon: const Icon(Icons.flag),
          ),
          items: AppConstants.mucDichCung
              .map(
                (m) => DropdownMenuItem(
                  value: m,
                  child: Text(
                    m,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 15 * settings.effectiveTextScale),
                  ),
                ),
              )
              .toList(),
          onChanged: (v) => setState(() => _mucDichCtrl.text = v ?? ''),
        ),
        const SizedBox(height: 12),
        InkWell(
          onTap: () => _showLunarDatePicker(context, settings, l10n),
          child: InputDecorator(
            decoration: InputDecoration(
              labelText: l10n.petitionFormNgayLe,
              prefixIcon: const Icon(Icons.event),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  DateFormat('dd/MM/yyyy').format(_ngayLamLe),
                  style: TextStyle(fontSize: 16 * settings.effectiveTextScale, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 2),
                Text(
                  '${l10n.calendarTitle}: ${LunarCalendarUtil.formatLunarDate(LunarCalendarUtil.getLunarInfo(_ngayLamLe))}',
                  style: TextStyle(
                    fontSize: 12 * settings.effectiveTextScale,
                    color: AppColors.textMedium,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        if (settings.isCaoTuoi)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.secondary.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              l10n.petitionHintCaoTuoi,
              style: const TextStyle(height: 1.5),
            ),
          ),
        if (_selectedTemplate.hasHanTu && _displayMode == SoDisplayMode.hanTuVaPhienAm) ...[
          const Divider(),
          const SizedBox(height: 8),
          SwitchListTile(
            title: const Text('Tùy chỉnh Hán tự thủ công', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.primary)),
            subtitle: const Text('Tự sửa đổi họ tên, địa chỉ hoặc mục đích bằng chữ Hán trước khi xuất sớ.'),
            value: _tuyChinhHanTu,
            activeColor: AppColors.primary,
            onChanged: (val) {
              setState(() {
                _tuyChinhHanTu = val;
                if (val) _updateHanTuPrefills();
              });
            },
          ),
          if (_tuyChinhHanTu) ...[
            const SizedBox(height: 10),
            Card(
              color: Colors.red.shade50.withOpacity(0.3),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: BorderSide(color: Colors.red.shade200)),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    TextFormField(
                      controller: _hoTenHanTuCtrl,
                      decoration: const InputDecoration(labelText: 'Chủ tế (Họ tên chữ Hán)', prefixIcon: Icon(Icons.edit_note)),
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      controller: _diaChiHanTuCtrl,
                      decoration: const InputDecoration(labelText: 'Địa chỉ chữ Hán', prefixIcon: Icon(Icons.home)),
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      controller: _mucDichHanTuCtrl,
                      decoration: const InputDecoration(labelText: 'Mục đích chữ Hán', prefixIcon: Icon(Icons.flag)),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
        const SizedBox(height: 28),
        if (!isDesktop) ...[
          SizedBox(
            width: double.infinity,
            height: settings.minButtonHeight,
            child: ElevatedButton.icon(
              onPressed: _generateSo,
              icon: const Icon(Icons.picture_as_pdf_rounded),
              label: Text(
                isThayCung ? l10n.petitionActionPreviewThayCung : l10n.petitionActionPreview,
                style: TextStyle(
                  fontSize: 16 * settings.effectiveTextScale,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
              ),
            ),
          ),
          const SizedBox(height: 14),
        ],
        Text(
          _selectedTemplate.huongDanSuDung,
          style: TextStyle(
            fontSize: 13 * settings.effectiveTextScale,
            fontStyle: FontStyle.italic,
            color: AppColors.textMedium,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 24),
      ],
    );
  }

  ThongTinGiaChu get _currentGiaChu {
    final muc = _mucDichCtrl.text.trim().isEmpty
        ? AppConstants.mucDichCung.first
        : _mucDichCtrl.text.trim();

    final provider = context.read<KhachHangProvider>();

    final hoTenHan = _tuyChinhHanTu ? _hoTenHanTuCtrl.text.trim() : null;
    final diaChiHan = _tuyChinhHanTu ? _diaChiHanTuCtrl.text.trim() : null;
    final mucDichHan = _tuyChinhHanTu ? _mucDichHanTuCtrl.text.trim() : null;

    if (_selectedThanhVienIds.isNotEmpty && _selectedKhachHang != null) {
      final selectedMembersList = provider.thanhVienList
          .where((tv) => tv.id != null && _selectedThanhVienIds.contains(tv.id))
          .toList();

      final selectedMembersNames = selectedMembersList
          .map((tv) => '${tv.hoTen} (${tv.quanHe})')
          .join(', ');

      return ThongTinGiaChu(
        hoTen: _hoTenCtrl.text.trim(),
        namSinh: _namSinhCtrl.text.trim(),
        diaChi: _diaChiCtrl.text.trim(),
        mucDich: muc,
        ngayLamLe: _ngayLamLe,
        tenNguoiDuocCung: selectedMembersNames.isNotEmpty ? selectedMembersNames : null,
        thanhViens: selectedMembersList,
        khachHang: _selectedKhachHang,
        hoTenHanTuOverride: hoTenHan,
        diaChiHanTuOverride: diaChiHan,
        mucDichHanTuOverride: mucDichHan,
      );
    } else {
      return ThongTinGiaChu(
        hoTen: _hoTenCtrl.text.trim(),
        namSinh: _namSinhCtrl.text.trim(),
        diaChi: _diaChiCtrl.text.trim(),
        mucDich: muc,
        ngayLamLe: _ngayLamLe,
        tenNguoiDuocCung:
            _tenNguoiCtrl.text.trim().isEmpty ? null : _tenNguoiCtrl.text.trim(),
        khachHang: _selectedKhachHang,
        hoTenHanTuOverride: hoTenHan,
        diaChiHanTuOverride: diaChiHan,
        mucDichHanTuOverride: mucDichHan,
      );
    }
  }

  void _showLunarDatePicker(BuildContext context, SettingsProvider settings, AppLocalizations l10n) {
    DateTime tempDate = _ngayLamLe;
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            final info = LunarCalendarUtil.getLunarInfo(tempDate);
            final firstDayOfMonth = DateTime(tempDate.year, tempDate.month, 1);
            int weekday = firstDayOfMonth.weekday;
            int daysBefore = weekday - 1;
            final start = firstDayOfMonth.subtract(Duration(days: daysBefore));
            final days = List.generate(42, (index) => start.add(Duration(days: index)));

            return AlertDialog(
              backgroundColor: AppColors.surface,
              title: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(Icons.chevron_left_rounded),
                    onPressed: () {
                      setDialogState(() {
                        tempDate = DateTime(tempDate.year, tempDate.month - 1, 1);
                      });
                    },
                  ),
                  Text(
                    '${l10n.monthShort} ${tempDate.month}/${tempDate.year}',
                    style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.primaryDark),
                  ),
                  IconButton(
                    icon: const Icon(Icons.chevron_right_rounded),
                    onPressed: () {
                      setDialogState(() {
                        tempDate = DateTime(tempDate.year, tempDate.month + 1, 1);
                      });
                    },
                  ),
                ],
              ),
              content: SizedBox(
                width: 320,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '${l10n.calendarTitle}: ${LunarCalendarUtil.formatLunarDate(info)}',
                        style: const TextStyle(fontSize: 12, fontStyle: FontStyle.italic, color: AppColors.textMedium),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      LunarMonthGrid(
                        selectedDate: tempDate,
                        selectedNhuCau: 'all', // Hiển thị ngày tốt hoàng đạo chung
                        days: days,
                        onDateSelected: (date) {
                          setDialogState(() {
                            tempDate = date;
                          });
                        },
                      ),
                    ],
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(l10n.petitionButtonHuy, style: const TextStyle(color: AppColors.textLight)),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
                  onPressed: () {
                    setState(() => _ngayLamLe = tempDate);
                    Navigator.pop(context);
                  },
                  child: Text(l10n.petitionButtonChon, style: const TextStyle(color: Colors.white)),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Widget _sectionTitle(String title, SettingsProvider settings) => Text(
        title,
        style: TextStyle(
          fontSize: 17 * settings.effectiveTextScale,
          fontWeight: FontWeight.bold,
          color: AppColors.primary,
        ),
      );

  void _fillFromKhachHang(KhachHang kh) {
    _hoTenCtrl.text = kh.hoTenChu;
    if ((kh.tuoi ?? '').trim().isNotEmpty && (kh.namSinhChu ?? '').trim().isNotEmpty) {
      _namSinhCtrl.text = '${kh.tuoi} (${kh.namSinhChu})';
    } else {
      _namSinhCtrl.text = (kh.tuoi ?? kh.namSinhChu ?? '').trim();
    }
    _diaChiCtrl.text = kh.diaChi;
  }

  void _generateSo() {
    if (!_formKey.currentState!.validate()) {
      errorFeedback(message: 'Vui lòng điền đầy đủ và kiểm tra lại thông tin sớ');
      return;
    }
    tapFeedback();
    context.push(
      '/so-preview',
      extra: {
        'template': _selectedTemplate,
        'giaChu': _currentGiaChu,
      },
    );
  }
}
