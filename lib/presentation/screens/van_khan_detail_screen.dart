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
import 'package:go_router/go_router.dart';
import '../../data/datasources/nghi_le_data.dart';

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

    return Scaffold(
      appBar: AppBar(
        title: Text(isVi ? 'Văn khấn' : 'Liturgy'),
        actions: [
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
              } else if (value == 'xem_ngay_tot') {
                final lichAm = context.read<LichAmProvider>();
                if (relatedNhuCaus.isNotEmpty) {
                  lichAm.setSelectedNhuCau(relatedNhuCaus.first.key);
                }
                lichAm.setTabIndex(3); // Tab Lịch âm
                if (Navigator.of(context).canPop()) {
                  Navigator.of(context).pop();
                }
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
                value: 'xem_ngay_tot',
                child: Row(
                  children: [
                    Icon(Icons.calendar_month_rounded, size: settings.iconSize * 0.8),
                    const SizedBox(width: 8),
                    Text(isVi ? 'Xem ngày tốt' : 'Auspicious Days'),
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
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          border: Border(
            top: BorderSide(
              color: AppColors.getSecondary(context).withOpacity(0.3),
              width: 1,
            ),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              offset: const Offset(0, -2),
              blurRadius: 4,
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.chrome_reader_mode_rounded, size: 20),
                    label: Text(isVi ? 'Khấn' : 'Pray'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.getPrimary(context),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => TeleprompterScreen(
                            vanKhan: widget.vanKhan,
                            initialSelectedGiaChu: _selectedGiaChu,
                            initialSelectedMemberIds: _selectedMemberIds,
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    icon: const Icon(Icons.edit_note_rounded, size: 20),
                    label: Text(isVi ? 'Viết sớ' : 'Create Petition'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: relatedTemplates.isNotEmpty ? AppColors.getPrimary(context) : AppColors.getTextMedium(context),
                      side: BorderSide(color: relatedTemplates.isNotEmpty ? AppColors.getPrimary(context) : AppColors.getTextMedium(context).withOpacity(0.5)),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    onPressed: relatedTemplates.isNotEmpty
                        ? () {
                            final template = relatedTemplates.first;
                            final lichAm = context.read<LichAmProvider>();
                            lichAm.prefillSo(template.id, DateTime.now());
                            if (Navigator.of(context).canPop()) {
                              Navigator.of(context).pop();
                            }
                          }
                        : null,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(settings.defaultPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.getPrimary(context), AppColors.getPrimary(context).withOpacity(0.85)],
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.vanKhan.tenBai,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20 * settings.effectiveTextScale,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    widget.vanKhan.dipDung.join(', '),
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.9),
                      fontSize: 14 * settings.effectiveTextScale,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            
            // --- HỘP CHỌN GIA CHỦ ---
            _buildGiaChuSelectorCard(khachHangProvider, settings),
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
            _section(isVi ? '🍎 Lễ vật' : '🍎 Offerings', widget.vanKhan.leVat, settings),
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
            _section(isVi ? '⚠️ Kiêng kỵ' : '⚠️ Taboos & Prohibitions', widget.vanKhan.kiengKy, settings, color: AppColors.error),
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
            // --- NGHI LỄ LIÊN QUAN ---
            Builder(
              builder: (context) {
                final matchingNhuCau = LunarCalendarUtil.nhuCauViecList.firstWhere(
                  (nc) => nc.vanKhanIds.contains(widget.vanKhan.id),
                  orElse: () => LunarCalendarUtil.nhuCauViecList.first,
                );
                final relatedNghiLes = NghiLeData.all.where(
                  (nl) => matchingNhuCau.soTemplateIds.contains(nl.soTemplateId),
                ).toList();

                if (relatedNghiLes.isEmpty) {
                  return const SizedBox();
                }

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Divider(height: 32),
                    Text(
                      isVi ? '🏯 Hướng dẫn Nghi lễ liên quan' : '🏯 Related Ritual Guides',
                      style: TextStyle(
                        fontSize: 16 * settings.effectiveTextScale,
                        fontWeight: FontWeight.bold,
                        color: AppColors.getPrimary(context),
                      ),
                    ),
                    const SizedBox(height: 10),
                    ...relatedNghiLes.map((nl) {
                      return Card(
                        margin: const EdgeInsets.only(bottom: 8),
                        child: ListTile(
                          leading: const CircleAvatar(
                            backgroundColor: AppColors.secondary,
                            foregroundColor: Colors.white,
                            child: Text('🏯', style: TextStyle(fontSize: 18)),
                          ),
                          title: Text(nl.tenNghiLe, style: const TextStyle(fontWeight: FontWeight.w600)),
                          subtitle: Text(nl.dipCung, maxLines: 1, overflow: TextOverflow.ellipsis),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () {
                            context.push('/nghi-le-detail', extra: nl);
                          },
                        ),
                      );
                    }).toList(),
                  ],
                );
              },
            ),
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

  Widget _buildGiaChuSelectorCard(KhachHangProvider provider, SettingsProvider settings) {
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
                  ? '${isVi ? "Gia chủ" : "Devotee"}: ${_selectedGiaChu!.hoTenChu}'
                  : (isVi ? '✍️ Điền thông tin gia chủ' : '✍️ Fill devotee profile'),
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
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            isVi
                                ? 'Chưa có gia chủ trong danh sách. Vui lòng thêm gia chủ/thành viên ở tab ${settings.isThayCung ? "Gia chủ" : "Gia đình"} để sử dụng.'
                                : 'No devotees in list. Please add a devotee profile in the ${settings.isThayCung ? "Devotees" : "Family"} tab to use this feature.',
                            style: TextStyle(fontSize: 13 * settings.effectiveTextScale, height: 1.4),
                          ),
                          const SizedBox(height: 12),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              onPressed: () {
                                _showQuickCreateGiaChu(context, provider, settings);
                              },
                              icon: const Icon(Icons.add_rounded),
                              label: Text(isVi ? 'Tạo nhanh gia chủ' : 'Quick Create Devotee'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.getPrimary(context),
                                foregroundColor: Colors.white,
                                elevation: 0,
                                padding: const EdgeInsets.symmetric(vertical: 12),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ] else ...[
                    DropdownButtonFormField<KhachHang?>(
                      value: _selectedGiaChu,
                      isExpanded: true,
                      decoration: InputDecoration(
                        labelText: isVi ? 'Chọn gia chủ' : 'Select devotee',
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

  void _showQuickCreateGiaChu(BuildContext context, KhachHangProvider provider, SettingsProvider settings) {
    final l10n = AppLocalizations.of(context)!;
    final isVi = l10n.localeName == 'vi';

    final formKey = GlobalKey<FormState>();
    final hoTenCtrl = TextEditingController();
    final diaChiCtrl = TextEditingController();
    final namSinhCtrl = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (bctx) {
        return Container(
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
          ),
          padding: EdgeInsets.only(
            top: 20,
            left: 20,
            right: 20,
            bottom: MediaQuery.of(bctx).viewInsets.bottom + 20,
          ),
          child: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        isVi ? 'Tạo nhanh gia chủ' : 'Quick Create Devotee',
                        style: TextStyle(
                          fontSize: 18 * settings.effectiveTextScale,
                          fontWeight: FontWeight.bold,
                          color: AppColors.getPrimary(context),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close_rounded),
                        onPressed: () => Navigator.pop(bctx),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: hoTenCtrl,
                    autofocus: true,
                    textCapitalization: TextCapitalization.words,
                    decoration: InputDecoration(
                      labelText: isVi ? 'Họ và tên gia chủ' : 'Devotee Full Name',
                      hintText: isVi ? 'VD: Nguyễn Văn A' : 'e.g. John Doe',
                      prefixIcon: const Icon(Icons.person_rounded),
                    ),
                    validator: (val) {
                      if (val == null || val.trim().isEmpty) {
                        return isVi ? 'Vui lòng nhập họ tên' : 'Please enter full name';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: diaChiCtrl,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: InputDecoration(
                      labelText: isVi ? 'Địa chỉ' : 'Address',
                      hintText: isVi ? 'VD: Thôn 1, xã A, huyện B, tỉnh C' : 'e.g. City, State, Country',
                      prefixIcon: const Icon(Icons.location_on_rounded),
                    ),
                    validator: (val) {
                      if (val == null || val.trim().isEmpty) {
                        return isVi ? 'Vui lòng nhập địa chỉ' : 'Please enter address';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: namSinhCtrl,
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(4),
                    ],
                    decoration: InputDecoration(
                      labelText: isVi ? 'Năm sinh (tùy chọn)' : 'Year of Birth (optional)',
                      hintText: 'VD: 1990',
                      prefixIcon: const Icon(Icons.calendar_today_rounded),
                    ),
                    validator: (val) {
                      if (val != null && val.isNotEmpty) {
                        final y = int.tryParse(val);
                        if (y == null || y < 1900 || y > 2100) {
                          return isVi ? 'Năm sinh không hợp lệ (1900-2100)' : 'Invalid year (1900-2100)';
                        }
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Navigator.pop(bctx),
                          child: Text(l10n.btnCancel),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () async {
                            if (!formKey.currentState!.validate()) return;
                            
                            final hoTen = hoTenCtrl.text.trim();
                            final diaChi = diaChiCtrl.text.trim();
                            final namSinhStr = namSinhCtrl.text.trim();
                            
                            String? tuoi;
                            if (namSinhStr.isNotEmpty) {
                              final year = int.tryParse(namSinhStr);
                              if (year != null) {
                                tuoi = LunarCalendarUtil.getCanChiYear(year);
                              }
                            }
                            
                            final kh = KhachHang(
                              hoTenChu: hoTen,
                              diaChi: diaChi,
                              namSinhChu: namSinhStr.isEmpty ? null : namSinhStr,
                              tuoi: tuoi,
                            );
                            
                            final newKh = await provider.add(kh);
                            
                            // Auto select the new devotee
                            setState(() {
                              _selectedGiaChu = newKh;
                              _selectedMemberIds.clear();
                              _isSelectorExpanded = true;
                            });
                            
                            if (bctx.mounted) {
                              Navigator.pop(bctx);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    isVi
                                        ? '✅ Đã thêm và chọn gia chủ "$hoTen"'
                                        : '✅ Devotee "$hoTen" added and selected',
                                  ),
                                ),
                              );
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.getPrimary(context),
                            foregroundColor: Colors.white,
                          ),
                          child: Text(isVi ? 'Lưu' : 'Save'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }


  Widget _section(
    String title,
    List<String> items,
    SettingsProvider settings, {
    Color? color,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle(title, settings),
        ...items.map(
          (e) => Padding(
            padding: const EdgeInsets.only(left: 8, bottom: 4),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '• ',
                  style: TextStyle(
                    color: color ?? AppColors.getPrimary(context),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Expanded(
                  child: Text(
                    e,
                    style: TextStyle(
                      fontSize: 14 * settings.effectiveTextScale,
                      height: 1.5,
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
