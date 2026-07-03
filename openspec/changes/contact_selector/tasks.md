# Implementation Checklist: Tích hợp chọn & gợi ý từ danh bạ điện thoại

## 1. Cấu hình ban đầu & Thư viện (Initial Setup)
- [ ] **1.1. Thêm dependencies**: Thêm `flutter_contacts: ^1.1.9` và `permission_handler: ^11.3.1` vào `pubspec.yaml`. Chạy `flutter pub get`.
  - *Xác minh*: Command `flutter pub get` chạy thành công không có lỗi conflict.
- [ ] **1.2. Cấu hình Android**: Thêm `<uses-permission android:name="android.permission.READ_CONTACTS" />` vào `android/app/src/main/AndroidManifest.xml`.
  - *Xác minh*: File manifest hợp lệ.
- [ ] **1.3. Cấu hình iOS**: Thêm `NSContactsUsageDescription` với nội dung giải thích rõ ràng bằng tiếng Việt vào `ios/Runner/Info.plist`.
  - *Xác minh*: Bản build iOS cấu hình đúng mục đích sử dụng danh bạ.

## 2. Dịch vụ Danh bạ & Quản lý Quyền (Contact Service)
- [ ] **2.1. Cập nhật Localization**: Thêm các chuỗi thông báo liên quan đến quyền danh bạ, lý do giải thích, nút đi tới cài đặt trong `lib/l10n/app_vi.arb`.
  - *Xác minh*: Chạy `flutter gen-l10n` biên dịch thành công.
- [ ] **2.2. Tạo Lớp ContactService**: Tạo file `lib/core/services/contact_service.dart` với các hàm kiểm tra quyền, xin quyền, hiển thị dialog giải thích/rationales, mở cài đặt và truy vấn danh bạ.
  - *Xác minh*: Biên dịch không lỗi cú pháp.

## 3. Tích hợp UI & Autocomplete
- [ ] **3.1. Tích hợp màn hình KhachHangEditScreen**:
  - Thêm nút 📇 bên cạnh ô nhập Tên chủ hộ. Khi bấm sẽ gọi Contact Picker.
  - Áp dụng `Autocomplete` cho hai trường nhập: Họ tên và Số điện thoại.
  - *Xác minh*: Khi gõ tên hoặc SĐT, nếu có quyền, hiển thị dropdown gợi ý danh bạ máy. Khi chọn, tự điền cả hai trường.
- [ ] **3.2. Tích hợp dialog ThanhVienEditDialog**:
  - Thêm nút 📇 bên cạnh ô nhập họ tên thành viên gia đình.
  - Thêm parser thông minh phân tích mối quan hệ tự động dựa trên tên contact (Ví dụ: "Cô Hoa" -> dropdown mối quan hệ tự động chọn "Cô", trạng thái "Còn sống").
  - *Xác minh*: Khi chọn contact "Cụ ông Nguyễn Văn X", mối quan hệ tự chọn là "Cụ ông" hoặc "Cụ", trạng thái chuyển sang "Đã khuất".

## 4. Kiểm thử & Nghiệm thu (Verification)
- [ ] **4.1. Kiểm thử luồng từ chối quyền**: Từ chối quyền danh bạ -> Đảm bảo hiển thị Dialog giải thích và hướng dẫn người dùng đi tới Cài đặt máy để cấp lại.
- [ ] **4.2. Kiểm thử hiệu năng gợi ý**: Thử gõ tìm kiếm gợi ý trên máy ảo/máy thật có số lượng danh bạ lớn (>500 contact) đảm bảo mượt mà không đơ lag UI.
