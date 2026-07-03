# Implementation Checklist - Khắc phục Font, Teleprompter & Gộp Gia quyến đọc sớ

## 1. Chuẩn bị Tài nguyên Font
- [x] 1.1 Sửa đổi file `assets/fonts/download_fonts.sh` để tải thêm font Noto Serif Italic.
- [x] 1.2 Thực hiện chạy script tải font hoặc tải các font sau vào thư mục `assets/fonts/`:
  - `NotoSerif-Regular.ttf`
  - `NotoSerif-Bold.ttf`
  - `NotoSerif-Italic.ttf`
  - `NotoSerifCJKsc-Regular.otf`
- [x] 1.3 Cấu hình `pubspec.yaml` để khai báo các font trên trong Flutter assets và fonts.

## 2. Gộp Gia quyến vào Sớ
- [x] 2.1 Cập nhật `lib/data/models/so_template.dart` để tích hợp `thanhViens` vào `ThongTinGiaChu`.
- [x] 2.2 Viết logic ánh xạ vai vế gia quyến sang tiếng Hán và Hán-Việt trong `ThongTinGiaChu.toMap()`.
- [x] 2.3 Sửa đổi `so_create_screen.dart` để gửi danh sách gia quyến vào `ThongTinGiaChu` và in gộp.
- [x] 2.4 Cập nhật `pdf_generator.dart` để load dữ liệu `toMap(isHanTu: true)` cho sớ chữ Hán tự.

## 3. Nâng cấp bộ đọc xướng sớ (TTS)
- [x] 3.1 Cập nhật `lib/core/services/tts_service.dart` định nghĩa `TtsState` và các `ValueNotifier`.
- [x] 3.2 Viết cơ chế đọc xướng sớ từng dòng (Line-by-Line Reader) với nhịp ngắt nghỉ chậm rãi và các lệnh `pause()`, `resume()`, `stop()`.

## 4. Dựng giao diện Máy nhắc chữ (Teleprompter)
- [x] 4.1 Tạo màn hình `lib/presentation/screens/teleprompter_screen.dart` hiển thị văn bản lớn và tự động cuộn đồng bộ.
- [x] 4.2 Tích hợp các nút điều khiển Teleprompter (Play/Pause/Stop, tốc độ, cỡ chữ).
- [x] 4.3 Liên kết nút mở Teleprompter trên màn hình chi tiết văn khấn và xem trước sớ.

## 5. Kiểm thử và Xác minh
- [x] 5.1 Chạy lệnh `flutter test` đảm bảo các kiểm thử hiện tại đạt yêu cầu.
- [x] 5.2 Kiểm thử thủ công ngoại tuyến, kiểm thử xướng đọc sớ gộp gia đình và kiểm thử các tính năng cuộn/điều khiển nhắc chữ.
