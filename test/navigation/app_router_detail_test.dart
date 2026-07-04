import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import 'package:so_viet/core/navigation/app_router.dart';

void main() {
  group('AppRouter — cấu hình chi tiết', () {
    test('appRouter là GoRouter instance', () {
      expect(appRouter, isA<GoRouter>());
    });

    test('có đủ 13 routes', () {
      expect(appRouter.configuration.routes.length, equals(13));
    });

    test('initialLocation là /', () {
      expect(appRouter.routeInformationProvider.value.uri.path, equals('/'));
    });

    test('tất cả routes có path bắt đầu bằng /', () {
      for (final route in appRouter.configuration.routes) {
        if (route is GoRoute) {
          expect(route.path.startsWith('/'), isTrue,
              reason: 'Route "${route.path}" should start with /');
        }
      }
    });

    test('các routes chính được cấu hình đúng', () {
      final paths = appRouter.configuration.routes
          .whereType<GoRoute>()
          .map((r) => r.path)
          .toList();

      expect(paths, contains('/'));
      expect(paths, contains('/onboarding'));
      expect(paths, contains('/main'));
      expect(paths, contains('/settings'));
      expect(paths, contains('/van-khan-detail'));
      expect(paths, contains('/nghi-le-detail'));
      expect(paths, contains('/so-preview'));
      expect(paths, contains('/khach-hang-detail'));
      expect(paths, contains('/ritual-session'));
    });

    test('route /khach-hang-edit tồn tại', () {
      final paths = appRouter.configuration.routes
          .whereType<GoRoute>()
          .map((r) => r.path)
          .toList();

      expect(paths, contains('/khach-hang-edit'));
    });
  });
}
