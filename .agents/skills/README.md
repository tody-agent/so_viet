# Hướng dẫn sử dụng các Flutter Skills để phát triển hiệu quả

Thư mục `.agents/skills/` chứa 10 kỹ năng (Skills) Flutter hỗ trợ lập trình viên/AI Agent tự động hóa các tác vụ phổ biến:

## Danh sách các Skills và cách kích hoạt

### 1. `flutter-add-widget-preview`
- **Mục đích**: Thêm các widget preview trực tiếp giúp kiểm thử giao diện trực quan.
- **Sử dụng**: Kích hoạt khi thiết kế UI component mới để xem nhanh trạng thái render.

### 2. `flutter-add-widget-test`
- **Mục đích**: Tự động sinh file widget test để kiểm tra tương tác người dùng (tapped, scrolled, text input).
- **Sử dụng**: Kích hoạt sau khi hoàn thành một Widget/Screen mới để viết test.

### 3. `flutter-add-integration-test`
- **Mục đích**: Cấu hình Flutter Driver để tự động hóa luồng tương tác của người dùng trên thiết bị thật/giả lập.
- **Sử dụng**: Kích hoạt để viết integration test cho các luồng chính (như in sớ, tìm văn khấn).

### 4. `flutter-apply-architecture-best-practices`
- **Mục đích**: Áp dụng mô hình kiến trúc phân lớp (UI - Logic - Data/Provider).
- **Sử dụng**: Tham chiếu khi refactor code hoặc tạo thêm các module mới để đảm bảo tính nhất quán.

### 5. `flutter-build-responsive-layout`
- **Mục đích**: Hướng dẫn xây dựng giao diện tương thích đa thiết bị (Mobile, Tablet, Desktop) sử dụng `LayoutBuilder`, `MediaQuery`.
- **Sử dụng**: Kích hoạt khi cần tối ưu giao diện hỗ trợ người lớn tuổi và các cỡ màn hình khác nhau.

### 6. `flutter-fix-layout-issues`
- **Mục đích**: Sửa lỗi giao diện Flutter phổ biến như Overflow, Unbounded constraints.
- **Sử dụng**: Kích hoạt ngay khi gặp lỗi RenderFlex/Overflow khi chạy app.

### 7. `flutter-implement-json-serialization`
- **Mục đích**: Tự động sinh mapper `fromJson` và `toJson` sử dụng `dart:convert`.
- **Sử dụng**: Kích hoạt khi làm việc với API hoặc lưu trữ DB cục bộ.

### 8. `flutter-setup-declarative-routing`
- **Mục đích**: Cấu hình `go_router` cho việc điều hướng và deep linking.
- **Sử dụng**: Khi cần mở rộng sơ đồ chuyển màn hình.

### 9. `flutter-setup-localization`
- **Mục đích**: Cấu hình đa ngôn ngữ với `flutter_localizations` và `intl`.
- **Sử dụng**: Khi bắt đầu triển khai dịch thuật cho ứng dụng.

### 10. `flutter-use-http-package`
- **Mục đích**: Thực hiện gọi API REST sử dụng package `http`.
- **Sử dụng**: Khi cần kết nối với backend để đồng bộ hóa dữ liệu.

---
🪷 *Sử dụng các skill này giúp tăng tốc độ lập trình và giữ code sạch, chuẩn hóa.* 🪷
