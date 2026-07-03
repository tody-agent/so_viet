import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../l10n/app_localizations.dart';
import '../providers/van_khan_provider.dart';
import 'nghi_le_list_screen.dart';

class VanKhanListScreen extends StatelessWidget {
  const VanKhanListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<VanKhanProvider>();
    final l10n = AppLocalizations.of(context)!;

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.liturgiesLibrary),
          bottom: TabBar(
            indicatorColor: AppColors.secondary,
            tabs: [
              Tab(text: l10n.tabLiturgy),
              Tab(text: l10n.tabRites),
            ],
          ),
        ),
        body: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: TabBarView(
              children: [
                _buildVanKhanTab(context, provider, l10n),
                const NghiLeListScreen(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _categoryLabel(BuildContext context, String key) {
    final l10n = AppLocalizations.of(context)!;
    switch (key) {
      case 'gia_tien':
        return l10n.catGiaTien;
      case 'tho_cong':
        return l10n.catThoCong;
      case 'than_tai':
        return l10n.catThanTai;
      case 'den_phu':
        return l10n.catDenPhu;
      case 'chua':
        return l10n.catChua;
      case 'tu_phu':
        return l10n.catTuPhu;
      case 'nghi_le_dac_biet':
        return l10n.catNghiLeDacBiet;
      case 'khoa_nghi':
        return l10n.catKhoaNghi;
      default:
        return key;
    }
  }

  Widget _buildVanKhanTab(BuildContext context, VanKhanProvider provider, AppLocalizations l10n) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: TextField(
            decoration: InputDecoration(
              hintText: l10n.liturgiesSearchHint,
              prefixIcon: const Icon(Icons.search),
              suffixIcon: provider.searchKeyword.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () => provider.setSearchKeyword(''),
                    )
                  : null,
            ),
            onChanged: provider.setSearchKeyword,
          ),
        ),
        SizedBox(
          height: 48,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            children: [
              _chip(context, null, l10n.liturgiesFilterAll, provider),
              ...AppConstants.phanLoaiVanKhan.entries.map(
                (e) => _chip(context, e.key, _categoryLabel(context, e.key), provider),
              ),
            ],
          ),
        ),
        const Divider(height: 1),
        Expanded(
          child: provider.filteredList.isEmpty
              ? Center(child: Text(l10n.liturgiesNoResults))
              : ListView.builder(
                  itemCount: provider.filteredList.length,
                  itemBuilder: (context, i) {
                    final vk = provider.filteredList[i];
                    return Card(
                      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: AppColors.primary.withOpacity(0.1),
                          child: const Text('🪷', style: TextStyle(fontSize: 20)),
                        ),
                        title: Text(vk.tenBai, style: const TextStyle(fontWeight: FontWeight.w600)),
                        subtitle: Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Wrap(
                            spacing: 4,
                            children: vk.dipDung.take(2).map((d) => Chip(
                              label: Text(d, style: const TextStyle(fontSize: 11)),
                              padding: EdgeInsets.zero,
                              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              backgroundColor: AppColors.secondary.withOpacity(0.2),
                            )).toList(),
                          ),
                        ),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () => context.push('/van-khan-detail', extra: vk),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget _chip(BuildContext context, String? key, String label, VanKhanProvider provider) {
    final isSelected = provider.selectedCategory == key;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (_) => provider.setCategory(key),
        selectedColor: AppColors.primary,
        labelStyle: TextStyle(color: isSelected ? Colors.white : AppColors.textDark, fontSize: 12),
      ),
    );
  }
}
