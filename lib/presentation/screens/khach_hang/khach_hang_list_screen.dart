import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/theme/app_colors.dart';
import '../../../data/models/khach_hang.dart';
import '../../../l10n/app_localizations.dart';
import '../../providers/khach_hang_provider.dart';
import '../../providers/settings_provider.dart';
import 'khach_hang_detail_screen.dart';
import 'khach_hang_edit_screen.dart';

class KhachHangListScreen extends StatefulWidget {
  const KhachHangListScreen({super.key});
  @override
  State<KhachHangListScreen> createState() => _KhachHangListScreenState();
}

class _KhachHangListScreenState extends State<KhachHangListScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<KhachHangProvider>().loadAll();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<KhachHangProvider>();
    final settings = context.watch<SettingsProvider>();
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(settings.isThayCung ? '👥 ${l10n.custThayCung}' : '👨‍👩‍👧 ${l10n.custGiaQuyen}'),
        actions: [
          TextButton.icon(
            onPressed: () => _navigateToEdit(context),
            icon: const Icon(Icons.add, color: Colors.white),
            label: Text(
              l10n.btnAdd,
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(settings.defaultPadding),
            child: TextField(
              decoration: InputDecoration(
                hintText: l10n.searchHintDevotees,
                prefixIcon: Icon(Icons.search, size: settings.iconSize),
                suffixIcon: provider.searchKeyword.isNotEmpty
                    ? IconButton(icon: const Icon(Icons.clear), onPressed: () => provider.setSearchKeyword(''))
                    : null,
              ),
              onChanged: provider.setSearchKeyword,
            ),
          ),
          if (provider.list.isNotEmpty)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: settings.defaultPadding),
              child: Row(children: [
                const Icon(Icons.people, color: AppColors.primary, size: 20),
                const SizedBox(width: 6),
                Text(l10n.totalDevotees(provider.list.length.toString()),
                    style: const TextStyle(fontWeight: FontWeight.w600, color: AppColors.primary)),
              ]),
            ),
          Expanded(
            child: provider.list.isEmpty
                ? _emptyState(settings, l10n)
                : RefreshIndicator(
                    onRefresh: () => provider.loadAll(),
                    child: ListView.builder(
                      padding: EdgeInsets.all(settings.defaultPadding),
                      itemCount: provider.list.length,
                      itemBuilder: (context, i) => _khachCard(provider.list[i], settings, l10n),
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _emptyState(SettingsProvider settings, AppLocalizations l10n) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          const Text('🪷', style: TextStyle(fontSize: 80)),
          const SizedBox(height: 20),
          Text(l10n.emptyDevotees,
              style: TextStyle(fontSize: 20 * settings.effectiveTextScale, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center),
          const SizedBox(height: 12),
          Text(
            l10n.emptyDevoteesSubtitle,
            style: TextStyle(fontSize: 15 * settings.effectiveTextScale, color: AppColors.textMedium),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          ElevatedButton.icon(
            onPressed: () => _navigateToEdit(context),
            icon: const Icon(Icons.add, size: 28),
            label: Text(l10n.btnAddNew, style: const TextStyle(fontSize: 18)),
            style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16)),
          ),
        ]),
      ),
    );
  }

  Widget _khachCard(KhachHang kh, SettingsProvider settings, AppLocalizations l10n) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: InkWell(
        onTap: () => _navigateToDetail(context, kh),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: EdgeInsets.all(settings.defaultPadding),
          child: Row(children: [
            CircleAvatar(
              radius: settings.isCaoTuoi ? 32 : 26,
              backgroundColor: AppColors.primary.withOpacity(0.15),
              child: Text(
                kh.hoTenChu.isNotEmpty ? kh.hoTenChu[0].toUpperCase() : '?',
                style: TextStyle(fontSize: settings.isCaoTuoi ? 28 : 22, fontWeight: FontWeight.bold, color: AppColors.primary),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(kh.hoTenChu,
                    style: TextStyle(fontSize: 17 * settings.effectiveTextScale, fontWeight: FontWeight.bold, color: AppColors.textDark)),
                const SizedBox(height: 4),
                Row(children: [
                  const Icon(Icons.home, size: 14, color: AppColors.textMedium),
                  const SizedBox(width: 4),
                  Expanded(child: Text(kh.diaChi,
                      style: TextStyle(fontSize: 13 * settings.effectiveTextScale, color: AppColors.textMedium),
                      maxLines: 1, overflow: TextOverflow.ellipsis)),
                ]),
                if (kh.soDienThoai != null && kh.soDienThoai!.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Row(children: [
                      const Icon(Icons.phone, size: 14, color: AppColors.textMedium),
                      const SizedBox(width: 4),
                      Text(kh.soDienThoai!, style: TextStyle(fontSize: 13 * settings.effectiveTextScale)),
                    ]),
                  ),
                if (kh.tuoi != null && kh.tuoi!.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(color: AppColors.secondary.withOpacity(0.2), borderRadius: BorderRadius.circular(10)),
                      child: Text(l10n.labelAge(kh.tuoi!), style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
                    ),
                  ),
              ]),
            ),
            Icon(Icons.chevron_right, size: settings.iconSize),
          ]),
        ),
      ),
    );
  }

  void _navigateToEdit(BuildContext context, [KhachHang? kh]) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => KhachHangEditScreen(khachHang: kh)));
  }

  void _navigateToDetail(BuildContext context, KhachHang kh) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => KhachHangDetailScreen(khachHang: kh)));
  }
}
