# Báo Cáo Thay Đổi: Giao Diện Trầm Hương & Đơn Giản Hóa Ngôn Từ

Tôi đã hoàn thành xuất sắc việc thiết kế lại bảng màu theo phong cách Trầm Hương & Gỗ Sồi ấm áp mang lại cảm giác bình an, thanh tịnh. Đồng thời, đã Việt hóa toàn bộ các ngôn từ Hán-Việt khó hiểu thành từ ngữ dân dã, dễ tiếp cận hơn cho bách gia trăm họ.

## Các thay đổi chính

### 1. Hệ thống màu sắc Trầm Hương & Gỗ Ấm áp (Agarwood & Oak Wood Theme)
- **Light Mode:**
  - Nền chủ đạo: Màu giấy dó kem nhạt, dịu ấm (`Color(0xFFFAF6EE)`).
  - Vùng chứa/Thao tác: Màu sữa ấm nhã nhặn (`Color(0xFFFDFBF7)`).
  - Màu nhấn (Primary): Đỏ chu sa trầm ấm (`Color(0xFF8C2323)`).
  - Màu phụ (Secondary): Vàng hổ phách cổ điển (`Color(0xFFC68B59)`).
- **Dark Mode:**
  - Nền chủ đạo: Nâu gỗ trầm hương sẫm thanh tịnh (`Color(0xFF261A16)`), tạo cảm giác ấm cúng, thư thái thay vì nền đen xám lạnh lẽo.
  - Vùng chứa/Thao tác: Nâu gỗ ấm trầm (`Color(0xFF332420)`).
  - Màu nhấn: Đỏ son sáng dịu (`Color(0xFFBA3C3C)`).
  - Màu phụ: Vàng hổ phách sáng (`Color(0xFFD49A44)`).
  - Màu chữ: Giấy dó kem vàng nhẹ (`Color(0xFFFAF3E0)`) chống mỏi mắt khi đọc khấn trong khu vực ít ánh sáng.

### 2. Tinh chỉnh giao diện các màn hình chính
- [settings_screen.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/screens/settings_screen.dart):
  - Cập nhật Card chính (`_heroCard`) sử dụng dải màu Gradient chuyển động từ Đỏ trầm sang Vàng hổ phách ấm.
  - Cập nhật toàn bộ các Icon điều hướng sang màu đỏ dynamic `AppColors.getPrimary(context)` để hiển thị rõ ràng trên nền gỗ tối.
- [home_screen.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/screens/home_screen.dart):
  - Cập nhật Ô Lịch âm hôm nay sử dụng dải màu Gradient từ Đỏ chu sa sang Vàng hổ phách dịu mắt và bóng đổ mịn màng.
- [van_khan_detail_screen.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/screens/van_khan_detail_screen.dart):
  - Đồng bộ hóa màu nền sớ khấn và khu vực chọn tín chủ sử dụng màu sắc dynamic, mang lại cảm giác thiền định, an lạc.

### 3. Đơn giản hóa dịch thuật dễ hiểu hơn (L10n)
- [app_vi.arb](file:///Volumes/Data/Builder/So_Viet/lib/l10n/app_vi.arb) & [app_en.arb](file:///Volumes/Data/Builder/So_Viet/lib/l10n/app_en.arb):
  - Việt hóa các thuật ngữ tâm linh phức tạp:
    - *Pháp Sắc Đàn Tràng* ➔ *Màu sắc giao diện*
    - *Pháp Ngữ Đàn Tràng (Ngôn ngữ)* ➔ *Ngôn ngữ hiển thị*
    - *Phương Thức Tác Pháp* ➔ *Chế độ hiển thị*
    - *Tự Hành Gia Chủ* ➔ *Gia chủ (Bản thường)*
    - *Pháp Sư Tác Pháp* ➔ *Thầy cúng / Pháp sư (Đầy đủ)*
    - *Kích Thước Pháp Tự* ➔ *Cỡ chữ văn khấn*
    - *Trì Tụng Âm Thanh (TTS)* ➔ *Giọng đọc văn khấn (TTS)*
    - *Quán Chiếu Chỉ Dẫn Khởi Tâm* ➔ *Xem lại hướng dẫn ban đầu*
    - *Cổ Bản Tham Chiếu* ➔ *Tài liệu cổ tham khảo*
    - *Lịch sử pháp bảo* ➔ *Thông tin ứng dụng*
    - *Thử Giọng Trì Tụng* ➔ *Thử giọng đọc*

### 4. Sửa lỗi kiểm thử tồn đọng
- [test_app.dart](file:///Volumes/Data/Builder/So_Viet/integration_test/helpers/test_app.dart): Bổ sung import `package:flutter_test/flutter_test.dart` bị thiếu để giải quyết lỗi `Undefined class 'WidgetTester'`.
- [app_router_detail_test.dart](file:///Volumes/Data/Builder/So_Viet/test/navigation/app_router_detail_test.dart): Cập nhật kỳ vọng số lượng route từ 8 lên 9 (do có thêm route `/khach-hang-edit`).
- [so_template.dart](file:///Volumes/Data/Builder/So_Viet/lib/data/models/so_template.dart): Bỏ khoảng trắng dư thừa khi dịch tên Sao/Hạn sang chữ Hán để hiển thị sớ chuẩn cổ luật (`Vân Hán` ➔ `雲漢` thay vì `雲 漢`).

---

## Kết quả kiểm thử tự động
- Chạy lệnh `flutter test` thành công 100% với **361 bài test vượt qua** (không có lỗi hay cảnh báo nào).
- Chạy lệnh `flutter analyze` sạch sẽ.
