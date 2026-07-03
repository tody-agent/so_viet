# Cấu hình và Build Ứng dụng iOS cho iPhone Thật

Tài liệu này hướng dẫn cách cấu hình và build ứng dụng iOS của dự án **Sớ Việt Pro** để cài đặt và chạy thử trên thiết bị iPhone thật thông qua cáp kết nối.

## Đánh giá môi trường hiện tại
- **Flutter**: Phiên bản 3.44.3 (Ổn định).
- **Xcode**: Xcode-beta.app (phiên bản 27.0) nằm tại thư mục `/Applications/Xcode-beta.app`.
- **Thiết bị**: Chưa kết nối iPhone qua cáp.
- **Cấu hình ký mã (Code Signing)**: iOS yêu cầu ứng dụng phải được ký mã (Code Signing) mới có thể chạy trên thiết bị thật. Với tài khoản cá nhân miễn phí, Xcode có thể tự động ký và quản lý chứng chỉ trực tiếp khi cắm thiết bị.

---

## Proposed Changes

Chúng ta sẽ thực hiện kiểm tra và biên dịch thử phiên bản iOS (chưa ký mã) để đảm bảo toàn bộ mã nguồn và thư viện bổ sung (như `flutter_tts`, `printing`) biên dịch thành công mà không gặp lỗi.

### Thao tác biên dịch thử nghiệm (Không mã hóa ký)

#### [MODIFY] Biên dịch thử nghiệm từ terminal:
Ta sẽ sử dụng biến môi trường `DEVELOPER_DIR` để chỉ định Xcode-beta làm công cụ build mặc định cho lệnh Flutter:
```bash
DEVELOPER_DIR=/Applications/Xcode-beta.app/Contents/Developer flutter build ios --no-codesign
```

---

## Hướng dẫn cài đặt lên iPhone qua cáp kết nối (Sau khi build xong)

Để cài đặt ứng dụng lên iPhone thật của bạn, hãy thực hiện theo các bước chi tiết sau:

### Bước 1: Chuẩn bị trên iPhone của bạn
1. **Kết nối iPhone**: Cắm cáp kết nối iPhone với máy Mac của bạn.
2. **Tin cậy máy tính**: Nếu có thông báo hiện lên trên iPhone hỏi *"Tin cậy máy tính này?"*, hãy nhấn chọn **Tin cậy (Trust)** và nhập mật khẩu của iPhone.
3. **Bật Chế độ nhà phát triển (Developer Mode)** (Nếu chưa bật):
   - Vào **Cài đặt (Settings) > Quyền riêng tư & Bảo mật (Privacy & Security)**.
   - Cuộn xuống dưới cùng và tìm mục **Chế độ nhà phát triển (Developer Mode)**.
   - Bật tính năng này lên và khởi động lại iPhone theo yêu cầu.

### Bước 2: Ký mã (Code Signing) bằng Xcode (Yêu cầu bắt buộc đối với iOS)
Do Apple yêu cầu thiết bị thật phải có chứng chỉ ký mã để chạy app, bạn hãy làm theo các bước tự động sau trong Xcode:
1. Mở thư mục iOS của dự án bằng Xcode:
   ```bash
   open ios/Runner.xcworkspace
   ```
2. Trên cột bên trái Xcode, nhấp vào thư mục gốc **Runner**.
3. Chọn thẻ **Signing & Capabilities** ở khung chính giữa.
4. Tích chọn **Automatically manage signing** (Tự động quản lý ký mã).
5. Ở phần **Team**, nhấp chọn tài khoản Apple ID của bạn (nếu chưa có, nhấp *Add an Account...* và đăng nhập Apple ID miễn phí của bạn).
6. Ở thanh trên cùng của Xcode, chọn thiết bị iPhone của bạn làm mục tiêu biên dịch (thay vì các thiết bị Simulator).

### Bước 3: Chạy và cài đặt app lên iPhone
1. Trong Xcode, nhấn vào biểu tượng **nút Play (Run)** ở góc trên bên trái (hoặc nhấn tổ hợp phím `Cmd + R`).
2. Xcode sẽ tự động biên dịch, ký mã bằng tài khoản của bạn, và cài đặt ứng dụng vào điện thoại qua cáp.
3. **Lưu ý trong lần chạy đầu tiên trên iPhone**: Bạn sẽ thấy biểu tượng app xuất hiện nhưng không mở được và báo lỗi "Nhà phát triển không được tin cậy" (Untrusted Developer).
   - Hãy vào **Cài đặt (Settings) > Cài đặt chung (General) > Quản lý VPN & Thiết bị (VPN & Device Management)**.
   - Nhấp vào Apple ID của bạn dưới mục chứng chỉ nhà phát triển và chọn **Tin cậy (Trust)**.
4. Bây giờ bạn có thể rút cáp hoặc giữ cáp để chạy thử nghiệm trực tiếp ứng dụng trên iPhone!

---

## Kế hoạch Xác minh (Verification Plan)

### Kiểm tra tự động
- Chạy lệnh kiểm tra cấu hình biên dịch iOS không ký mã để đảm bảo source code không bị lỗi CocoaPods hay Swift:
  ```bash
  DEVELOPER_DIR=/Applications/Xcode-beta.app/Contents/Developer flutter build ios --no-codesign
  ```
