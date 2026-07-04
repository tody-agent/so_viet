import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_colors.dart';
import '../../data/datasources/nghi_le_data.dart';

import '../../l10n/app_localizations.dart';

class NghiLeListScreen extends StatelessWidget {
  const NghiLeListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.tabRites),
      ),
      body: ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: NghiLeData.all.length,
      itemBuilder: (context, i) {
        final nl = NghiLeData.all[i];
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 6),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: AppColors.secondary.withOpacity(0.2),
              child: const Text('🏯', style: TextStyle(fontSize: 20)),
            ),
            title: Text(nl.tenNghiLe, style: const TextStyle(fontWeight: FontWeight.w600)),
            subtitle: Text(nl.dipCung, maxLines: 2, overflow: TextOverflow.ellipsis),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/nghi-le-detail', extra: nl),
          ),
        );
      },
    ),
    );
  }
}

