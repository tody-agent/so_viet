# Implementation Plan - Fix Dropdown Selection Assertion and Test Failures

This plan addresses:
1. The `DropdownButton` assertion error on the "Lập sớ khấn" (Create sớ) screen due to missing `operator ==` and `hashCode` overrides in `KhachHang` and `ThanhVienGiaDinh`.
2. The compilation and runtime failures of unit tests (`tts_service_test.dart` and `sino_vietnamese_converter_test.dart`).
3. Adding an integration test to prevent regressions of the dropdown selection flow.

## Proposed Changes

### Data Models

#### [MODIFY] [khach_hang.dart](file:///Volumes/Data/Builder/So_Viet/lib/data/models/khach_hang.dart)
- Override `operator ==` and `hashCode` on `KhachHang` class to compare based on the `id` field.
- Override `operator ==` and `hashCode` on `ThanhVienGiaDinh` class to compare based on the `id` field.

### Core Utilities

#### [MODIFY] [sino_vietnamese_converter.dart](file:///Volumes/Data/Builder/So_Viet/lib/core/utils/sino_vietnamese_converter.dart)
- Update the RegExp in `translate` to `RegExp(r'(\p{L}+|[^\p{L}]+)', unicode: true)`. This ensures uppercase accented characters like `NGUYỄN` are correctly parsed and translated, while spaces and punctuation are preserved.

### Unit Tests

#### [MODIFY] [tts_service_test.dart](file:///Volumes/Data/Builder/So_Viet/test/services/tts_service_test.dart)
- Call `TestWidgetsFlutterBinding.ensureInitialized()` in `setUpAll` inside the `TtsService singleton` group to ensure the platform channels can be mocked/handled.

### Integration Tests

#### [NEW] [so_create_flow_test.dart](file:///Volumes/Data/Builder/So_Viet/integration_test/so_create_flow_test.dart)
- Add a new integration test using `package:integration_test`.
- The test will pump the full app, populate a test customer, navigate to the "Tạo sớ" tab, select the customer in the dropdown, and verify no crash occurs and the form fills correctly.

---

## Verification Plan

### Automated Tests
Run unit and integration tests:
- `flutter test test/utils/sino_vietnamese_converter_test.dart`
- `flutter test test/services/tts_service_test.dart`
- `flutter test integration_test/so_create_flow_test.dart`
- `flutter test` (all tests)
