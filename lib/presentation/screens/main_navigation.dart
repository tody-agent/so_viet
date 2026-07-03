import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_colors.dart';
import '../../l10n/app_localizations.dart';
import '../providers/settings_provider.dart';
import '../providers/lich_am_provider.dart';
import 'home_screen.dart';
import 'khach_hang/khach_hang_list_screen.dart';
import 'lich_am_screen.dart';
import 'so_create_screen.dart';
import 'van_khan_list_screen.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});
  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();
    final lichAm = context.watch<LichAmProvider>();
    final isThayCung = settings.isThayCung;
    final l10n = AppLocalizations.of(context)!;
    final screens = const [
      HomeScreen(), VanKhanListScreen(), SoCreateScreen(), LichAmScreen(), KhachHangListScreen(),
    ];
    final items = [
      BottomNavigationBarItem(icon: Icon(Icons.home_rounded, size: settings.iconSize), label: l10n.navHome),
      BottomNavigationBarItem(icon: Icon(Icons.menu_book_rounded, size: settings.iconSize), label: l10n.navPrayers),
      BottomNavigationBarItem(icon: Icon(Icons.description_rounded, size: settings.iconSize), label: l10n.navPetitions),
      BottomNavigationBarItem(icon: Icon(Icons.calendar_month_rounded, size: settings.iconSize), label: l10n.navCalendar),
      BottomNavigationBarItem(
        icon: Icon(isThayCung ? Icons.people_rounded : Icons.family_restroom_rounded, size: settings.iconSize),
        label: isThayCung ? l10n.navCustomers : l10n.navFamily,
      ),
    ];
    return Scaffold(
      body: IndexedStack(index: lichAm.currentTabIndex, children: screens),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 8, offset: const Offset(0, -2))],
        ),
        child: BottomNavigationBar(
          currentIndex: lichAm.currentTabIndex,
          onTap: (i) => lichAm.setTabIndex(i),
          items: items,
          selectedFontSize: settings.isCaoTuoi ? 13 : 12,
          unselectedFontSize: settings.isCaoTuoi ? 12 : 11,
          selectedItemColor: AppColors.primary,
          unselectedItemColor: AppColors.textLight,
          type: BottomNavigationBarType.fixed,
        ),
      ),
    );
  }
}
