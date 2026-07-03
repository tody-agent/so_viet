# Task List - Fix Dropdown Assertion and Test Failures

- [ ] **Phase 1: Implement Model Equality**
  - [ ] Implement `operator ==` and `hashCode` for `KhachHang` in `lib/data/models/khach_hang.dart`
  - [ ] Implement `operator ==` and `hashCode` for `ThanhVienGiaDinh` in `lib/data/models/khach_hang.dart`
- [ ] **Phase 2: Fix Core Utilities**
  - [ ] Update RegExp in `SinoVietnameseConverter.translate` to `RegExp(r'(\p{L}+|[^\p{L}]+)', unicode: true)` in `lib/core/utils/sino_vietnamese_converter.dart`
- [ ] **Phase 3: Fix Unit Tests**
  - [ ] Initialize `TestWidgetsFlutterBinding` in `test/services/tts_service_test.dart`
- [ ] **Phase 4: Add Integration Test**
  - [ ] Create `integration_test/so_create_flow_test.dart` to verify the dropdown selection and prevent regression
- [ ] **Phase 5: Verification**
  - [ ] Run unit tests for `sino_vietnamese_converter_test.dart`
  - [ ] Run unit tests for `tts_service_test.dart`
  - [ ] Run integration test `so_create_flow_test.dart`
  - [ ] Run all tests in the project
