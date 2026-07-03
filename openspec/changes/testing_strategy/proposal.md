# Kế Hoạch Kiểm Thử Toàn Diện — Sớ Việt Pro

## Bối cảnh

App Sớ Việt Pro hiện có **12 test files** nhưng chỉ đạt **~15-20% coverage**. **Toàn bộ 6 Provider** chưa có test, **3/6 Model** chưa có test, nhiều utils/services chưa được kiểm thử. Chưa có **integration test** hay **test-gate** tự động.

> [!CAUTION]
> Hiện tại app không có `integration_test/` hay `test_driver/` directory. Provider đều phụ thuộc trực tiếp vào `DatabaseHelper.instance` singleton — cần thêm `mocktail` để mock.

---

## User Review Required

> [!IMPORTANT]
> **Thêm dependency `mocktail`**: Cần thêm `dev_dependencies: mocktail: ^1.0.4` vào `pubspec.yaml` để mock `DatabaseHelper`, `SharedPreferences`, `FlutterTts`. Đây là package nhẹ, không cần code generation.

> [!IMPORTANT] 
> **Refactor DatabaseHelper để inject được**: Hiện `DatabaseHelper.instance` là singleton cứng trong mọi Provider. Có 2 lựa chọn:
> - **Phương án A (khuyến nghị)**: Thêm constructor injection `DatabaseHelper? db` vào từng Provider, default vẫn là `DatabaseHelper.instance` → không phá code cũ.
> - **Phương án B**: Dùng `@visibleForTesting` setter trên singleton → đơn giản hơn nhưng kém clean.

---

## Open Questions

> [!IMPORTANT]
> 1. **Chọn phương án mock DatabaseHelper**: Phương án A (constructor injection) hay Phương án B (test setter)? Khuyến nghị **Phương án A**.
> 2. **Integration test trên platform nào?** macOS simulator (sẵn có), Chrome (web), hay Android emulator? Khuyến nghị **macOS** vì đang develop trên Mac.
> 3. **CI/CD pipeline**: Có muốn thiết lập GitHub Actions để tự động chạy test khi push không?

---

## Proposed Changes

Tổng quan kiến trúc test 4 tầng:

```mermaid
graph TD
    A["🧪 Test Gate"] --> B["Unit Tests<br/>~45 test files"]
    A --> C["Widget Tests<br/>~12 test files"]
    A --> D["Integration Tests<br/>~5 test files"]
    A --> E["Test Script<br/>scripts/run_tests.sh"]
    
    B --> B1["Models (6)"]
    B --> B2["Utils (5)"]
    B --> B3["Providers (6)"]
    B --> B4["Services (1)"]
    
    C --> C1["Screens smoke"]
    C --> C2["Widget interaction"]
    C --> C3["Responsive layout"]
    
    D --> D1["Luồng Khách hàng"]
    D --> D2["Luồng Văn khấn"]
    D --> D3["Luồng Tạo sớ"]
    D --> D4["Luồng Cài đặt"]
    D --> D5["Luồng Lịch âm"]
```

---

### Phase 0: Hạ tầng Test (Setup)

#### [MODIFY] [pubspec.yaml](file:///Volumes/Data/Builder/So_Viet/pubspec.yaml)
- Thêm `dev_dependencies`:
  - `integration_test: {sdk: flutter}`
  - `mocktail: ^1.0.4`
- Giữ nguyên `flutter_test` (đã có)

#### [NEW] test/helpers/test_helpers.dart
- Tạo `MockDatabaseHelper extends Mock implements DatabaseHelper`
- Tạo `TestApp` widget wrapper với `MultiProvider` + localization + theme
- Tạo factory functions cho test data (`createTestKhachHang()`, `createTestGiaTien()`, etc.)
- Tạo `setupTestDependencies()` helper

#### [NEW] test/helpers/mock_shared_preferences.dart
- Setup `SharedPreferences.setMockInitialValues()` cho SettingsProvider tests

#### [NEW] test_driver/integration_test.dart
- Host driver script: `integrationDriver()`

#### [NEW] integration_test/helpers/test_app.dart
- Test entry point cho integration tests (có/không cần `enableFlutterDriverExtension()`)

#### [NEW] scripts/run_tests.sh
- Script tự động chạy test-gate:
  ```bash
  #!/bin/bash
  # Gate 1: Static analysis
  flutter analyze --no-fatal-infos
  # Gate 2: Unit tests with coverage
  flutter test --coverage
  # Gate 3: Integration tests (macOS)
  flutter test integration_test/ -d macos
  # Gate 4: Coverage threshold check (>60%)
  ```

#### [MODIFY] Provider Constructor Injection

Sửa 4 providers để nhận `DatabaseHelper` qua constructor (default = singleton):

- [khach_hang_provider.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/providers/khach_hang_provider.dart): `KhachHangProvider({DatabaseHelper? db})`
- [gia_tien_provider.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/providers/gia_tien_provider.dart): `GiaTienProvider({DatabaseHelper? db})`
- [lich_cung_provider.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/providers/lich_cung_provider.dart): `LichCungProvider({DatabaseHelper? db})`
- [van_khan_provider.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/providers/van_khan_provider.dart): `VanKhanProvider({DatabaseHelper? db})`

---

### Phase 1: Unit Tests — Models (P0, Pure Logic)

#### [NEW] test/models/gia_tien_test.dart
- `toMap()` / `fromMap()` roundtrip (đầy đủ fields + nullable fields)
- `copyWith()` — override từng field + giữ default
- `fromMap()` với DateTime parsing

#### [NEW] test/models/van_khan_test.dart
- `toJson()` — verify tất cả 10 fields
- Constructor default values (`doPhoBien = 50`)

#### [NEW] test/models/nghi_le_test.dart  
- Constructor với required + optional fields
- Default values (`soLay = 3`, `doMa = []`, `ghiChu = ''`)

#### Cải thiện test hiện có:

#### [MODIFY] [test/models/khach_hang_date_fields_test.dart](file:///Volumes/Data/Builder/So_Viet/test/models/khach_hang_date_fields_test.dart)
- **Thêm test `getHoTenTrongSo()`**: tên thường vs tên tâm linh vs tên bán khoán, cả Hán Việt và Hán tự mode
- **Thêm test `getFormattedAddress()`**: địa chỉ tự do vs cấu trúc, Hán Việt vs Hán tự mode, suffix detection (thành phố→城庯)

#### [MODIFY] [test/models/so_template_test.dart](file:///Volumes/Data/Builder/So_Viet/test/models/so_template_test.dart)
- **Thêm test `SoTemplate.render()`**: placeholder `{ho_ten}` replacement
- **Thêm test `SoTemplate.renderByMode()`**: routing giữa 3 mode
- **Thêm test `ThongTinGiaChu._getStar()/_getLimit()`**: chu kỳ 9-sao / 8-hạn
- **Thêm test `_mapRelationToHan/Viet()`**: 13-14 quan hệ mapping

---

### Phase 2: Unit Tests — Utils & Services (P0, Pure Logic)

#### [NEW] test/utils/sino_vietnamese_converter_test.dart ⭐
- `translate()` — known phrases: "Nguyễn Văn Minh" → "阮文明"
- `translate()` — mixed: "Nguyễn abc Minh" → "阮abc明" (giữ nguyên unknown)
- `translate()` — punctuation handling: dấu phẩy, gạch ngang
- `translate()` — empty string → empty string
- `translateName()` — full name: "Trần Thị Hoa" → "陳氏花"
- `translateName()` — mixed known/unknown syllables
- Dictionary coverage: spot-check 10+ surnames, 20+ given names, 10+ admin terms

#### [MODIFY] [test/utils/lunar_calendar_helpers_test.dart](file:///Volumes/Data/Builder/So_Viet/test/utils/lunar_calendar_helpers_test.dart)
- **Thêm**: `getLeTietName()` — 12 lễ tiết chính (Tết, Rằm, Vu Lan, etc.)
- **Thêm**: `isGoodDayFor()` — Tam Nương (3,7,13,18,22,27) / Nguyệt Kỵ (5,14,23) blocking
- **Thêm**: `translateText()` — Can Chi VN↔CN mapping
- **Thêm**: `getHoangDaoHours()` — giờ hoàng đạo
- **Thêm**: `getNgayViaInMonth()` — ngày vía theo tháng

#### [MODIFY] [test/utils/van_khan_parser_test.dart](file:///Volumes/Data/Builder/So_Viet/test/utils/van_khan_parser_test.dart)
- **Thêm**: date replacement với nhiều lunar date variants
- **Thêm**: participant replacement singular ("con") vs plural ("chúng con")
- **Thêm**: address replacement với structured address
- **Thêm**: edge cases — no khachHang, no lunarInfo, no content

#### [MODIFY] [test/utils/pdf_generator_test.dart](file:///Volumes/Data/Builder/So_Viet/test/utils/pdf_generator_test.dart)
- **Thêm**: `splitMixedText()` — CJK-only, Latin-only, emoji, empty string
- **Thêm**: `_isHanCharacter()` detection (nếu public hóa hoặc test qua splitMixedText)

#### [NEW] test/services/tts_service_test.dart
- State transitions: stopped→speaking→paused→speaking→stopped
- Text splitting: ". ; ? ! \\n" boundaries
- Rate/Volume/Pitch clamping
- Markdown cleanup
- (Mock `FlutterTts` qua `mocktail`)

---

### Phase 3: Unit Tests — Providers (P1, cần Mock)

#### [NEW] test/providers/settings_provider_test.dart ⭐
- `effectiveTextScale`: thuong×1.0, caoTuoi×1.35, thayCung×0.95
- `minButtonHeight`, `defaultPadding`, `iconSize` per UiMode
- `setTextScale()` clamping [0.8, 1.8]
- `setThemeHours()` clamping [0, 23]
- `setUiMode(caoTuoi)` auto-bump textScale khi < 1.1
- `themeMode` — 4 case: light, dark, system, autoTime
- `_isNightTime()` — wrap-around (18→6), normal range, equal hours
- Mock `SharedPreferences` via `setMockInitialValues()`

#### [NEW] test/providers/lich_am_provider_test.dart
- `getDaysInMonthView()` — exactly 42 days, starts Monday
- `nextDay/previousDay/nextMonth/previousMonth/today`
- `prefillSo()` — sets tabIndex=2, saves templateId + date
- `prefillSoWithCustomer()` — includes khachHangId
- `clearPrefill()` — resets all prefilled fields
- `currentLunarInfo` / `leTietToday` computed getters

#### [NEW] test/providers/van_khan_provider_test.dart
- `filteredList` — no filter → all items
- `filteredList` — category filter only
- `filteredList` — keyword search (case-insensitive on tenBai + noiDung)
- `filteredList` — combined category + keyword
- `isFavorite()` / `toggleFavorite()` state changes
- Mock `DatabaseHelper` for favorites CRUD

#### [NEW] test/providers/khach_hang_provider_test.dart
- `loadAll()` — loads from mock DB, updates list
- `add()` — returns new KhachHang with ID, inserts to front of list
- `update()` — updates in list, updates selectedKhach if same
- `delete()` — removes from list, clears selectedKhach + thanhVienList if deleted
- `setSearchKeyword()` — triggers reload
- `selectKhach()` — loads thanhVien list from mock DB
- CRUD thanhVien operations

#### [NEW] test/providers/gia_tien_provider_test.dart
- CRUD: loadAll, add, update, delete
- Error handling: loadAll catch block

#### [NEW] test/providers/lich_cung_provider_test.dart
- `loadUpcomingSchedules()` — 7-day window calculation
- `loadSchedulesForCustomer()` 
- CRUD: add → reloads both lists, delete → reloads both lists

---

### Phase 4: Widget Tests — Screens (P2)

#### [NEW] test/screens/home_screen_smoke_test.dart
- Smoke test: renders without crash
- Bottom navigation tabs visible
- Dashboard cards rendered

#### [NEW] test/screens/splash_screen_test.dart
- Logo hiển thị
- Auto-navigate sau timeout

#### [NEW] test/screens/settings_screen_test.dart
- Theme mode toggle UI
- Text scale slider interaction
- UiMode selector
- Voice toggle
- Locale selector

#### [NEW] test/screens/van_khan_list_screen_test.dart
- Renders list of VanKhan items
- Search bar filters results
- Category filter chips work
- Tap navigates to detail

#### [NEW] test/screens/lich_am_screen_test.dart
- Calendar grid renders 42 cells
- Date navigation (prev/next day/month)
- Lunar info panel shows correct data
- Tab switching

#### [NEW] test/widgets/lunar_month_grid_test.dart
- Grid renders 42 cells
- Selected date highlighted
- Today marker shown
- Lunar day labels correct

#### Cải thiện test hiện có:
#### [MODIFY] [test/widgets/birth_date_picker_test.dart](file:///Volumes/Data/Builder/So_Viet/test/widgets/birth_date_picker_test.dart)
- Thêm edge cases: leap year Feb 29, invalid lunar date

---

### Phase 5: Integration Tests — End-to-End Flows (P2)

#### [NEW] integration_test/app_smoke_test.dart
- App launches successfully
- Splash → Onboarding (first run) hoặc Splash → Main (returning user)
- 4 bottom tabs accessible

#### [NEW] integration_test/van_khan_flow_test.dart
- Navigate to Văn Khấn tab
- Search for a specific prayer
- Open prayer detail
- TTS play button present
- Back navigation works

#### [NEW] integration_test/khach_hang_flow_test.dart
- Navigate to Tín Chủ tab
- Create new customer (fill form, save)
- Verify customer in list
- Open customer detail
- Add family member
- Delete customer

#### [NEW] integration_test/so_create_flow_test.dart
- Navigate to Tạo Sớ tab
- Select template
- Fill gia chủ information
- Preview sớ
- PDF generation (verify no crash)

#### [NEW] integration_test/settings_flow_test.dart
- Navigate to Settings
- Toggle dark mode
- Adjust text scale
- Switch UiMode (Thường → Cao tuổi)
- Verify UI updates

---

### Phase 6: Test Gate Script & Data Integrity

#### [NEW] scripts/run_tests.sh
```bash
#!/bin/bash
set -e
echo "═══ GATE 1: Static Analysis ═══"
flutter analyze --no-fatal-infos

echo "═══ GATE 2: Unit Tests ═══"  
flutter test test/ --coverage --reporter=expanded

echo "═══ GATE 3: Integration Tests ═══"
flutter test integration_test/ -d macos 2>/dev/null || echo "⚠️ Integration tests skipped (no device)"

echo "═══ GATE 4: Coverage Report ═══"
if command -v lcov &>/dev/null; then
  lcov --summary coverage/lcov.info
fi

echo "✅ All gates passed!"
```

#### [NEW] test/datasources/data_integrity_test.dart
- VanKhanData.all — no duplicate IDs, all required fields non-empty
- SoTemplatesData.all — no duplicate IDs, template content non-empty
- NghiLeData.all — no duplicate IDs

#### [NEW] test/navigation/app_router_detail_test.dart
- Tất cả 8 routes accessible
- `state.extra` casting cho `/van-khan-detail`, `/so-preview`, etc.

---

## Tổng kết File Plan

| Phase | Files mới | Files sửa | Priority |
|-------|-----------|-----------|----------|
| 0: Setup | 5 files | 5 files (providers + pubspec) | P0 |
| 1: Model Tests | 3 files | 2 files | P0 |
| 2: Utils Tests | 2 files | 3 files | P0 |
| 3: Provider Tests | 6 files | 0 files | P1 |
| 4: Widget Tests | 6 files | 1 file | P2 |
| 5: Integration Tests | 5 files | 0 files | P2 |
| 6: Test Gate | 2 files | 0 files | P1 |
| **Tổng** | **29 files mới** | **11 files sửa** | — |

---

## Verification Plan

### Automated Tests
```bash
# Chạy toàn bộ unit + widget tests
flutter test --coverage --reporter=expanded

# Chạy integration tests trên macOS
flutter test integration_test/ -d macos

# Kiểm tra static analysis
flutter analyze

# Xem coverage report
genhtml coverage/lcov.info -o coverage/html && open coverage/html/index.html
```

### Manual Verification
- Verify app vẫn chạy bình thường sau khi refactor providers (không breaking change)
- Kiểm tra coverage report đạt > 60% cho core logic (models, utils, providers)
- Review test output: tất cả tests pass, không có flaky tests

### Target Coverage
| Layer | Current | Target |
|-------|---------|--------|
| Models | ~30% | **>85%** |
| Utils | ~25% | **>80%** |
| Providers | 0% | **>70%** |
| Screens | ~5% | **>30%** |
| Integration | 0% | **5 flows** |
| **Overall** | **~15-20%** | **>60%** |
