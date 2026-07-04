import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter/services.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/lunar_calendar.dart';
import '../../data/datasources/van_khan_data.dart';
import '../../data/datasources/nghi_le_data.dart';
import '../../data/local/database_helper.dart';
import '../../l10n/app_localizations.dart';
import '../providers/event_provider.dart';
import '../providers/lich_am_provider.dart';
import '../providers/settings_provider.dart';
import '../providers/lich_cung_provider.dart';
import '../../core/services/haptic_service.dart';
import '../../core/services/sound_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<LichCungProvider>().loadUpcomingSchedules();
      context.read<EventProvider>().loadAllEvents();
    });
  }

  @override
  Widget build(BuildContext context) {
    final lunar = context.watch<LichAmProvider>();
    final settings = context.watch<SettingsProvider>();
    final eventProvider = context.watch<EventProvider>();
    final lunarInfo = lunar.currentLunarInfo;
    final l10n = AppLocalizations.of(context)!;
    final isThayMode = settings.isThayCung;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.homeTitle),
        actions: [
          if (isThayMode)
            IconButton(
              icon: const Icon(Icons.history_rounded),
              tooltip: 'Lịch sử sớ',
              onPressed: () {
                HapticService.light();
                SoundService.playClick();
                context.push('/so-history');
              },
            ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              HapticService.light();
              SoundService.playClick();
              context.push('/settings');
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: RefreshIndicator(
              onRefresh: () async {
                await context.read<EventProvider>().loadAllEvents();
                await context.read<LichCungProvider>().loadUpcomingSchedules();
              },
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // === LUNAR CALENDAR CARD ===
                    _buildLunarCard(context, lunarInfo, lunar.leTietToday, l10n),
                    const SizedBox(height: 20),

                    // === QUICK ACTIONS ===
                    _buildQuickActions(context, l10n),

                    // === RITUAL SESSION HUB ===
                    _buildRitualHubCard(context),

                    // === XEM NGAY WIZARD ===
                    _buildXemNgayCard(context),

                    // === CRM DASHBOARD (Thầy cúng mode) ===
                    if (isThayMode) ...[
                      const SizedBox(height: 24),
                      _buildCrmDashboard(context, eventProvider, settings),
                    ],

                    // === FEATURED VAN KHAN ===
                    const SizedBox(height: 24),
                    _buildSectionTitle(context, l10n.homeLiturgyPopular),
                    const SizedBox(height: 12),
                    ...VanKhanData.getFeatured().take(5).map((vk) => _vanKhanTile(context, vk)),

                    // === REFERENCE CEREMONIES ===
                    const SizedBox(height: 24),
                    _buildSectionTitle(context, l10n.homeLiturgyReference),
                    const SizedBox(height: 12),
                    ...NghiLeData.all.take(3).map((nl) => _nghiLeTile(context, nl)),

                    // === DISCLAIMER ===
                    const SizedBox(height: 24),
                    _disclaimerBox(context),
                    const SizedBox(height: 80),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ─── CRM DASHBOARD ─────────────────────────────────────────────

  Widget _buildCrmDashboard(
    BuildContext context,
    EventProvider eventProvider,
    SettingsProvider settings,
  ) {
    final todayEvents = eventProvider.todayEvents;
    final weekEvents = eventProvider.weekEvents;
    final monthEvents = eventProvider.monthEvents;

    if (eventProvider.isLoading) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: CircularProgressIndicator(),
        ),
      );
    }

    if (todayEvents.isEmpty && weekEvents.isEmpty && monthEvents.isEmpty) {
      return _buildEmptyDashboard(context);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Summary badges
        _buildEventSummary(context, todayEvents.length, weekEvents.length, monthEvents.length),
        const SizedBox(height: 16),

        // Today section
        if (todayEvents.isNotEmpty) ...[
          _buildTimelineHeader(
            context,
            '🔴 HÔM NAY',
            todayEvents.length,
            Colors.red,
          ),
          const SizedBox(height: 8),
          ...todayEvents.map((e) => _buildEventCard(context, e, settings)),
          const SizedBox(height: 16),
        ],

        // This week section
        if (weekEvents.isNotEmpty) ...[
          _buildTimelineHeader(
            context,
            '📅 TUẦN NÀY',
            weekEvents.length,
            AppColors.getPrimary(context),
          ),
          const SizedBox(height: 8),
          ...weekEvents.map((e) => _buildEventCard(context, e, settings)),
          const SizedBox(height: 16),
        ],

        // This month section
        if (monthEvents.isNotEmpty) ...[
          _buildTimelineHeader(
            context,
            '📆 THÁNG NÀY',
            monthEvents.length,
            AppColors.getTextMedium(context),
          ),
          const SizedBox(height: 8),
          ...monthEvents.map((e) => _buildEventCard(context, e, settings)),
        ],
      ],
    );
  }

  Widget _buildEmptyDashboard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.getSurface(context),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.getSecondary(context).withOpacity(0.2)),
      ),
      child: Column(
        children: [
          Icon(
            Icons.event_available,
            size: 48,
            color: AppColors.getTextLight(context),
          ),
          const SizedBox(height: 12),
          Text(
            'Không có sự kiện nào trong 30 ngày tới',
            style: TextStyle(
              color: AppColors.getTextMedium(context),
              fontSize: 14,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            'Thêm tín chủ và lịch cúng để hiển thị ở đây',
            style: TextStyle(
              color: AppColors.getTextLight(context),
              fontSize: 12,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildEventSummary(BuildContext context, int today, int week, int month) {
    return Row(
      children: [
        _buildSummaryChip(context, 'Hôm nay', today, Colors.red),
        const SizedBox(width: 8),
        _buildSummaryChip(context, 'Tuần', week, AppColors.getPrimary(context)),
        const SizedBox(width: 8),
        _buildSummaryChip(context, 'Tháng', month, AppColors.getTextMedium(context)),
      ],
    );
  }

  Widget _buildSummaryChip(BuildContext context, String label, int count, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
        decoration: BoxDecoration(
          color: color.withOpacity(0.08),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: color.withOpacity(0.2)),
        ),
        child: Column(
          children: [
            Text(
              '$count',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                color: color.withOpacity(0.8),
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimelineHeader(BuildContext context, String title, int count, Color color) {
    return Row(
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: color,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            '$count',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildEventCard(BuildContext context, DashboardEvent event, SettingsProvider settings) {
    final textScale = settings.effectiveTextScale;
    final formattedDate = DateFormat('dd/MM (EEEE)', 'vi').format(event.eventDate);
    final lunarInfo = LunarCalendarUtil.getLunarInfo(event.eventDate);

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: event.type.color.withOpacity(0.15),
          width: 1,
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          HapticService.light();
          if (event.khachHangId != null) {
            // Nếu có khách hàng, load và navigate tới chi tiết
            _navigateToCustomer(context, event.khachHangId!);
          }
        },
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header: type badge + date
              Row(
                children: [
                  // Event type badge
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: event.type.color.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(event.type.icon, size: 14, color: event.type.color),
                        const SizedBox(width: 4),
                        Text(
                          event.type.label,
                          style: TextStyle(
                            fontSize: 11 * textScale,
                            fontWeight: FontWeight.bold,
                            color: event.type.color,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  // Countdown badge
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: event.daysUntil == 0
                          ? Colors.red.withOpacity(0.1)
                          : AppColors.getSurfaceVariant(context),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      event.daysUntil == 0
                          ? 'Hôm nay'
                          : 'Còn ${event.daysUntil} ngày',
                      style: TextStyle(
                        fontSize: 11 * textScale,
                        fontWeight: FontWeight.bold,
                        color: event.daysUntil == 0
                            ? Colors.red
                            : AppColors.getTextMedium(context),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // Title
              Text(
                event.title,
                style: TextStyle(
                  fontSize: 15 * textScale,
                  fontWeight: FontWeight.w600,
                  color: AppColors.getTextDark(context),
                ),
              ),

              // Subtitle (address or additional info)
              if (event.subtitle != null && event.subtitle!.isNotEmpty) ...[
                const SizedBox(height: 2),
                Text(
                  event.subtitle!,
                  style: TextStyle(
                    fontSize: 13 * textScale,
                    color: AppColors.getTextMedium(context),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],

              // Date row
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  '📅 $formattedDate • 🌙 ${lunarInfo.lunarDay}/${lunarInfo.lunarMonth} âm',
                  style: TextStyle(
                    fontSize: 12 * textScale,
                    color: AppColors.getTextLight(context),
                  ),
                ),
              ),

              // Notes
              if (event.ghiChu != null && event.ghiChu!.isNotEmpty) ...[
                const SizedBox(height: 4),
                Text(
                  '📝 ${event.ghiChu}',
                  style: TextStyle(
                    fontSize: 12 * textScale,
                    color: AppColors.getTextMedium(context),
                    fontStyle: FontStyle.italic,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],

              // Quick actions
              const SizedBox(height: 10),
              _buildQuickEventActions(context, event, textScale),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuickEventActions(
    BuildContext context,
    DashboardEvent event,
    double textScale,
  ) {
    return Wrap(
      spacing: 6,
      runSpacing: 6,
      children: [
        // Gọi điện
        if (event.soDienThoai != null && event.soDienThoai!.isNotEmpty)
          _buildActionChip(
            context,
            icon: Icons.phone,
            label: 'Gọi',
            color: AppColors.success,
            textScale: textScale,
            onTap: () => _makePhoneCall(event.soDienThoai!),
          ),

        // Nhắn Zalo
        if (event.soDienThoai != null && event.soDienThoai!.isNotEmpty)
          _buildActionChip(
            context,
            icon: Icons.chat,
            label: 'Zalo',
            color: const Color(0xFF0068FF),
            textScale: textScale,
            onTap: () => _showZaloTemplateDialog(context, event),
          ),

        // In Sớ (chỉ cho lịch cúng có template)
        if (event.type == DashboardEventType.lichCung && event.soTemplateId != null)
          _buildActionChip(
            context,
            icon: Icons.print_rounded,
            label: 'In Sớ',
            color: AppColors.getPrimary(context),
            textScale: textScale,
            onTap: () {
              if (event.khachHangId != null) {
                context.read<LichAmProvider>().prefillSoWithCustomer(
                  event.soTemplateId!,
                  event.eventDate,
                  event.khachHangId!,
                );
              }
            },
          ),

        // Đọc Khấn (chỉ cho lịch cúng có văn khấn)
        if (event.type == DashboardEventType.lichCung && event.vanKhanId != null)
          _buildActionChip(
            context,
            icon: Icons.menu_book_rounded,
            label: 'Đọc Khấn',
            color: const Color(0xFFE65100),
            textScale: textScale,
            onTap: () {
              try {
                final vk = VanKhanData.all.firstWhere((v) => v.id == event.vanKhanId);
                context.push('/van-khan-detail', extra: vk);
              } catch (_) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Không tìm thấy bài văn khấn này.')),
                );
              }
            },
          ),

        // Tạo Sớ (cho sinh nhật, ngày giỗ - navigate tới chi tiết gia chủ để chọn loại sớ)
        if ((event.type == DashboardEventType.sinhNhat ||
            event.type == DashboardEventType.ngayGio) &&
            event.khachHangId != null)
          _buildActionChip(
            context,
            icon: Icons.description_rounded,
            label: 'Tạo Sớ',
            color: AppColors.getPrimary(context),
            textScale: textScale,
            onTap: () => _navigateToCustomer(context, event.khachHangId!),
          ),
      ],
    );
  }

  Widget _buildActionChip(
    BuildContext context, {
    required IconData icon,
    required String label,
    required Color color,
    required double textScale,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: () {
        HapticService.light();
        SoundService.playClick();
        onTap();
      },
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: color.withOpacity(0.08),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: color.withOpacity(0.2)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 14, color: color),
            const SizedBox(width: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 12 * textScale,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─── EXISTING SECTIONS (kept from original) ─────────────────────

  Widget _buildLunarCard(BuildContext context, LunarInfo info, String? leTet, AppLocalizations l10n) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.getPrimary(context), AppColors.getSecondary(context)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.getPrimary(context).withOpacity(0.2),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text('📅', style: TextStyle(fontSize: 28)),
              const SizedBox(width: 8),
              Text(
                l10n.homeToday,
                style: TextStyle(color: Colors.white.withOpacity(0.9), fontSize: 14),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            LunarCalendarUtil.formatLunarDate(info),
            style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            '${info.solarDate.day}/${info.solarDate.month}/${info.solarDate.year} (${l10n.homeSolarLabel})',
            style: TextStyle(color: Colors.white.withOpacity(0.85), fontSize: 13),
          ),
          if (info.tietKhi.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text('${l10n.homeTietKhi}: ${info.tietKhi}', style: const TextStyle(color: AppColors.secondary, fontSize: 13)),
          ],
          if (leTet != null) ...[
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(color: AppColors.secondary, borderRadius: BorderRadius.circular(20)),
              child: Text('🎊 $leTet', style: const TextStyle(color: AppColors.primaryDark, fontWeight: FontWeight.bold)),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context, AppLocalizations l10n) {
    final actions = [
      ('📜', l10n.homeQuickActionLapSo, 2),
      ('📿', l10n.homeQuickActionVanKhan, 1),
      ('🏯', l10n.homeQuickActionNghiLe, -1),
      ('🌙', l10n.homeQuickActionLich, 3),
    ];
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: actions.map((a) {
          final isLast = a == actions.last;
          return Expanded(
            child: Padding(
              padding: EdgeInsets.only(right: isLast ? 0.0 : 12.0),
              child: InkWell(
                onTap: () {
                  HapticService.light();
                  SoundService.playClick();
                  if (a.$3 == -1) {
                    context.push('/nghi-le-list');
                  } else {
                    context.read<LichAmProvider>().setTabIndex(a.$3);
                  }
                },
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.getSurface(context),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.getSecondary(context).withOpacity(0.4)),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 12),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(a.$1, style: const TextStyle(fontSize: 28)),
                      const SizedBox(height: 6),
                      Text(
                        a.$2,
                        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String t) => Text(
        t,
        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.getPrimary(context)),
      );

  Widget _vanKhanTile(BuildContext context, vk) {
    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: AppColors.getPrimary(context),
          foregroundColor: Colors.white,
          child: const Icon(Icons.auto_stories_rounded, size: 22),
        ),
        title: Text(vk.tenBai, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(vk.dipDung.join(' • '), maxLines: 1, overflow: TextOverflow.ellipsis),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {
          HapticService.light();
          SoundService.playClick();
          context.push('/van-khan-detail', extra: vk);
        },
      ),
    );
  }

  Widget _nghiLeTile(BuildContext context, nl) {
    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: AppColors.getSecondary(context),
          foregroundColor: Colors.white,
          child: const Text('🏯', style: TextStyle(fontSize: 22)),
        ),
        title: Text(nl.tenNghiLe, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(nl.dipCung, maxLines: 1, overflow: TextOverflow.ellipsis),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {
          HapticService.light();
          SoundService.playClick();
          context.push('/nghi-le-detail', extra: nl);
        },
      ),
    );
  }

  Widget _disclaimerBox(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.getSecondary(context).withOpacity(0.15),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.getSecondary(context).withOpacity(0.5)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.info_outline, color: AppColors.getSecondary(context), size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              AppConstants.disclaimer,
              style: TextStyle(fontSize: 12, color: AppColors.getTextMedium(context), fontStyle: FontStyle.italic),
            ),
          ),
        ],
      ),
    );
  }

  // ─── HELPER METHODS ─────────────────────────────────────────────

  void _navigateToCustomer(BuildContext context, int khachHangId) async {
    try {
      final db = DatabaseHelper.instance;
      final kh = await db.getKhachHangById(khachHangId);
      if (kh != null && context.mounted) {
        context.push('/khach-hang-detail', extra: kh);
      }
    } catch (_) {
      // Ignore navigation errors
    }
  }

  Future<void> _makePhoneCall(String phoneNumber) async {
    final uri = Uri.parse('tel:$phoneNumber');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  Future<void> _openZalo(String phoneNumber) async {
    // Zalo deep link format
    final phone = phoneNumber.replaceAll(RegExp(r'[^\d]'), '');
    final uri = Uri.parse('https://zalo.me/$phone');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  void _showZaloTemplateDialog(BuildContext context, DashboardEvent event) {
    if (event.soDienThoai == null) return;

    String message = '';
    final name = event.khachHangName ?? 'gia chủ';
    final dateStr = DateFormat('dd/MM/yyyy').format(event.eventDate);
    final lunarInfo = LunarCalendarUtil.getLunarInfo(event.eventDate);
    final lunarStr = '${lunarInfo.lunarDay}/${lunarInfo.lunarMonth} âm';

    if (event.type == DashboardEventType.sinhNhat) {
      message = 'A Di Đà Phật, nhân ngày sinh nhật tuổi mới của gia chủ $name ($lunarStr), nhà chùa xin gửi lời chúc gia chủ luôn mạnh khỏe, cát tường như ý, hanh thông bình an và vạn sự duyên lành!';
    } else if (event.type == DashboardEventType.ngayGio) {
      message = 'A Di Đà Phật, thầy xin nhắc gia chủ $name, sắp tới ngày $lunarStr là ngày kỵ nhật (ngày giỗ) của người thân trong gia đình. Gia đình mình có kế hoạch cúng lễ, dâng sớ điệp gì chưa để thầy chuẩn bị chu đáo?';
    } else if (event.type == DashboardEventType.lichCung) {
      message = 'A Di Đà Phật, thầy gửi lời chào gia chủ $name. Vào ngày $dateStr ($lunarStr), gia đình mình có lịch làm khóa lễ cúng kính: ${event.title}. Thầy nhắn để gia đình sắp xếp thời gian và chuẩn bị chu đáo.';
    } else {
      message = 'A Di Đà Phật, thầy xin gửi lời chúc tốt đẹp nhất nhân dịp ${event.title} ($lunarStr) đến gia chủ $name và gia quyến luôn bình an, mạnh khỏe!';
    }

    final TextEditingController textCtrl = TextEditingController(text: message);

    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: const Text('💬 Zalo Gia Chủ', style: TextStyle(fontWeight: FontWeight.bold)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Gửi tin nhắn đến: $name (${event.soDienThoai})', style: const TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 12),
              TextField(
                controller: textCtrl,
                maxLines: 5,
                decoration: const InputDecoration(
                  labelText: 'Nội dung tin nhắn mẫu',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
          actions: [
            OutlinedButton.icon(
              icon: const Icon(Icons.copy),
              label: const Text('Sao chép'),
              onPressed: () {
                Clipboard.setData(ClipboardData(text: textCtrl.text));
                HapticService.light();
                ScaffoldMessenger.of(ctx).showSnackBar(
                  const SnackBar(content: Text('Đã sao chép nội dung tin nhắn mẫu'), duration: Duration(seconds: 2)),
                );
              },
            ),
            ElevatedButton.icon(
              icon: const Icon(Icons.open_in_new),
              label: const Text('Mở Zalo'),
              onPressed: () {
                Navigator.pop(ctx);
                _openZalo(event.soDienThoai!);
              },
            ),
          ],
        );
      },
    );
  }

  Widget _buildRitualHubCard(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFF8C2323), // primary (Đỏ trầm chu sa)
            Color(0xFFC68B59), // secondary (Vàng hổ phách)
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF8C2323).withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            HapticService.light();
            SoundService.playClick();
            context.push('/ritual-session');
          },
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Text('🪘', style: TextStyle(fontSize: 22)),
                          SizedBox(width: 8),
                          Text(
                            'Phòng Hành Lễ Số',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Mõ, chuỗi hạt, chuông đồng ảo đầy đủ âm thanh chân thực khi đi cúng ngoài.',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.9),
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.arrow_forward_ios,
                  color: Colors.white70,
                  size: 16,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildXemNgayCard(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFF0F5132), // Forest green
            Color(0xFF198754), // Mint/Jade green
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0F5132).withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            HapticService.light();
            SoundService.playClick();
            context.push('/xem-ngay-wizard');
          },
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Text('📅', style: TextStyle(fontSize: 22)),
                          SizedBox(width: 8),
                          Text(
                            'Trợ Lý Xem Ngày Lành',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Tìm ngày cát tường hoàng đạo hợp tuổi gia chủ, tự động lập lịch cúng và chuẩn bị sớ điệp.',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.9),
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.arrow_forward_ios,
                  color: Colors.white70,
                  size: 16,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
