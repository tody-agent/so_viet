# Design: Hướng dẫn nhanh Trang chủ & Khối gợi ý cúng lễ cá nhân hóa theo vai trò

## Context & Technical Approach

Tính năng này giải quyết hai nhu cầu chính: giúp người mới tiếp cận giao diện dễ dàng (qua hướng dẫn tương tác Trang chủ) và làm phong phú nội dung hàng ngày phù hợp với từng đối tượng sử dụng (qua thẻ Gợi ý cúng lễ).

Ngôn từ của tính năng được đơn giản hóa tối đa, tránh suy đoán và lạm dụng các thuật ngữ tôn giáo phức tạp, hướng tới sự dễ hiểu, thiết thực cho từng phân khúc: Gia chủ, Người cao tuổi, và Thầy cúng.

### Giải pháp kỹ thuật cho Hướng dẫn Trang chủ (Home Onboarding)
- **Cơ chế Highlight trực quan**: Sử dụng một `OverlayEntry` hoặc một widget `Stack` bọc ngoài `HomeScreen`. Sử dụng `GlobalKey` để đo đạc tọa độ và kích thước (`RenderBox`) của các widget mục tiêu nhằm vẽ lớp phủ tối mờ có khoét lỗ sáng (`CustomPainter` khoét lỗ `RRect`) bao quanh widget đó.
- **Thuyết minh bằng giọng nói (TTS)**: Sử dụng `TtsService.instance.speak` để đọc lời thuyết minh bằng tiếng Việt/tiếng Anh khi chuyển đổi mỗi bước, đồng bộ với cài đặt âm thanh của người dùng.
- **Thoát/Bỏ qua dễ dàng**: Cung cấp nút bỏ qua và tự động lưu trạng thái `homeTourCompleted = true` vào `SharedPreferences` thông qua `SettingsProvider` để không hiển thị lại ở lần truy cập sau.

### Giải pháp kỹ thuật cho Thẻ Gợi ý cúng lễ (`SpiritualGuidanceCard`)
- **Dữ liệu động theo thời gian & vai trò**: Lấy thông tin từ `LichAmProvider` (ngày âm lịch, lễ tiết) và `SettingsProvider` (giờ dương lịch, vai trò sử dụng `UiMode`).
- **Seeding Random ổn định trong ngày**: Sử dụng `Random(seed)` với seed tính bằng `year * 10000 + month * 100 + day` giúp việc hiển thị mẹo cúng tế ngẫu nhiên không bị thay đổi liên tục khi người dùng chuyển tab hoặc quay lại trang chủ trong cùng một ngày.
- **Giao diện Giấy Dó**: Thiết kế thẻ bo góc mộc mạc, viền vàng kim đồng bộ với ngôn ngữ thiết kế của ứng dụng.

---

## Proposed Changes

### Component 1: Cấu hình & Trạng thái

#### [MODIFY] [settings_provider.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/providers/settings_provider.dart)
- Thêm biến `bool _homeTourCompleted = false;`
- Getter `bool get homeTourCompleted => _homeTourCompleted;`
- Hàm lưu trạng thái:
  ```dart
  Future<void> setHomeTourCompleted(bool completed) async {
    _homeTourCompleted = completed;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('home_tour_completed', completed);
    notifyListeners();
  }
  
  Future<void> resetHomeTour() async {
    await setHomeTourCompleted(false);
  }
  ```
- Đọc giá trị `home_tour_completed` trong hàm `load()`.

---

### Component 2: Các Widget & Giao diện mới

#### [NEW] [home_onboarding_overlay.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/widgets/home_onboarding_overlay.dart)
- Lớp widget `HomeOnboardingOverlay` nhận danh sách các `GlobalKey` và thông tin chỉ dẫn cho từng bước.
- Lớp `HolePainter` vẽ nền tối mờ `Colors.black.withOpacity(0.75)` và loại bỏ vùng chữ nhật bo góc của widget cần highlight qua `Path.combine(PathOperation.difference, ...)`.
- Tính toán vị trí hiển thị của hộp chỉ dẫn: nếu tọa độ widget đích nằm ở nửa trên màn hình, hộp chỉ dẫn sẽ hiện ở nửa dưới, và ngược lại.

#### [NEW] [spiritual_guidance_card.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/widgets/spiritual_guidance_card.dart)
- Thẻ gợi ý pháp sự hàng ngày.
- Xây dựng lớp dữ liệu nội dung `GuidanceData` phân loại theo mốc giờ dương lịch, ngày lễ âm lịch, và mẹo hành lễ tương ứng với `UiMode.thuong`, `UiMode.caoTuoi`, `UiMode.thayCung`.
- Thiết kế layout thẻ thân thiện: tiêu đề có icon hoa sen `🪷 Gợi ý cúng lễ hôm nay`, nội dung hiển thị phân tách dòng rõ ràng, kích thước chữ co giãn linh hoạt theo vai trò.

#### [MODIFY] [home_screen.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/screens/home_screen.dart)
- Gán các `GlobalKey` vào các widget mục tiêu:
  - `lunarCardKey` cho thẻ Lịch Âm Dương.
  - `quickActionsKey` cho hàng phím chức năng nhanh.
  - `upcomingSchedulesKey` cho danh sách lịch lễ sắp tới.
  - `settingsActionKey` cho nút Cài đặt trên AppBar.
- Lồng `HomeOnboardingOverlay` vào `Stack` cùng với giao diện chính của `HomeScreen`, tự động kích hoạt nếu `!settings.homeTourCompleted` và chạy sau khi màn hình dựng xong (`addPostFrameCallback`).
- Thêm `SpiritualGuidanceCard` vào danh sách cột chính, nằm ngay dưới Lịch âm dương.

#### [MODIFY] [settings_screen.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/screens/settings_screen.dart)
- Thêm nút nhấn "Xem lại hướng dẫn màn hình chính" tại nhóm chức năng Hướng dẫn & Hỗ trợ, khi nhấn sẽ gọi `settings.resetHomeTour()` và chuyển người dùng về trang chủ để xem tour.

---

### Component 3: Chuỗi dịch thuật đa ngữ

#### [MODIFY] [app_vi.arb](file:///Volumes/Data/Builder/So_Viet/lib/l10n/app_vi.arb)
- Thêm các khóa phục vụ dịch thuật cho các bước Onboarding và nội dung gợi ý cúng lễ tiếng Việt.

#### [MODIFY] [app_en.arb](file:///Volumes/Data/Builder/So_Viet/lib/l10n/app_en.arb)
- Thêm các khóa tiếng Anh tương ứng.

---

## Verification

### Automated Tests
- Chạy `dart analyze` để quét lỗi cú pháp tĩnh.
- Viết file test đơn vị kiểm tra logic chuyển đổi lời chào theo giờ của `SpiritualGuidanceCard`.
- Chạy toàn bộ suite test: `flutter test`.

### Manual Verification
- Xóa bộ nhớ ứng dụng, mở lại trang chủ và hoàn thành tour hướng dẫn.
- Bật loa trì tụng tại trang chính và xác nhận có giọng thuyết minh tương ứng với từng bước hướng dẫn Bản Điện.
- Reset hướng dẫn từ Cài đặt để đảm bảo tính năng phát lại hoạt động đúng.
- Đổi giờ và đổi vai trò để xem khối gợi ý cúng lễ hiển thị đúng các mẫu lời khuyên và câu chào tương ứng.
