# Task: Kiểm Thử Toàn Diện Sớ Việt Pro

## Phase 0: Hạ tầng Test
- [x] Thêm dependencies vào pubspec.yaml (integration_test, mocktail)
- [x] Tạo test/helpers/test_helpers.dart (MockDB, TestApp, factories)
- [x] Tạo test/helpers/mock_shared_preferences.dart
- [x] Tạo test_driver/integration_test.dart
- [x] Tạo integration_test/helpers/test_app.dart
- [x] Tạo scripts/run_tests.sh
- [x] Refactor 4 providers: constructor injection DatabaseHelper

## Phase 1: Unit Tests — Models (P0) ⏳ Subagent đang viết
- [/] test/models/gia_tien_test.dart
- [/] test/models/van_khan_test.dart
- [/] test/models/nghi_le_test.dart
- [ ] Mở rộng test/models/khach_hang_date_fields_test.dart
- [ ] Mở rộng test/models/so_template_test.dart

## Phase 2: Unit Tests — Utils & Services (P0) ⏳ Subagent đang viết
- [/] test/utils/sino_vietnamese_converter_test.dart
- [ ] Mở rộng test/utils/lunar_calendar_helpers_test.dart
- [ ] Mở rộng test/utils/van_khan_parser_test.dart
- [ ] Mở rộng test/utils/pdf_generator_test.dart
- [/] test/services/tts_service_test.dart

## Phase 3: Unit Tests — Providers (P1) ⏳ Subagent đang viết
- [/] test/providers/settings_provider_test.dart
- [/] test/providers/lich_am_provider_test.dart
- [/] test/providers/van_khan_provider_test.dart
- [/] test/providers/khach_hang_provider_test.dart
- [/] test/providers/gia_tien_provider_test.dart
- [/] test/providers/lich_cung_provider_test.dart

## Phase 4: Widget Tests — Screens (P2)
- [ ] test/screens/home_screen_smoke_test.dart
- [ ] test/screens/splash_screen_test.dart
- [ ] test/screens/settings_screen_test.dart
- [ ] test/screens/van_khan_list_screen_test.dart
- [ ] test/screens/lich_am_screen_test.dart
- [ ] test/widgets/lunar_month_grid_test.dart

## Phase 5: Integration Tests (P2)
- [x] integration_test/app_smoke_test.dart
- [x] integration_test/van_khan_flow_test.dart
- [x] integration_test/khach_hang_flow_test.dart
- [x] integration_test/so_create_flow_test.dart
- [x] integration_test/settings_flow_test.dart

## Phase 6: Test Gate & Data Integrity
- [x] test/datasources/data_integrity_test.dart
- [x] test/navigation/app_router_detail_test.dart
- [x] Hoàn thiện scripts/run_tests.sh

## Verification
- [ ] flutter test --coverage pass
- [ ] flutter analyze pass
- [ ] Coverage > 60%
