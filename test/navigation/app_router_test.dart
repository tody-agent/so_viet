import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:so_viet/core/navigation/app_router.dart';

void main() {
  testWidgets('AppRouter config has expected routes', (tester) async {
    // Assert appRouter instance is a GoRouter
    expect(appRouter, isA<GoRouter>());

    // Verify initial route maps correctly
    final router = appRouter;
    expect(router.configuration.routes.isNotEmpty, true);

    // Let's verify '/' is configured
    final rootRoute = router.configuration.routes
        .firstWhere((r) => r is GoRoute && r.path == '/') as GoRoute;
    expect(rootRoute, isNotNull);
  });
}
