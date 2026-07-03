import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_colors.dart';
import '../../data/models/gia_tien.dart';
import '../../l10n/app_localizations.dart';
import '../providers/gia_tien_provider.dart';

class GiaDinhScreen extends StatelessWidget {
  const GiaDinhScreen({super.key});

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

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<GiaTienProvider>();
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.titleFamily)),
      body: provider.list.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('🪷', style: TextStyle(fontSize: 64)),
                  const SizedBox(height: 16),
                  Text(l10n.emptyFamily, style: const TextStyle(fontSize: 16)),
                  const SizedBox(height: 8),
                  Text(
                    l10n.emptyFamilySubtitle,
                    style: const TextStyle(color: AppColors.textMedium),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton.icon(
                    onPressed: () => _showAddDialog(context, l10n),
                    icon: const Icon(Icons.add),
                    label: Text(l10n.btnFamilyAdd),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: provider.list.length,
              itemBuilder: (context, i) {
                final gt = provider.list[i];
                final relStr = _getLocalizedRelation(gt.quanHe, l10n);
                return Card(
                  child: ListTile(
                    leading: const CircleAvatar(
                      backgroundColor: AppColors.brown,
                      child: Icon(Icons.spa, color: Colors.white),
                    ),
                    title: Text('$relStr: ${gt.hoTen}',
                        style: const TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (gt.tenHuy != null) Text(l10n.labelTenHuy(gt.tenHuy!)),
                        if (gt.ngayGioAm != null && gt.thangGioAm != null)
                          Text(l10n.labelGioDay(gt.ngayGioAm!.toString(), gt.thangGioAm!.toString())),
                      ],
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: AppColors.error),
                      onPressed: () => _confirmDelete(context, gt, l10n),
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        onPressed: () => _showAddDialog(context, l10n),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  void _showAddDialog(BuildContext context, AppLocalizations l10n) {
    final hoTenCtrl = TextEditingController();
    final tenHuyCtrl = TextEditingController();
    String quanHe = 'Ông nội';
    int? ngayGio;
    int? thangGio;

    showDialog(
      context: context,
      builder: (dctx) {
        return AlertDialog(
          title: Text(l10n.btnFamilyAdd),
          content: SingleChildScrollView(
            child: StatefulBuilder(builder: (context, setState) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: hoTenCtrl,
                    decoration: InputDecoration(labelText: l10n.formFamilyHoTen),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: tenHuyCtrl,
                    decoration: InputDecoration(labelText: l10n.formFamilyTenHuy),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    value: quanHe,
                    decoration: InputDecoration(labelText: l10n.formFamilyQuanHe),
                    items: [
                      'Ông nội', 'Bà nội', 'Ông ngoại', 'Bà ngoại',
                      'Cha', 'Mẹ', 'Anh', 'Chị', 'Em',
                      'Bác', 'Cô', 'Chú', 'Cụ', 'Khác'
                    ].map((q) => DropdownMenuItem(value: q, child: Text(_getLocalizedRelation(q, l10n)))).toList(),
                    onChanged: (v) => setState(() => quanHe = v!),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          decoration: InputDecoration(labelText: l10n.formFamilyNgayGio),
                          keyboardType: TextInputType.number,
                          onChanged: (v) => ngayGio = int.tryParse(v),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextField(
                          decoration: InputDecoration(labelText: l10n.formFamilyThangGio),
                          keyboardType: TextInputType.number,
                          onChanged: (v) => thangGio = int.tryParse(v),
                        ),
                      ),
                    ],
                  ),
                ],
              );
            }),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(dctx), child: Text(l10n.btnCancel)),
            ElevatedButton(
              onPressed: () async {
                if (hoTenCtrl.text.isEmpty) return;
                final gt = GiaTien(
                  hoTen: hoTenCtrl.text,
                  tenHuy: tenHuyCtrl.text.isEmpty ? null : tenHuyCtrl.text,
                  quanHe: quanHe,
                  ngayGioAm: ngayGio,
                  thangGioAm: thangGio,
                );
                await context.read<GiaTienProvider>().add(gt);
                if (dctx.mounted) Navigator.pop(dctx);
              },
              child: Text(l10n.btnSave),
            ),
          ],
        );
      },
    );
  }

  void _confirmDelete(BuildContext context, GiaTien gt, AppLocalizations l10n) {
    showDialog(
      context: context,
      builder: (dctx) => AlertDialog(
        title: Text(l10n.dialogDeleteFamilyTitle),
        content: Text(l10n.dialogDeleteFamilyConfirm(gt.hoTen)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dctx), child: Text(l10n.btnCancel)),
          TextButton(
            onPressed: () async {
              if (gt.id != null) {
                await context.read<GiaTienProvider>().delete(gt.id!);
              }
              if (dctx.mounted) Navigator.pop(dctx);
            },
            child: Text(l10n.btnDelete, style: const TextStyle(color: AppColors.error)),
          ),
        ],
      ),
    );
  }
}
