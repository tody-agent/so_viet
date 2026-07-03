# Design: Tích hợp Chọn & Gợi ý từ Danh bạ Điện thoại (Contacts Integration)

## 1. Mục tiêu và Phạm vi (Context & Technical Approach)
Bổ sung tính năng chọn nhanh tín chủ/thành viên từ danh bạ điện thoại và hiển thị gợi ý (autocomplete) số điện thoại/họ tên khi gõ. Hệ thống cần xử lý chặt chẽ quy trình xin quyền (permission flow) phù hợp với quy định bảo mật của iOS (App Store) và Android (Google Play), bao gồm việc xử lý từ chối quyền, nhắc lại và hướng dẫn truy cập Cài đặt hệ thống.

### 1.1. Thư viện sử dụng
* **`flutter_contacts` (v1.1.9+)**: Dùng để tương tác với API danh bạ native của Android/iOS.
* **`permission_handler` (v11.3.1+)**: Dùng để quản lý vòng đời quyền (status, request, openAppSettings) một cách chuẩn chỉ trên cả 2 nền tảng.

---

## 2. Quy trình xin quyền danh bạ (Permission Flow Spec)

```mermaid
flowchart TD
    A[Bấm nút Danh bạ hoặc kích hoạt Ô gợi ý] --> B{Kiểm tra Quyền}
    B -- Granted (Đã cấp) --> C[Tải danh bạ / Mở picker danh bạ]
    B -- Denied (Bị từ chối) --> D{shouldShowRequestPermissionRationale?}
    D -- True (Android: Từ chối lần đầu) --> E[Hiển thị Dialog giải thích & Xin cấp lại]
    D -- False (iOS hoặc Android Permanently Denied) --> F[Hiển thị Dialog hướng dẫn đi tới Cài đặt]
    E --> G{Yêu cầu quyền lần 2}
    G -- Granted --> C
    G -- Denied / Denied Forever --> F
    F --> H[Nút 'Đi tới Cài đặt'] --> I[Mở Cài đặt hệ thống]
```

### Chi tiết hành vi theo Nền tảng (Platform Specifics)
* **iOS**: Chỉ được gọi prompt xin quyền hệ thống duy nhất 1 lần. Nếu người dùng chọn "Từ chối" (Don't Allow), các lần gọi sau sẽ trả về `denied` lập tức mà không hiện popup của hệ thống. Ta bắt buộc phải hướng dẫn người dùng mở **Settings -> So Viet -> Contacts**.
* **Android**: Có cơ chế Rationale.
  - Lần đầu xin quyền -> Hiện prompt hệ thống.
  - Nếu từ chối lần 1 -> Gọi lại sẽ hiển thị rationale (nếu lập trình viên kích hoạt) -> Cho phép giải thích và xin quyền lại.
  - Nếu từ chối kèm tích "Không hỏi lại nữa" (Permanently denied) -> Trả về `permanentlyDenied` -> Phải điều hướng sang ứng dụng Cài đặt (App Settings).

---

## 3. Tính năng gợi ý từ danh bạ (Autocomplete Suggestions)

### Giao diện và Luồng hoạt động:
* Thay thế `TextField` thông thường của **Tên chủ hộ** và **Số điện thoại** bằng `Autocomplete<Contact>` hoặc hiển thị gợi ý thông minh thông qua một Overlay.
* Khi người dùng bắt đầu gõ vào trường "Số điện thoại" hoặc "Họ tên":
  1. Kiểm tra nếu quyền danh bạ đã được cấp -> Tải nhanh danh bạ đã cache hoặc truy vấn danh bạ máy.
  2. Lọc các contact có tên hoặc số điện thoại trùng khớp với ký tự đang gõ.
  3. Hiển thị danh sách gợi ý dạng Dropdown/Popup ngay dưới TextField (Ví dụ: `Nguyễn Văn A - 0987xxxxxx`).
  4. Khi người dùng chọn gợi ý: Tự động điền Họ tên vào trường **Tên chủ hộ** và Số điện thoại tương ứng vào trường **Số điện thoại**.

---

## 4. Các file thay đổi đề xuất (Proposed Changes)

### 4.1. Cấu hình quyền hệ thống
* **[pubspec.yaml](file:///Volumes/Data/Builder/So_Viet/pubspec.yaml)**: Thêm `flutter_contacts` và `permission_handler`.
* **[AndroidManifest.xml](file:///Volumes/Data/Builder/So_Viet/android/app/src/main/AndroidManifest.xml)**: Khai báo `<uses-permission android:name="android.permission.READ_CONTACTS" />`.
* **[Info.plist](file:///Volumes/Data/Builder/So_Viet/ios/Runner/Info.plist)**: Khai báo `NSContactsUsageDescription` bằng cả tiếng Việt và tiếng Anh (nếu có i18n).

### 4.2. Service quản lý danh bạ
* **[NEW] [contact_service.dart](file:///Volumes/Data/Builder/So_Viet/lib/core/services/contact_service.dart)**:
  - Hàm `checkAndRequestPermission()` xử lý xin quyền và hiển thị Dialog Rationale/Settings.
  - Hàm `getSuggestions(String query)` trả về danh sách contact lọc theo query để làm autocomplete.
  - Hàm `pickContact()` mở giao diện chọn contact mặc định của OS.

### 4.3. UI / Màn hình nhập liệu
* **[MODIFY] [khach_hang_edit_screen.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/screens/khach_hang/khach_hang_edit_screen.dart)**:
  - Tích hợp `contact_service.dart`.
  - Thay thế TextField bằng `Autocomplete` cho ô Họ tên và Số điện thoại.
  - Thêm nút 📇 bên phải ô nhập để chọn trực tiếp từ danh bạ máy.
* **[MODIFY] [thanh_vien_edit_dialog.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/screens/khach_hang/thanh_vien_edit_dialog.dart)**:
  - Tích hợp tương tự cho form nhập thông tin thành viên gia đình.

---

## 5. Kế hoạch xác minh (Verification Plan)
* Kiểm tra việc từ chối quyền trên cả thiết bị Android và iOS ảo/thật.
* Kiểm tra việc mở ứng dụng cài đặt thành công sau khi từ chối quyền vĩnh viễn.
* Kiểm tra tính năng gõ gợi ý số điện thoại/họ tên phản hồi mượt mà, không bị lag UI khi danh bạ lớn.
