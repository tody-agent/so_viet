import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/lunar_calendar.dart';
import '../../core/utils/van_khan_parser.dart';
import '../../data/datasources/so_templates_data.dart';
import '../../data/models/khach_hang.dart';
import '../../data/models/van_khan.dart';
import '../providers/khach_hang_provider.dart';
import '../providers/lich_am_provider.dart';
import '../providers/settings_provider.dart';

import '../../l10n/app_localizations.dart';
import 'teleprompter_screen.dart';

class VanKhanDetailScreen extends StatefulWidget {
  final VanKhan vanKhan;
  const VanKhanDetailScreen({super.key, required this.vanKhan});

  @override
  State<VanKhanDetailScreen> createState() => _VanKhanDetailScreenState();
}

class _VanKhanDetailScreenState extends State<VanKhanDetailScreen> {
  KhachHang? _selectedGiaChu;
  final Set<int> _selectedMemberIds = {};
  bool _isSelectorExpanded = false;

  @override
  void initState() {
    super.initState();
    // Load all KhachHang on init
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final khachProvider = context.read<KhachHangProvider>();
      await khachProvider.loadAll();
      if (!mounted) return;
      
      final settings = context.read<SettingsProvider>();
      if (!settings.isThayCung && khachProvider.list.isNotEmpty) {
        // Auto-select first profile for normal users (Gia đình mode)
        final firstKh = khachProvider.list.first;
        setState(() {
          _selectedGiaChu = firstKh;
        });
        await khachProvider.selectKhach(firstKh);
        if (!mounted) return;
        setState(() {
          for (final tv in khachProvider.thanhVienList) {
            if (tv.conSong && tv.id != null) {
              _selectedMemberIds.add(tv.id!);
            }
          }
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();
    final khachHangProvider = context.watch<KhachHangProvider>();
    final lunarInfo = context.watch<LichAmProvider>().currentLunarInfo;
    final l10n = AppLocalizations.of(context)!;
    final isVi = l10n.localeName == 'vi';

    // Parse content dynamically
    final parsedContent = VanKhanParser.parse(
      rawContent: widget.vanKhan.noiDung,
      khachHang: _selectedGiaChu,
      selectedMembers: _selectedGiaChu == null
          ? []
          : khachHangProvider.thanhVienList
              .where((tv) => _selectedMemberIds.contains(tv.id))
              .toList(),
      lunarInfo: lunarInfo,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(isVi ? 'Văn khấn' : 'Liturgy'),
        actions: [
          IconButton(
            icon: const Icon(Icons.chrome_reader_mode_rounded),
            tooltip: isVi ? 'Đọc khấn & Nhắc chữ' : 'Read & Teleprompter',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => TeleprompterScreen(
                    title: widget.vanKhan.tenBai,
                    lines: _buildSpeakLines(parsedContent),
                  ),
                ),
              );
            },
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert),
            tooltip: isVi ? 'Thao tác khác' : 'Other options',
            onSelected: (value) {
              if (value == 'fontSize') {
                _showFontSize(context, settings);
              } else if (value == 'share') {
                Share.share('${widget.vanKhan.tenBai}\n\n$parsedContent');
              } else if (value == 'copy') {
                Clipboard.setData(ClipboardData(text: parsedContent));
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(isVi ? 'Đã sao chép văn khấn' : 'Liturgy copied')),
                );
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'fontSize',
                child: Row(
                  children: [
                    Icon(Icons.text_fields, size: settings.iconSize * 0.8),
                    const SizedBox(width: 8),
                    Text(isVi ? 'Cỡ chữ' : 'Text size'),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'copy',
                child: Row(
                  children: [
                    Icon(Icons.copy, size: settings.iconSize * 0.8),
                    const SizedBox(width: 8),
                    Text(isVi ? 'Sao chép' : 'Copy'),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'share',
                child: Row(
                  children: [
                    Icon(Icons.share, size: settings.iconSize * 0.8),
                    const SizedBox(width: 8),
                    Text(isVi ? 'Chia sẻ' : 'Share'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(settings.defaultPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.vanKhan.tenBai,
              style: TextStyle(
                fontSize: 22 * settings.effectiveTextScale,
                fontWeight: FontWeight.bold,
                color: AppColors.getPrimary(context),
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: widget.vanKhan.dipDung
                  .map(
                    (d) => Chip(
                      label: Text(
                        d,
                        style: TextStyle(fontSize: 11 * settings.effectiveTextScale),
                      ),
                      backgroundColor: AppColors.getSecondary(context).withOpacity(0.2),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 12),
            
            // --- HỘP CHỌN TÍN CHỦ ---
            _buildTinchuSelectorCard(khachHangProvider, settings),
            const SizedBox(height: 12),

            if (settings.voiceEnabled)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.success.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  isVi
                      ? 'Bạn có thể bấm nút loa ở góc trên để nghe đọc toàn bộ bài văn khấn bằng giọng nói của hệ điều hành.'
                      : 'You can press the speaker icon to listen to the liturgy read by the OS text-to-speech engine.',
                  style: const TextStyle(height: 1.5),
                ),
              ),
            const Divider(height: 28),
            _sectionTitle(isVi ? '🍎 Lễ vật' : '🍎 Offerings', settings),
            ...widget.vanKhan.leVat.map(
              (e) => Padding(
                padding: const EdgeInsets.only(left: 8, bottom: 6),
                child: Text('• $e', style: TextStyle(fontSize: 15 * settings.effectiveTextScale)),
              ),
            ),
            const SizedBox(height: 20),
            _sectionTitle(isVi ? '📜 Văn khấn' : '📜 Liturgy Text', settings),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.getPaperDark(context),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppColors.getSecondary(context).withOpacity(0.5),
                  width: 2,
                ),
              ),
              child: SelectableText(
                parsedContent,
                style: TextStyle(
                  fontSize: 15 * settings.effectiveTextScale,
                  height: 1.8,
                  color: AppColors.getTextDark(context),
                ),
              ),
            ),
            const SizedBox(height: 20),
            _sectionTitle(isVi ? '📖 Hướng dẫn đọc' : '📖 Recitation Guide', settings),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.info.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                widget.vanKhan.huongDanDoc,
                style: TextStyle(fontSize: 14 * settings.effectiveTextScale, height: 1.6),
              ),
            ),
            const SizedBox(height: 20),
            _sectionTitle(isVi ? '⚠️ Kiêng kỵ' : '⚠️ Taboos & Prohibitions', settings),
            ...widget.vanKhan.kiengKy.map(
              (e) => Padding(
                padding: const EdgeInsets.only(left: 8, bottom: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('❌ ', style: TextStyle(fontSize: 14)),
                    Expanded(
                      child: Text(
                        e,
                        style: TextStyle(fontSize: 14 * settings.effectiveTextScale, height: 1.5),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(10),
              color: AppColors.getSurfaceVariant(context),
              child: Row(
                children: [
                  Icon(Icons.menu_book_rounded, size: 18, color: AppColors.getTextMedium(context)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      '${isVi ? "Nguồn" : "Source"}: ${widget.vanKhan.nguonThamKhao}',
                      style: TextStyle(
                        fontSize: 12 * settings.effectiveTextScale,
                        fontStyle: FontStyle.italic,
                        color: AppColors.getTextMedium(context),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            // --- LIÊN KẾT CHÉO SỚ & LỊCH ---
            ...() {
              // Tìm các nhu cầu liên kết
              var relatedNhuCaus = LunarCalendarUtil.nhuCauViecList.where(
                (nc) => nc.vanKhanIds.contains(widget.vanKhan.id),
              ).toList();

              // Nếu không khớp trực tiếp nhu cầu nào, tự động ánh xạ thông qua phân loại
              if (relatedNhuCaus.isEmpty) {
                if (widget.vanKhan.phanLoai == 'gia_tien' || widget.vanKhan.phanLoai == 'tho_cong') {
                  relatedNhuCaus = [LunarCalendarUtil.nhuCauViecList.firstWhere((nc) => nc.key == 'te_tu')];
                } else if (widget.vanKhan.phanLoai == 'than_tai') {
                  // Link Thần Tài
                  final nc = LunarCalendarUtil.nhuCauViecList.firstWhere((nc) => nc.key == 'te_tu');
                  relatedNhuCaus = [nc];
                }
              }

              final relatedTemplates = SoTemplatesData.all.where(
                (t) => relatedNhuCaus.any((nc) => nc.soTemplateIds.contains(t.id)),
              ).toList();

              return relatedNhuCaus.map((nc) {
                final ncName = isVi ? nc.ten : (nc.key == 'te_tu' ? 'Worship & Memorial' : nc.ten);
                return Padding(
                  padding: const EdgeInsets.only(top: 20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _sectionTitle(isVi ? '🔗 Liên kết nghi lễ: $ncName' : '🔗 Ritual Link: $ncName', settings),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          if (relatedTemplates.isNotEmpty)
                            Expanded(
                              child: ElevatedButton.icon(
                                icon: const Icon(Icons.edit_note_rounded, size: 20),
                                label: Text(isVi ? 'Tạo sớ dâng lễ' : 'Create Petition'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.getSecondary(context),
                                  foregroundColor: AppColors.getPrimary(context),
                                  elevation: 1,
                                  padding: const EdgeInsets.symmetric(vertical: 12),
                                ),
                                onPressed: () {
                                  final template = relatedTemplates.first;
                                  final lichAm = context.read<LichAmProvider>();
                                  lichAm.prefillSo(template.id, DateTime.now());
                                  if (Navigator.of(context).canPop()) {
                                    Navigator.of(context).pop();
                                  }
                                },
                              ),
                            ),
                          if (relatedTemplates.isNotEmpty) const SizedBox(width: 8),
                          Expanded(
                            child: OutlinedButton.icon(
                              icon: const Icon(Icons.calendar_month_rounded, size: 20),
                              label: Text(isVi ? 'Xem ngày tốt' : 'Auspicious Days'),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: AppColors.getPrimary(context),
                                side: BorderSide(color: AppColors.getPrimary(context)),
                                padding: const EdgeInsets.symmetric(vertical: 12),
                              ),
                              onPressed: () {
                                final lichAm = context.read<LichAmProvider>();
                                lichAm.setSelectedNhuCau(nc.key);
                                lichAm.setTabIndex(3); // Tab Lịch âm
                                if (Navigator.of(context).canPop()) {
                                  Navigator.of(context).pop();
                                }
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              });
            }(),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  String _getLocalizedRelation(String rel, AppLocalizations l10n) {
    final isVi = l10n.localeName == 'vi';
    switch (rel) {
      case 'Chủ hộ': return isVi ? 'Chủ hộ' : 'Head of Household';
      case 'Chồng': return isVi ? 'Chồng' : 'Husband';
      case 'Vợ': return isVi ? 'Vợ' : 'Wife';
      case 'Con trai': return isVi ? 'Con trai' : 'Son';
      case 'Con gái': return isVi ? 'Con gái' : 'Daughter';
      case 'Cha': return isVi ? 'Cha' : 'Father';
      case 'Mẹ': return isVi ? 'Mẹ' : 'Mother';
      case 'Cha vợ / Cha chồng': return isVi ? 'Cha vợ / Cha chồng' : 'Father-in-law';
      case 'Mẹ vợ / Mẹ chồng': return isVi ? 'Mẹ vợ / Mẹ chồng' : 'Mother-in-law';
      case 'Anh trai': return isVi ? 'Anh trai' : 'Older Brother';
      case 'Chị gái': return isVi ? 'Chị gái' : 'Older Sister';
      case 'Em trai': return isVi ? 'Em trai' : 'Younger Brother';
      case 'Em gái': return isVi ? 'Em gái' : 'Younger Sister';
      case 'Cháu nội': return isVi ? 'Cháu nội' : 'Paternal Grandchild';
      case 'Cháu ngoại': return isVi ? 'Cháu ngoại' : 'Maternal Grandchild';
      case 'Ông nội': return l10n.relationOngNoi;
      case 'Bà nội': return l10n.relationBaNoi;
      case 'Ông ngoại': return l10n.relationOngNgoai;
      case 'Bà ngoại': return l10n.relationBaNgoai;
      case 'Cụ ông': return isVi ? 'Cụ ông' : 'Great-grandfather';
      case 'Cụ bà': return isVi ? 'Cụ bà' : 'Great-grandmother';
      case 'Cha (đã mất)': return isVi ? 'Cha (đã mất)' : 'Father (deceased)';
      case 'Mẹ (đã mất)': return isVi ? 'Mẹ (đã mất)' : 'Mother (deceased)';
      case 'Anh chị (đã mất)': return isVi ? 'Anh chị (đã mất)' : 'Sibling (deceased)';
      case 'Tổ tiên': return isVi ? 'Tổ tiên' : 'Ancestors';
      default: return isVi ? 'Khác' : 'Other';
    }
  }

  Widget _buildTinchuSelectorCard(KhachHangProvider provider, SettingsProvider settings) {
    final l10n = AppLocalizations.of(context)!;
    final isVi = l10n.localeName == 'vi';

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: AppColors.getSecondary(context).withOpacity(0.5)),
      ),
      color: AppColors.getSecondary(context).withOpacity(0.05),
      child: Column(
        children: [
          ListTile(
            leading: Icon(Icons.edit_note_rounded, color: AppColors.getPrimary(context), size: 28),
            title: Text(
              _selectedGiaChu != null
                  ? '${isVi ? "Tín chủ" : "Devotee"}: ${_selectedGiaChu!.hoTenChu}'
                  : (isVi ? '✍️ Điền thông tin tín chủ' : '✍️ Fill devotee profile'),
              style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.getPrimary(context)),
            ),
            subtitle: Text(
              _selectedGiaChu != null
                  ? '${isVi ? "Địa chỉ" : "Address"}: ${_selectedGiaChu!.diaChi}'
                  : (isVi
                      ? 'Bấm để điền tên, địa chỉ, ngày tháng tự động vào bài khấn.'
                      : 'Tap to autofill name, address, and date into the liturgy text.'),
              style: TextStyle(fontSize: 12 * settings.effectiveTextScale, color: AppColors.getTextMedium(context)),
            ),
            trailing: Icon(_isSelectorExpanded ? Icons.expand_less : Icons.expand_more),
            onTap: () {
              setState(() => _isSelectorExpanded = !_isSelectorExpanded);
            },
          ),
          if (_isSelectorExpanded) ...[
            const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (provider.list.isEmpty) ...[
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.warning.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        isVi
                            ? 'Chưa có tín chủ trong danh sách. Vui lòng thêm tín chủ/thành viên ở tab ${settings.isThayCung ? "Tín chủ" : "Gia đình"} để sử dụng.'
                            : 'No devotees in list. Please add a devotee profile in the ${settings.isThayCung ? "Devotees" : "Family"} tab to use this feature.',
                        style: TextStyle(fontSize: 13 * settings.effectiveTextScale, height: 1.4),
                      ),
                    ),
                  ] else ...[
                    DropdownButtonFormField<KhachHang?>(
                      value: _selectedGiaChu,
                      isExpanded: true,
                      decoration: InputDecoration(
                        labelText: isVi ? 'Chọn tín chủ' : 'Select devotee',
                        prefixIcon: const Icon(Icons.people_alt_rounded),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      ),
                      items: [
                        DropdownMenuItem<KhachHang?>(
                          value: null,
                          child: Text(isVi ? 'Khấn mẫu (chưa điền tên)' : 'Sample Liturgy (unfilled)'),
                        ),
                        ...provider.list.map(
                          (kh) => DropdownMenuItem<KhachHang?>(
                            value: kh,
                            child: Text(
                              '${kh.hoTenChu} (${kh.tuoi ?? kh.namSinhChu ?? ''}) - ${kh.diaChi}',
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(fontSize: 14 * settings.effectiveTextScale),
                            ),
                          ),
                        ),
                      ],
                      onChanged: (kh) async {
                        setState(() {
                          _selectedGiaChu = kh;
                          _selectedMemberIds.clear();
                        });
                        if (kh != null) {
                          await provider.selectKhach(kh);
                          if (!mounted) return;
                          setState(() {
                            // Select all living members by default
                            for (final tv in provider.thanhVienList) {
                              if (tv.conSong && tv.id != null) {
                                _selectedMemberIds.add(tv.id!);
                              }
                            }
                          });
                        }
                      },
                    ),
                    if (_selectedGiaChu != null && provider.thanhVienList.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            isVi ? '👨‍👩‍👧 Chọn thành viên cùng khấn:' : '👨‍👩‍👧 Select family members praying together:',
                            style: TextStyle(
                              fontSize: 13 * settings.effectiveTextScale,
                              fontWeight: FontWeight.w600,
                              color: AppColors.getPrimary(context),
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              setState(() {
                                if (_selectedMemberIds.length == provider.thanhVienList.length) {
                                  _selectedMemberIds.clear();
                                } else {
                                  for (final tv in provider.thanhVienList) {
                                    if (tv.id != null) _selectedMemberIds.add(tv.id!);
                                  }
                                }
                              });
                            },
                            child: Text(
                              _selectedMemberIds.length == provider.thanhVienList.length
                                  ? (isVi ? 'Bỏ chọn hết' : 'Deselect all')
                                  : (isVi ? 'Chọn hết' : 'Select all'),
                              style: const TextStyle(fontSize: 12),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Wrap(
                        spacing: 8,
                        runSpacing: 6,
                        children: provider.thanhVienList.map((tv) {
                          final isSelected = tv.id != null && _selectedMemberIds.contains(tv.id);
                          return FilterChip(
                            selected: isSelected,
                            label: Text(
                              '${tv.hoTen} (${_getLocalizedRelation(tv.quanHe, l10n)})',
                              style: TextStyle(fontSize: 13 * settings.effectiveTextScale),
                            ),
                            avatar: Icon(
                              tv.conSong ? Icons.person : Icons.spa,
                              size: 16,
                              color: tv.conSong ? AppColors.success : AppColors.getTextMedium(context),
                            ),
                            selectedColor: AppColors.getPrimary(context).withOpacity(0.15),
                            checkmarkColor: AppColors.getPrimary(context),
                            onSelected: (selected) {
                              if (tv.id == null) return;
                              setState(() {
                                if (selected) {
                                  _selectedMemberIds.add(tv.id!);
                                } else {
                                  _selectedMemberIds.remove(tv.id!);
                                }
                              });
                            },
                          );
                        }).toList(),
                      ),
                    ],
                  ],
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  List<String> _buildSpeakLines(String parsedContent) {
    final lines = <String>[];
    lines.add('Bài khấn: ${widget.vanKhan.tenBai}');
    if (widget.vanKhan.leVat.isNotEmpty) {
      lines.add('Lễ vật gồm: ${widget.vanKhan.leVat.join(", ")}');
    }
    lines.add('--- LÒNG VĂN KHẤN ---');
    lines.addAll(
      parsedContent
          .split('\n')
          .map((l) => l.trim())
          .where((l) => l.isNotEmpty)
    );
    if (widget.vanKhan.huongDanDoc.isNotEmpty) {
      lines.add('--- HƯỚNG DẪN ĐỌC ---');
      lines.add(widget.vanKhan.huongDanDoc);
    }
    return lines;
  }

  Widget _sectionTitle(String text, SettingsProvider settings) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 16 * settings.effectiveTextScale,
            fontWeight: FontWeight.bold,
            color: AppColors.getPrimary(context),
          ),
        ),
      );

  void _showFontSize(BuildContext context, SettingsProvider settings) {
    final l10n = AppLocalizations.of(context)!;
    showModalBottomSheet(
      context: context,
      builder: (_) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              l10n.localeName == 'vi' ? 'Cỡ chữ' : 'Text size',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            StatefulBuilder(
              builder: (context, setState) => Slider(
                value: settings.textScale,
                min: 0.8,
                max: 1.6,
                divisions: 8,
                label: '${(settings.textScale * 100).toInt()}%',
                onChanged: (v) {
                  settings.setTextScale(v);
                  setState(() {});
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
