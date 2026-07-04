import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../data/datasources/so_templates_data.dart';
import '../../../data/datasources/van_khan_data.dart';
import '../../../data/models/khach_hang.dart';
import '../../../data/models/so_template.dart';
import '../../../data/models/lich_cung.dart';
import '../../../core/utils/lunar_calendar.dart';
import '../../../l10n/app_localizations.dart';
import '../../providers/khach_hang_provider.dart';
import '../../providers/settings_provider.dart';
import '../../providers/lich_cung_provider.dart';
import '../so_preview_screen.dart';
import 'khach_hang_edit_screen.dart';
import 'thanh_vien_edit_dialog.dart';

class KhachHangDetailScreen extends StatefulWidget {
  final KhachHang khachHang;
  const KhachHangDetailScreen({super.key, required this.khachHang});
  @override
  State<KhachHangDetailScreen> createState() => _KhachHangDetailScreenState();
}

class _KhachHangDetailScreenState extends State<KhachHangDetailScreen> {
  final Set<int> _selectedThanhVienIds = {};

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<KhachHangProvider>().selectKhach(widget.khachHang);
      if (widget.khachHang.id != null) {
        context.read<LichCungProvider>().loadSchedulesForCustomer(widget.khachHang.id!);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<KhachHangProvider>();
    final settings = context.watch<SettingsProvider>();
    final kh = provider.selectedKhach ?? widget.khachHang;
    final tvList = provider.thanhVienList;
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(kh.hoTenChu),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => KhachHangEditScreen(khachHang: kh)),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.all(settings.defaultPadding),
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.primary, AppColors.primaryDark],
                begin: Alignment.topLeft, end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(kh.hoTenChu,
                        style: TextStyle(color: Colors.white, fontSize: 22 * settings.effectiveTextScale, fontWeight: FontWeight.bold)),
                    if (kh.dungTenTamLinh && kh.hoTenTamLinh != null && kh.hoTenTamLinh!.isNotEmpty)
                      Container(
                        margin: const EdgeInsets.only(left: 10),
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(color: Colors.amber.shade200, borderRadius: BorderRadius.circular(8)),
                        child: Text(l10n.labelSoName(kh.hoTenTamLinh!), style: const TextStyle(color: Colors.brown, fontSize: 12, fontWeight: FontWeight.bold)),
                      ),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    if (kh.tuoi != null && kh.tuoi!.isNotEmpty)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(color: AppColors.secondary, borderRadius: BorderRadius.circular(20)),
                        child: Text(l10n.labelAge('${kh.tuoi}${kh.namSinhChu != null ? " (${kh.namSinhChu})" : ""}'),
                            style: const TextStyle(color: AppColors.primaryDark, fontWeight: FontWeight.bold)),
                      ),
                    if (kh.isBanKhoan)
                      Container(
                        margin: const EdgeInsets.only(left: 8),
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(color: Colors.green.shade100, borderRadius: BorderRadius.circular(20)),
                        child: Text(l10n.labelBanKhoanPhapDanh(kh.phapDanhBanKhoan ?? ''),
                            style: TextStyle(color: Colors.green.shade800, fontWeight: FontWeight.bold)),
                      ),
                  ],
                ),
                const SizedBox(height: 12),
                _infoLine(Icons.home, kh.diaChi, settings),
                if (kh.dungDiaChiCauTruc)
                  _infoLine(Icons.map_outlined, l10n.labelFormattedAddress(kh.getFormattedAddress(isHanTu: false)), settings),
                if (kh.soDienThoai != null && kh.soDienThoai!.isNotEmpty)
                  _infoLine(Icons.phone, kh.soDienThoai!, settings),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                flex: 2,
                child: ElevatedButton.icon(
                  onPressed: () => _showQuickSoDialog(context, kh),
                  icon: const Icon(Icons.description, size: 22),
                  label: Text(
                    l10n.btnCreatePetitionForCustomer,
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                  ),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 1,
                child: OutlinedButton.icon(
                  onPressed: () {
                    context.push('/so-history', extra: kh.id);
                  },
                  icon: const Icon(Icons.history, size: 22),
                  label: const Text(
                    'Lịch sử',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                  ),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          _buildSchedulesSection(context, kh, settings),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(l10n.titleMembersCount(tvList.length.toString()),
                  style: TextStyle(fontSize: 16 * settings.effectiveTextScale, fontWeight: FontWeight.bold, color: AppColors.primaryDark)),
              Row(
                children: [
                  if (tvList.isNotEmpty)
                    TextButton(
                      onPressed: () {
                        setState(() {
                          if (_selectedThanhVienIds.length == tvList.length) {
                            _selectedThanhVienIds.clear();
                          } else {
                            for (final tv in tvList) {
                              if (tv.id != null) _selectedThanhVienIds.add(tv.id!);
                            }
                          }
                        });
                      },
                      child: Text(
                        _selectedThanhVienIds.length == tvList.length ? l10n.btnDeselect : l10n.btnSelectAll,
                        style: const TextStyle(fontSize: 13),
                      ),
                    ),
                  TextButton.icon(
                    icon: const Icon(Icons.add),
                    label: Text(l10n.btnAdd),
                    onPressed: () => showThanhVienBottomSheet(context, khachHangId: kh.id!),
                  ),
                ],
              ),
            ],
          ),
          // Batch sớ button
          if (_selectedThanhVienIds.isNotEmpty) ...[
            const SizedBox(height: 8),
            ElevatedButton.icon(
              onPressed: () => _showQuickBatchSoDialog(context, kh, tvList),
              icon: const Icon(Icons.description_outlined),
              label: Text(
                l10n.localeName == 'vi'
                    ? '📜 TẠO SỚ CHO ${_selectedThanhVienIds.length} THÀNH VIÊN ĐÃ CHỌN'
                    : '📜 CREATE PETITION FOR ${_selectedThanhVienIds.length} SELECTED MEMBERS',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.success,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          ],
          const SizedBox(height: 8),
          if (tvList.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(children: [
                  const Text('🪷', style: TextStyle(fontSize: 48)),
                  const SizedBox(height: 8),
                  Text(
                    l10n.localeName == 'vi' ? 'Chưa có thành viên' : 'No members found',
                    style: const TextStyle(fontSize: 16, color: AppColors.textMedium),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: () => showThanhVienBottomSheet(context, khachHangId: kh.id!),
                    icon: const Icon(Icons.add),
                    label: Text(l10n.localeName == 'vi' ? 'Thêm thành viên đầu tiên' : 'Add first member'),
                  ),
                ]),
              ),
            )
          else ...[
            ...tvList.where((tv) => tv.conSong).map((tv) => _thanhVienCard(tv, settings, alive: true, l10n: l10n)),
            if (tvList.any((tv) => !tv.conSong)) ...[
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.only(left: 4, bottom: 6),
                child: Text(
                  l10n.localeName == 'vi' ? '🕊️ Đã khuất' : '🕊️ Deceased',
                  style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.brown),
                ),
              ),
              ...tvList.where((tv) => !tv.conSong).map((tv) => _thanhVienCard(tv, settings, alive: false, l10n: l10n)),
            ],
          ],

          if (kh.ghiChu != null && kh.ghiChu!.isNotEmpty) ...[
            const SizedBox(height: 24),
            const Text('📝 GHI CHÚ',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.primaryDark)),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.secondary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppColors.secondary.withOpacity(0.4)),
              ),
              child: Text(kh.ghiChu!, style: TextStyle(fontSize: 15 * settings.effectiveTextScale)),
            ),
          ],
        ],
      ),
    );
  }

  Widget _infoLine(IconData icon, String text, SettingsProvider settings) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.white70, size: 18),
          const SizedBox(width: 8),
          Expanded(
            child: Text(text, style: TextStyle(color: Colors.white, fontSize: 14 * settings.effectiveTextScale)),
          ),
        ],
      ),
    );
  }

  String _getLocalizedRelation(String rel, AppLocalizations l10n) {
    switch (rel) {
      case 'Ông nội': return l10n.relationOngNoi;
      case 'Bà nội': return l10n.relationBaNoi;
      case 'Ông ngoại': return l10n.relationOngNgoai;
      case 'Bà ngoại': return l10n.relationBaNgoai;
      case 'Cha': return l10n.relationCha;
      case 'Mẹ': return l10n.relationMe;
      case 'Anh': return l10n.relationAnh;
      case 'Chị': return l10n.relationChi;
      case 'Em': return l10n.relationEm;
      case 'Bác': return l10n.relationBac;
      case 'Cô': return l10n.relationCo;
      case 'Chú': return l10n.relationChu;
      case 'Cụ': return l10n.relationCu;
      default: return l10n.relationKhac;
    }
  }

  Widget _thanhVienCard(ThanhVienGiaDinh tv, SettingsProvider settings, {required bool alive, required AppLocalizations l10n}) {
    final isSelected = tv.id != null && _selectedThanhVienIds.contains(tv.id);
    final relStr = _getLocalizedRelation(tv.quanHe, l10n);
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4),
      color: isSelected ? AppColors.primary.withOpacity(0.06) : null,
      child: ListTile(
        leading: GestureDetector(
          onTap: () {
            if (tv.id == null) return;
            setState(() {
              if (isSelected) {
                _selectedThanhVienIds.remove(tv.id!);
              } else {
                _selectedThanhVienIds.add(tv.id!);
              }
            });
          },
          child: CircleAvatar(
            backgroundColor: isSelected
                ? AppColors.primary.withOpacity(0.2)
                : (alive ? AppColors.success.withOpacity(0.15) : AppColors.brown.withOpacity(0.15)),
            child: isSelected
                ? const Icon(Icons.check, color: AppColors.primary)
                : Icon(alive ? Icons.person : Icons.spa, color: alive ? AppColors.success : AppColors.brown),
          ),
        ),
        title: Row(
          children: [
            Text(tv.hoTen, style: TextStyle(fontSize: 16 * settings.effectiveTextScale, fontWeight: FontWeight.w600)),
            if (tv.dungTenTamLinh && tv.hoTenTamLinh != null && tv.hoTenTamLinh!.isNotEmpty)
              Container(
                margin: const EdgeInsets.only(left: 8),
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(color: Colors.amber.shade100, borderRadius: BorderRadius.circular(4)),
                child: Text(l10n.labelSoName(tv.hoTenTamLinh!), style: const TextStyle(fontSize: 11, color: Colors.amber, fontWeight: FontWeight.bold)),
              ),
          ],
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('$relStr${tv.tuoi != null ? " • ${l10n.localeName == "vi" ? "Tuổi" : "Age"} ${tv.tuoi}" : ""}'),
            if (tv.isBanKhoan)
              Container(
                margin: const EdgeInsets.only(top: 4),
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(color: Colors.green.shade50, borderRadius: BorderRadius.circular(4), border: Border.all(color: Colors.green.shade200)),
                child: Text(
                  l10n.localeName == 'vi'
                      ? 'Bán khoán: ${tv.loaiBanKhoan} tại ${tv.noiBanKhoan} (${tv.phapDanhBanKhoan})'
                      : 'Dedicated: ${tv.loaiBanKhoan} at ${tv.noiBanKhoan} (${tv.phapDanhBanKhoan})',
                  style: const TextStyle(fontSize: 11, color: Colors.green, fontWeight: FontWeight.w600),
                ),
              ),
            if (!alive && tv.ngayGioAm != null && tv.thangGioAm != null)
              Text(l10n.labelGioDay(tv.ngayGioAm!.toString(), tv.thangGioAm!.toString()),
                  style: const TextStyle(color: AppColors.brown, fontWeight: FontWeight.w600)),
          ],
        ),
        trailing: PopupMenuButton(
          itemBuilder: (_) => [
            PopupMenuItem(value: 'edit', child: Text('✏️ ${l10n.btnEdit}')),
            PopupMenuItem(value: 'delete', child: Text('🗑️ ${l10n.btnDelete}')),
          ],
          onSelected: (v) async {
            if (v == 'edit') {
              await showThanhVienBottomSheet(context, khachHangId: tv.khachHangId, existing: tv);
            } else if (v == 'delete') {
              final confirm = await showDialog<bool>(
                context: context,
                builder: (dctx) => AlertDialog(
                  title: Text(l10n.localeName == 'vi' ? 'Xóa thành viên?' : 'Delete member?'),
                  content: Text(l10n.dialogDeleteMemberConfirm(tv.hoTen)),
                  actions: [
                    TextButton(onPressed: () => Navigator.pop(dctx, false), child: Text(l10n.btnCancel)),
                    TextButton(
                      onPressed: () => Navigator.pop(dctx, true),
                      child: Text(l10n.btnDelete, style: const TextStyle(color: AppColors.error)),
                    ),
                  ],
                ),
              );
              if (confirm == true) {
                await context.read<KhachHangProvider>().deleteThanhVien(tv.id!);
              }
            }
          },
        ),
        onTap: () {
          if (tv.id == null) return;
          setState(() {
            if (isSelected) {
              _selectedThanhVienIds.remove(tv.id!);
            } else {
              _selectedThanhVienIds.add(tv.id!);
            }
          });
        },
      ),
    );
  }

  void _showQuickSoDialog(BuildContext context, KhachHang kh) {
    final l10n = AppLocalizations.of(context)!;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => Container(
        padding: const EdgeInsets.all(20),
        height: MediaQuery.of(context).size.height * 0.8,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.localeName == 'vi' ? 'Chọn loại sớ' : 'Select petition type',
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Expanded(
              child: ListView(
                children: SoTemplatesData.all.map((t) {
                  return ListTile(
                    leading: const Text('📜', style: TextStyle(fontSize: 28)),
                    title: Text(t.tenSo, style: const TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: Text(t.moTa, maxLines: 2, overflow: TextOverflow.ellipsis),
                    onTap: () {
                      Navigator.pop(context);
                      _generateSoForKhach(context, kh, t);
                    },
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showQuickBatchSoDialog(BuildContext context, KhachHang kh, List<ThanhVienGiaDinh> tvList) {
    final l10n = AppLocalizations.of(context)!;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => Container(
        padding: const EdgeInsets.all(20),
        height: MediaQuery.of(context).size.height * 0.8,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
                l10n.localeName == 'vi'
                    ? 'Chọn loại sớ (${_selectedThanhVienIds.length} thành viên)'
                    : 'Select petition type (${_selectedThanhVienIds.length} members)',
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Expanded(
              child: ListView(
                children: SoTemplatesData.all.map((t) {
                  return ListTile(
                    leading: const Text('📜', style: TextStyle(fontSize: 28)),
                    title: Text(t.tenSo, style: const TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: Text(t.moTa, maxLines: 2, overflow: TextOverflow.ellipsis),
                    onTap: () {
                      Navigator.pop(context);
                      _generateBatchSo(context, kh, t, tvList);
                    },
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _generateSoForKhach(BuildContext context, KhachHang kh, SoTemplate template) {
    final l10n = AppLocalizations.of(context)!;
    final giaChu = ThongTinGiaChu(
      hoTen: kh.hoTenChu,
      namSinh: kh.tuoi ?? kh.namSinhChu ?? '',
      diaChi: kh.diaChi,
      mucDich: l10n.localeName == 'vi'
          ? 'Cầu bình an gia đạo, sức khỏe dồi dào'
          : 'Pray for peace in household and good health',
      ngayLamLe: DateTime.now(),
      khachHang: kh,
    );
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => SoPreviewScreen(template: template, giaChu: giaChu)),
    );
  }

  void _generateBatchSo(BuildContext context, KhachHang kh, SoTemplate template, List<ThanhVienGiaDinh> tvList) {
    final l10n = AppLocalizations.of(context)!;
    final selectedTvs = tvList.where((tv) => tv.id != null && _selectedThanhVienIds.contains(tv.id)).toList();
    if (selectedTvs.isEmpty) return;

    final names = selectedTvs.map((tv) => '${tv.hoTen} (${tv.quanHe})').join(', ');

    final giaChu = ThongTinGiaChu(
      hoTen: kh.hoTenChu,
      namSinh: kh.tuoi ?? kh.namSinhChu ?? '',
      diaChi: kh.diaChi,
      mucDich: l10n.localeName == 'vi'
          ? 'Cầu bình an gia đạo, sức khỏe dồi dào'
          : 'Pray for peace in household and good health',
      ngayLamLe: DateTime.now(),
      tenNguoiDuocCung: names,
      thanhViens: selectedTvs,
      khachHang: kh,
    );

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => SoPreviewScreen(
          template: template,
          giaChu: giaChu,
        ),
      ),
    );
  }

  Widget _buildSchedulesSection(BuildContext context, KhachHang kh, SettingsProvider settings) {
    final scheduleProvider = context.watch<LichCungProvider>();
    final schedules = scheduleProvider.customerSchedules;
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              l10n.localeName == 'vi'
                  ? '📅 LỊCH LỄ ĐÃ HẸN (${schedules.length})'
                  : '📅 SCHEDULED RITES (${schedules.length})',
              style: TextStyle(
                fontSize: 16 * settings.effectiveTextScale,
                fontWeight: FontWeight.bold,
                color: AppColors.primaryDark,
              ),
            ),
            TextButton.icon(
              icon: const Icon(Icons.add_circle_outline),
              label: Text(l10n.localeName == 'vi' ? 'Thêm lịch' : 'Add Schedule'),
              onPressed: () => _showScheduleDialog(context, kh),
            ),
          ],
        ),
        if (schedules.isEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Center(
                child: Text(
                  l10n.localeName == 'vi' ? 'Chưa có lịch lễ nào được hẹn.' : 'No schedules defined yet.',
                  style: TextStyle(
                    fontSize: 14 * settings.effectiveTextScale,
                    color: AppColors.textMedium,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),
            ),
          )
        else
          ...schedules.map((sc) => _buildScheduleCard(context, sc, kh, settings, l10n)),
      ],
    );
  }

  Widget _buildScheduleCard(BuildContext context, LichCung sc, KhachHang kh, SettingsProvider settings, AppLocalizations l10n) {
    final formattedDate = DateFormat('dd/MM/yyyy HH:mm').format(sc.ngayCung);
    final lunarInfo = LunarCalendarUtil.getLunarInfo(sc.ngayCung);
    final lunarStr = LunarCalendarUtil.formatLunarDate(lunarInfo);

    String sub = l10n.localeName == 'vi' ? 'Tức ngày âm: $lunarStr' : 'Lunar date: $lunarStr';
    if (sc.ghiChu != null && sc.ghiChu!.isNotEmpty) {
      sub += '\n${l10n.localeName == 'vi' ? "📝 Ghi chú" : "📝 Note"}: ${sc.ghiChu}';
    }

    String templateName = l10n.localeName == 'vi' ? 'Không dùng sớ' : 'No petition';
    if (sc.soTemplateId != null) {
      try {
        templateName = SoTemplatesData.all.firstWhere((t) => t.id == sc.soTemplateId).tenSo;
      } catch (_) {}
    }

    String vanKhanName = l10n.localeName == 'vi' ? 'Không dùng bài khấn' : 'No liturgy';
    if (sc.vanKhanId != null) {
      try {
        vanKhanName = VanKhanData.all.firstWhere((v) => v.id == sc.vanKhanId).tenBai;
      } catch (_) {}
    }

    sub += '\n📜 ${l10n.localeName == 'vi' ? "Sớ" : "Petition"}: $templateName\n📿 ${l10n.localeName == 'vi' ? "Văn khấn" : "Liturgy"}: $vanKhanName';

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: AppColors.primary.withOpacity(0.1),
          child: const Icon(Icons.calendar_month, color: AppColors.primary),
        ),
        title: Text(
          formattedDate,
          style: TextStyle(
            fontSize: 16 * settings.effectiveTextScale,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4.0),
          child: Text(sub, style: const TextStyle(height: 1.4)),
        ),
        trailing: PopupMenuButton<String>(
          itemBuilder: (_) => [
            PopupMenuItem(value: 'edit', child: Text('✏️ ${l10n.btnEdit}')),
            PopupMenuItem(value: 'delete', child: Text('🗑️ ${l10n.btnDelete}')),
          ],
          onSelected: (val) async {
            if (val == 'edit') {
              _showScheduleDialog(context, kh, sc);
            } else if (val == 'delete') {
              final confirm = await showDialog<bool>(
                context: context,
                builder: (dctx) => AlertDialog(
                  title: Text(l10n.localeName == 'vi' ? 'Xóa lịch lễ?' : 'Delete schedule?'),
                  content: Text(l10n.localeName == 'vi' ? 'Bạn có chắc chắn muốn xóa lịch lễ này?' : 'Are you sure you want to delete this schedule?'),
                  actions: [
                    TextButton(onPressed: () => Navigator.pop(dctx, false), child: Text(l10n.btnCancel)),
                    ElevatedButton(
                      onPressed: () => Navigator.pop(dctx, true),
                      style: ElevatedButton.styleFrom(backgroundColor: AppColors.error),
                      child: Text(l10n.localeName == 'vi' ? 'XÓA' : 'DELETE'),
                    ),
                  ],
                ),
              );
              if (confirm == true && sc.id != null) {
                if (context.mounted) {
                  await context.read<LichCungProvider>().delete(sc.id!, kh.id!);
                }
              }
            }
          },
        ),
      ),
    );
  }

  void _showScheduleDialog(BuildContext context, KhachHang kh, [LichCung? existing]) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) {
        return _ScheduleFormDialog(
          khachHang: kh,
          existingSchedule: existing,
        );
      },
    );
  }
}

class _ScheduleFormDialog extends StatefulWidget {
  final KhachHang khachHang;
  final LichCung? existingSchedule;

  const _ScheduleFormDialog({
    required this.khachHang,
    this.existingSchedule,
  });

  @override
  State<_ScheduleFormDialog> createState() => _ScheduleFormDialogState();
}

class _ScheduleFormDialogState extends State<_ScheduleFormDialog> {
  late DateTime _selectedDate;
  late TimeOfDay _selectedTime;
  late TextEditingController _noteCtrl;
  String? _selectedSoId;
  String? _selectedVanKhanId;

  @override
  void initState() {
    super.initState();
    final existing = widget.existingSchedule;
    if (existing != null) {
      _selectedDate = existing.ngayCung;
      _selectedTime = TimeOfDay.fromDateTime(existing.ngayCung);
      _noteCtrl = TextEditingController(text: existing.ghiChu ?? '');
      _selectedSoId = existing.soTemplateId;
      _selectedVanKhanId = existing.vanKhanId;
    } else {
      final now = DateTime.now().add(const Duration(days: 1));
      _selectedDate = DateTime(now.year, now.month, now.day);
      _selectedTime = const TimeOfDay(hour: 9, minute: 0);
      _noteCtrl = TextEditingController();
    }
  }

  @override
  void dispose() {
    _noteCtrl.dispose();
    super.dispose();
  }

  Future<void> _selectDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  Future<void> _selectTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
    );
    if (picked != null) {
      setState(() {
        _selectedTime = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final combinedDateTime = DateTime(
      _selectedDate.year,
      _selectedDate.month,
      _selectedDate.day,
      _selectedTime.hour,
      _selectedTime.minute,
    );

    final lunarInfo = LunarCalendarUtil.getLunarInfo(combinedDateTime);
    final lunarStr = LunarCalendarUtil.formatLunarDate(lunarInfo);

    final isVi = l10n.localeName == 'vi';

    return AlertDialog(
      title: Text(
        widget.existingSchedule != null
            ? (isVi ? 'Sửa lịch lễ' : 'Edit Schedule')
            : (isVi ? 'Đặt lịch lễ mới' : 'Add New Schedule'),
        style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.primary),
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${isVi ? "Gia chủ" : "Devotee"}: ${widget.khachHang.hoTenChu}',
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
            ),
            const SizedBox(height: 16),
            Text(
              isVi ? 'Thời gian cử hành lễ:' : 'Ritual date & time:',
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    icon: const Icon(Icons.date_range),
                    label: Text(DateFormat('dd/MM/yyyy').format(_selectedDate)),
                    onPressed: _selectDate,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton.icon(
                    icon: const Icon(Icons.access_time),
                    label: Text(_selectedTime.format(context)),
                    onPressed: _selectTime,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.secondary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppColors.secondary.withOpacity(0.3)),
              ),
              child: Text(
                isVi ? 'Tức ngày âm: $lunarStr' : 'Lunar date: $lunarStr',
                style: const TextStyle(fontStyle: FontStyle.italic, color: AppColors.primaryDark),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              isVi ? 'Chọn Sớ đi kèm:' : 'Select petition:',
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 6),
            DropdownButtonFormField<String>(
              value: _selectedSoId,
              isExpanded: true,
              hint: Text(isVi ? 'Không dùng sớ' : 'No petition'),
              decoration: const InputDecoration(contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8)),
              items: [
                DropdownMenuItem<String>(
                  value: null,
                  child: Text(isVi ? 'Không dùng sớ' : 'No petition'),
                ),
                ...SoTemplatesData.all.map((t) => DropdownMenuItem(
                      value: t.id,
                      child: Text(t.tenSo, overflow: TextOverflow.ellipsis),
                    )),
              ],
              onChanged: (val) {
                setState(() => _selectedSoId = val);
              },
            ),
            const SizedBox(height: 16),
            Text(
              isVi ? 'Chọn bài Văn khấn đi kèm:' : 'Select liturgy:',
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 6),
            DropdownButtonFormField<String>(
              value: _selectedVanKhanId,
              isExpanded: true,
              hint: Text(isVi ? 'Không dùng bài khấn' : 'No liturgy'),
              decoration: const InputDecoration(contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8)),
              items: [
                DropdownMenuItem<String>(
                  value: null,
                  child: Text(isVi ? 'Không dùng bài khấn' : 'No liturgy'),
                ),
                ...VanKhanData.all.map((v) => DropdownMenuItem(
                      value: v.id,
                      child: Text(v.tenBai, overflow: TextOverflow.ellipsis),
                    )),
              ],
              onChanged: (val) {
                setState(() => _selectedVanKhanId = val);
              },
            ),
            const SizedBox(height: 16),
            Text(
              isVi ? 'Ghi chú lễ (tùy chọn):' : 'Ritual note (optional):',
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 6),
            TextField(
              controller: _noteCtrl,
              decoration: InputDecoration(
                hintText: isVi ? 'VD: Cúng giỗ bố, Tạ cát, Động thổ...' : 'e.g. Anniversary cúng, Groundbreaking...',
                contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.btnCancel),
        ),
        ElevatedButton(
          onPressed: () async {
            final provider = context.read<LichCungProvider>();
            final lc = LichCung(
              id: widget.existingSchedule?.id,
              khachHangId: widget.khachHang.id!,
              ngayCung: combinedDateTime,
              soTemplateId: _selectedSoId,
              vanKhanId: _selectedVanKhanId,
              ghiChu: _noteCtrl.text.trim().isEmpty ? null : _noteCtrl.text.trim(),
            );

            if (widget.existingSchedule != null) {
              await provider.update(lc);
            } else {
              await provider.add(lc);
            }

            if (context.mounted) Navigator.pop(context);
          },
          child: Text(l10n.btnSave),
        ),
      ],
    );
  }
}
