import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../data/models/van_khan.dart';
import '../../data/models/nghi_le.dart';
import '../../data/models/so_template.dart';
import '../../data/models/khach_hang.dart';
import '../../presentation/screens/splash_screen.dart';
import '../../presentation/screens/onboarding/onboarding_screen.dart';
import '../../presentation/screens/main_navigation.dart';
import '../../presentation/screens/settings_screen.dart';
import '../../presentation/screens/van_khan_detail_screen.dart';
import '../../presentation/screens/nghi_le_detail_screen.dart';
import '../../presentation/screens/nghi_le_list_screen.dart';
import '../../presentation/screens/so_preview_screen.dart';
import '../../presentation/screens/khach_hang/khach_hang_detail_screen.dart';
import '../../presentation/screens/khach_hang/khach_hang_edit_screen.dart';
import '../../presentation/screens/so_history_screen.dart';
import '../../presentation/screens/ritual_session_screen.dart';
import '../../presentation/screens/xem_ngay_wizard_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  // Global error page — shown when navigation fails
  errorBuilder: (context, state) => _RouterErrorPage(
    error: state.error,
    path: state.uri.toString(),
  ),
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: '/onboarding',
      builder: (context, state) => const OnboardingScreen(),
    ),
    GoRoute(
      path: '/main',
      builder: (context, state) => const MainNavigation(),
    ),
    GoRoute(
      path: '/settings',
      builder: (context, state) => const SettingsScreen(),
    ),
    GoRoute(
      path: '/van-khan-detail',
      builder: (context, state) {
        final extra = state.extra;
        if (extra is! VanKhan) {
          return _RouterErrorPage(
            error: null,
            path: '/van-khan-detail',
            message: 'Dữ liệu bài văn khấn không hợp lệ',
          );
        }
        return VanKhanDetailScreen(vanKhan: extra);
      },
    ),
    GoRoute(
      path: '/nghi-le-detail',
      builder: (context, state) {
        final extra = state.extra;
        if (extra is! NghiLe) {
          return _RouterErrorPage(
            error: null,
            path: '/nghi-le-detail',
            message: 'Dữ liệu nghi lễ không hợp lệ',
          );
        }
        return NghiLeDetailScreen(nghiLe: extra);
      },
    ),
    GoRoute(
      path: '/nghi-le-list',
      builder: (context, state) => const NghiLeListScreen(),
    ),
    GoRoute(
      path: '/so-preview',
      builder: (context, state) {
        final args = state.extra;
        if (args is! Map<String, dynamic> ||
            args['template'] is! SoTemplate ||
            args['giaChu'] is! ThongTinGiaChu) {
          return _RouterErrorPage(
            error: null,
            path: '/so-preview',
            message: 'Dữ liệu sớ không hợp lệ',
          );
        }
        return SoPreviewScreen(
          template: args['template'] as SoTemplate,
          giaChu: args['giaChu'] as ThongTinGiaChu,
        );
      },
    ),
    GoRoute(
      path: '/khach-hang-detail',
      builder: (context, state) {
        final extra = state.extra;
        if (extra is! KhachHang) {
          return _RouterErrorPage(
            error: null,
            path: '/khach-hang-detail',
            message: 'Dữ liệu gia chủ không hợp lệ',
          );
        }
        return KhachHangDetailScreen(khachHang: extra);
      },
    ),
    GoRoute(
      path: '/khach-hang-edit',
      builder: (context, state) {
        final khachHang = state.extra as KhachHang?;
        return KhachHangEditScreen(khachHang: khachHang);
      },
    ),
    GoRoute(
      path: '/so-history',
      builder: (context, state) {
        final khachHangId = state.extra as int?;
        return SoHistoryScreen(khachHangId: khachHangId);
      },
    ),
    GoRoute(
      path: '/ritual-session',
      builder: (context, state) => const RitualSessionScreen(),
    ),
    GoRoute(
      path: '/xem-ngay-wizard',
      builder: (context, state) => const XemNgayWizardScreen(),
    ),
  ],
);

/// Error page shown when navigation data is invalid or a route fails.
class _RouterErrorPage extends StatelessWidget {
  final Exception? error;
  final String path;
  final String? message;

  const _RouterErrorPage({
    required this.error,
    required this.path,
    this.message,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lỗi điều hướng'),
        leading: IconButton(
          icon: const Icon(Icons.home),
          onPressed: () => context.go('/main'),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.wrong_location_outlined,
                size: 64,
                color: theme.colorScheme.error,
              ),
              const SizedBox(height: 16),
              Text(
                message ?? 'Không thể mở trang này',
                style: theme.textTheme.titleMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'Dữ liệu đường dẫn bị thiếu hoặc không đúng.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              FilledButton.icon(
                onPressed: () => context.go('/main'),
                icon: const Icon(Icons.home),
                label: const Text('Về trang chủ'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
