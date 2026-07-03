# Kế Hoạch Triển Khai: Giao Diện Trầm Hương Ấm Áp & Việt Hóa Ngôn Từ Dễ Hiểu

Thay đổi toàn diện hệ thống màu sắc của ứng dụng Sớ Việt sang tông màu Gỗ Sồi ấm áp và Trầm Hương thanh tịnh, kết hợp sắc Vàng Hổ Phách dịu mắt để mang lại cảm giác bình an, hạnh phúc và ấm áp mỗi khi bách gia cúng lễ. Đồng thời, đơn giản hóa và Việt hóa các thuật ngữ Hán-Việt quá cổ kính, phức tạp thành ngôn từ đời thường dễ hiểu hơn cho mọi người dùng.

## User Review Required

> [!IMPORTANT]
> **Bảng màu Trầm Hương & Gỗ Ấm (Agarwood & Oak Wood):**
> - **Light Mode (Sáng):**
>   - Nền chủ đạo: Màu giấy dó kem sồi nhạt dịu ấm (`Color(0xFFFAF6EE)` - thay thế cho màu vàng sớ sáng cũ hơi chói).
>   - Vùng chứa/Thao tác: Màu sữa ấm (`Color(0xFFFDFBF7)`).
>   - Màu nhấn (Cinnabar Red): Đỏ chu sa trầm ấm áp, dịu nhẹ (`Color(0xFF8C2323)`).
>   - Màu phụ (Amber Gold): Vàng đồng cổ phác/hổ phách trầm ấm (`Color(0xFFC68B59)`).
> - **Dark Mode (Tối):**
>   - Nền chủ đạo: Nâu gỗ trầm hương sẫm thanh tịnh (`Color(0xFF261A16)` - thay thế cho nền đen xám tối tăm lạnh lẽo cũ).
>   - Vùng chứa/Thao tác: Nâu gỗ ấm sẫm (`Color(0xFF332420)`).
>   - Màu nhấn: Đỏ son sáng dịu (`Color(0xFFBA3C3C)`).
>   - Màu phụ: Vàng hổ phách sáng (`Color(0xFFD49A44)`).
>   - Màu văn bản chính: Giấy dó kem vàng nhẹ (`Color(0xFFFAF3E0)`) giúp dịu mắt tuyệt đối trong tối.

> [!TIP]
> **Đơn giản hóa ngôn từ dân dã, tôn nghiêm:**
> - *Pháp Sắc Đàn Tràng* -> *Chế độ giao diện (Màu sắc)*
> - *Pháp Ngữ Đàn Tràng* -> *Ngôn ngữ hiển thị*
> - *Phương Thức Tác Pháp* -> *Chế độ hiển thị*
> - *Tự Hành Gia Chủ* -> *Cho gia đình (Gia chủ)*
> - *Pháp Sư Tác Pháp* -> *Chuyên nghiệp (Pháp sư/Thầy cúng)*
> - *Thuận Thiên Thời* -> *Tự động (Theo máy)*
> - *Tự động theo thời gian* -> *Hẹn giờ theo thời gian cúng*
> - *Trì Tụng Âm Thanh (TTS)* -> *Giọng đọc văn khấn (TTS)*
> - *Quán Chiếu Chỉ Dẫn Khởi Tâm* -> *Xem hướng dẫn ban đầu*
> - *Lịch sử pháp bảo* -> *Thông tin ứng dụng*
> - *Thử Giọng Trì Tụng* -> *Thử giọng đọc mẫu*
> - *Cổ Bản Tham Chiếu* -> *Tài liệu tham khảo cổ*

## Open Questions

Không có câu hỏi mở lớn nào. Chúng tôi đã chọn các tông màu dựa trên triết lý thiền định trầm hương và gỗ ấm để tối ưu hóa sự bình an.

---

## Proposed Changes

Chúng tôi sẽ phân chia công việc thành các cấu phần chính sau:

### 1. Đơn giản hóa dịch thuật (L10n Vietnamese & English)

Cập nhật các từ khóa Sino-Vietnamese trong file dịch thuật để mang lại ngôn từ dễ hiểu, mộc mạc và thanh tịnh hơn.

#### [MODIFY] [app_vi.arb](file:///Volumes/Data/Builder/So_Viet/lib/l10n/app_vi.arb)
- Thay đổi các giá trị dịch như `labelDisplayMode`, `themeModeSystem`, `labelUsageMode`, `btnReplayOnboarding`, `msgTestVoiceSpeaker`, v.v.

#### [MODIFY] [app_en.arb](file:///Volumes/Data/Builder/So_Viet/lib/l10n/app_en.arb)
- Tương ứng cập nhật các dịch thuật tiếng Anh dễ hiểu hơn.

### 2. Định nghĩa lại bảng màu Trầm Hương & Gỗ Ấm (Colors System)

#### [MODIFY] [app_colors.dart](file:///Volumes/Data/Builder/So_Viet/lib/core/theme/app_colors.dart)
- Điều chỉnh các hằng số màu sắc truyền thống (`primary`, `secondary`, `paper`, `surface`, `textDark`...) và các phương thức `getPrimary()`, `getSecondary()`, `getPaper()`, `getPaperDark()`, `getTextDark()`, `getTextMedium()`, `getSurface()`, `getSurfaceVariant()` tương ứng với hệ màu mới trầm ấm, đem lại sự an lạc.

#### [MODIFY] [app_theme.dart](file:///Volumes/Data/Builder/So_Viet/lib/core/theme/app_theme.dart)
- Cấu hình lại `lightTheme` và `darkTheme` sử dụng các màu mới, đặc biệt là chỉnh sửa `scaffoldBackgroundColor` và `colorScheme` đồng bộ.

### 3. Cập nhật giao diện SettingsScreen & Màn hình chính

#### [MODIFY] [settings_screen.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/screens/settings_screen.dart)
- Thay đổi `_heroCard` và các icon, các tile điều hướng để sử dụng màu dynamic hòa hợp nhất với màu gỗ trầm hương.

#### [MODIFY] [home_screen.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/screens/home_screen.dart)
- Cập nhật Card lịch âm hôm nay sử dụng dải chuyển màu (Gradient) dịu dàng hơn từ Đỏ trầm sang Vàng hổ phách sẫm (không dùng đỏ chói rực).

#### [MODIFY] [van_khan_detail_screen.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/screens/van_khan_detail_screen.dart)
- Điều chỉnh màu viền và nền khu vực đọc văn khấn để tôn lên cảm giác đọc sớ cổ thư ký thanh tịnh.

---

## Verification Plan

### Giao thức Kiểm thử
1. Biên dịch lại toàn bộ ứng dụng và chạy phân tích tĩnh:
   `flutter analyze`
2. Tạo lại mã bản địa hóa:
   `flutter gen-l10n`

### Kiểm thử Giao diện (Thủ công)
- Bật giao diện sáng: Xác minh tông giấy dó ấm áp nhã nhặn, chữ nâu sẫm dễ chịu.
- Bật giao diện tối: Xác minh nền gỗ sồi/trầm hương sẫm màu ấm, viền vàng hổ phách dịu, hoàn toàn không bị chói.
- Đọc văn khấn: Cảm giác thanh tịnh giống như đang mở một cuốn kinh cổ trên bàn thờ gỗ trầm hương.
- Xem cài đặt: Các chữ từ ngữ hiển thị mộc mạc và trực quan (ví dụ: *Giao diện tối (Dịu mắt)*, *Giọng đọc văn khấn*).
