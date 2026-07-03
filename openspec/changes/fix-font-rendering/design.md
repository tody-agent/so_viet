# Design: Khắc phục Font, Teleprompter & Gộp Gia quyến đọc sớ

## Context & Technical Approach
Ứng dụng Sớ Việt Pro cần nâng cấp để hỗ trợ in sớ gộp gia quyến và xướng đọc sớ theo kiểu thầy cúng kèm theo máy nhắc chữ Teleprompter tự động cuộn trang.
- Giải pháp kỹ thuật:
  1. **Bundle Fonts:** Đóng gói font `NotoSerif` và `NotoSerifCJKsc` vào assets để in offline.
  2. **Gia quyến:** Mở rộng `ThongTinGiaChu` chứa `List<ThanhVienGiaDinh>`. Tạo hàm chuyển đổi sang cấu trúc xướng đọc Hán-Việt (`thê`, `nam tử`...) và Hán tự (`妻：`, `男子：`...) chèn vào placeholder `{nam_sinh}`.
  3. **TTS Line-by-Line:** Tích hợp bộ đọc từng dòng trong `TtsService` sử dụng `Future.delayed` để trì hoãn giữa các câu (mô phỏng nhịp đọc thầy cúng). Expose trạng thái `TtsState` và `lineIndex` qua `ValueNotifier`.
  4. **Teleprompter UI:** Thiết kế màn hình nhắc chữ `TeleprompterScreen` sử dụng `ScrollController.animateTo` tự động cuộn theo `lineIndex` được cập nhật từ `TtsService`.

## Proposed Changes

### Data Model & Processing
#### [MODIFY] [so_template.dart](file:///Volumes/Data/Builder/So_Viet/lib/data/models/so_template.dart)
- Thêm `List<ThanhVienGiaDinh>? thanhViens` vào `ThongTinGiaChu`.
- Sửa đổi `toMap({bool isHanTu = false})` để sinh chuỗi gia quyến chèn vào `{nam_sinh}`.

#### [MODIFY] [so_create_screen.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/screens/so_create_screen.dart)
- Gửi danh sách `ThanhVienGiaDinh` được chọn vào `ThongTinGiaChu` thay vì gộp chuỗi thô.

### TTS & Teleprompter
#### [MODIFY] [tts_service.dart](file:///Volumes/Data/Builder/So_Viet/lib/core/services/tts_service.dart)
- Thêm `enum TtsState { speaking, paused, stopped }`.
- Thêm `ValueNotifier<TtsState> stateNotifier` và `ValueNotifier<int> lineIndexNotifier`.
- Thêm hàm `speakLines(List<String> lines)`, `pause()`, `resume()`, `stop()`.
- Logic đọc từng dòng ngắt nghỉ $1000\text{ms}$. Cấu hình `pitch = 0.85` và `speechRate = 0.38`.

#### [NEW] [teleprompter_screen.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/screens/teleprompter_screen.dart)
- Màn hình hiển thị danh sách dòng sớ với font lớn, tương phản cao.
- Sử dụng `ValueListenableBuilder` để highlight dòng hiện tại và điều khiển cuộn trang.
- Thêm thanh điều khiển Phát, Tạm dừng, Dừng, tốc độ và cỡ chữ.

### UI Integration
#### [MODIFY] [van_khan_detail_screen.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/screens/van_khan_detail_screen.dart)
- Thay thế nút loa bằng nút mở `TeleprompterScreen`.

#### [MODIFY] [so_preview_screen.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/screens/so_preview_screen.dart)
- Thêm nút mở `TeleprompterScreen` xướng đọc sớ.

## Verification
- Kiểm thử offline tạo sớ.
- Kiểm thử tạo sớ gộp gia quyến và xướng âm.
- Kiểm thử các thao tác Teleprompter: Phát, Tạm dừng, Tiếp tục, Dừng, chỉnh tốc độ.
