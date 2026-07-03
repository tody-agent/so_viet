# Implementation Checklist: Hướng dẫn Trang chủ & Gợi ý cúng lễ cá nhân hóa

## Nhóm 1: Trạng thái & Dịch thuật (Settings & Localization)
- [ ] 1.1 Cập nhật `SettingsProvider` (`lib/presentation/providers/settings_provider.dart`) để lưu trữ và quản lý trạng thái `homeTourCompleted` qua SharedPreferences.
- [ ] 1.2 Bổ sung các chuỗi dịch thuật cho tour hướng dẫn và khối gợi ý cúng lễ trong file tiếng Việt (`lib/l10n/app_vi.arb`).
- [ ] 1.3 Bổ sung các bản dịch tương ứng trong file tiếng Anh (`lib/l10n/app_en.arb`).
- [ ] 1.4 Chạy lệnh tạo code đa ngữ tự động: `flutter gen-l10n` hoặc chạy `flutter build` để đồng bộ hóa `AppLocalizations`.

## Nhóm 2: Giao diện Gợi ý cúng lễ (Spiritual Guidance Card)
- [ ] 2.1 Tạo mới widget `SpiritualGuidanceCard` (`lib/presentation/widgets/spiritual_guidance_card.dart`).
- [ ] 2.2 Thiết lập logic phân loại câu chào theo giờ dương lịch (Sáng/Trưa/Chiều/Tối).
- [ ] 2.3 Thiết lập logic phân tích sự kiện âm lịch (Mùng 1, Rằm, ngày Vía Thánh Phật) từ `LunarCalendarUtil`.
- [ ] 2.4 Thiết lập danh sách mẹo cúng tế ngẫu nhiên của các thầy và thống kê thói quen đạo hữu, cá nhân hóa theo vai trò `UiMode`.
- [ ] 2.5 Kiểm soát tính ngẫu nhiên đổi ngày bằng Seed ổn định (`Random` theo mã số ngày) và hiển thị bố cục thẻ giấy dó tinh tế.

## Nhóm 3: Giao diện Hướng dẫn Trang chủ (Home Onboarding)
- [ ] 3.1 Tạo mới widget `HomeOnboardingOverlay` (`lib/presentation/widgets/home_onboarding_overlay.dart`).
- [ ] 3.2 Xây dựng lớp vẽ `HolePainter` để cắt lỗ sáng xung quanh widget cần chỉ dẫn và phủ mờ các vùng xung quanh.
- [ ] 3.3 Thiết kế hộp hội thoại hướng dẫn dễ hiểu, tự động thay đổi vị trí hiện (trên/dưới) tùy theo tọa độ vùng sáng để tránh che mắt người dùng.
- [ ] 3.4 Liên kết với `TtsService` để tự động đọc thuyết minh hướng dẫn tương ứng với vai trò người dùng khi chuyển mỗi bước (nếu loa trì tụng bật).

## Nhóm 4: Tích hợp vào màn hình (Integration)
- [ ] 4.1 Cập nhật `HomeScreen` (`lib/presentation/screens/home_screen.dart`) để gán các `GlobalKey` và chèn thẻ `SpiritualGuidanceCard` vào cột chính.
- [ ] 4.2 Nhúng `HomeOnboardingOverlay` vào Stack của màn hình chính và kích hoạt tự động sau khi khung hình đầu tiên dựng xong.
- [ ] 4.3 Cập nhật `SettingsScreen` (`lib/presentation/screens/settings_screen.dart`) bổ sung nút xem lại hướng dẫn màn hình chính.

## Nhóm 5: Kiểm tra & Xác minh (Verification)
- [ ] 5.1 Chạy lệnh phân tích tĩnh để bảo đảm không phát sinh lỗi hoặc cảnh báo của Dart:
  ```bash
  dart analyze
  ```
- [ ] 5.2 Viết widget test cơ bản cho `SpiritualGuidanceCard` để kiểm nghiệm việc hiển thị đúng nội dung theo thời khắc.
- [ ] 5.3 Chạy bộ kiểm thử hệ thống:
  ```bash
  flutter test
  ```
- [ ] 5.4 Chạy ứng dụng thực tế để kiểm tra thủ công luồng hướng dẫn, âm thanh thuyết minh và tính năng cá nhân hóa theo vai trò.
