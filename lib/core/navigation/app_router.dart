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
import '../../presentation/screens/so_preview_screen.dart';
import '../../presentation/screens/khach_hang/khach_hang_detail_screen.dart';
import '../../presentation/screens/khach_hang/khach_hang_edit_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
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
        final vanKhan = state.extra as VanKhan;
        return VanKhanDetailScreen(vanKhan: vanKhan);
      },
    ),
    GoRoute(
      path: '/nghi-le-detail',
      builder: (context, state) {
        final nghiLe = state.extra as NghiLe;
        return NghiLeDetailScreen(nghiLe: nghiLe);
      },
    ),
    GoRoute(
      path: '/so-preview',
      builder: (context, state) {
        final args = state.extra as Map<String, dynamic>;
        return SoPreviewScreen(
          template: args['template'] as SoTemplate,
          giaChu: args['giaChu'] as ThongTinGiaChu,
        );
      },
    ),
    GoRoute(
      path: '/khach-hang-detail',
      builder: (context, state) {
        final khachHang = state.extra as KhachHang;
        return KhachHangDetailScreen(khachHang: khachHang);
      },
    ),
    GoRoute(
      path: '/khach-hang-edit',
      builder: (context, state) {
        final khachHang = state.extra as KhachHang?;
        return KhachHangEditScreen(khachHang: khachHang);
      },
    ),
  ],
);

