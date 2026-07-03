# Kết quả Đóng gói APK Ứng dụng Sớ Việt

Quá trình cài đặt môi trường Android SDK và đóng gói ứng dụng thành file APK đã hoàn tất thành công.

## Các công việc đã thực hiện

1. **Cập nhật phiên bản**: Đổi phiên bản ứng dụng thành `1.1.1` (`1.1.1+1`) trong `pubspec.yaml`.
2. **Cài đặt JDK**: Cài đặt OpenJDK 17 (`openjdk@17`) via Homebrew để tương thích với phiên bản Gradle của dự án.
3. **Cài đặt Android SDK**: Cài đặt `android-commandlinetools` và tải các thành phần cần thiết (`platform-tools`, `platforms;android-36`, `build-tools;36.0.0`, `build-tools;28.0.3`).
4. **Cấu hình**: Cập nhật `scripts/env.sh` và thiết lập cấu hình Flutter SDK trỏ đến Android SDK và JDK 17 mới.
5. **Sửa lỗi Compile**: Sửa file [build.gradle.kts](file:///Volumes/Data/Builder/So_Viet/android/build.gradle.kts) để ghi đè `compileSdkVersion(36)` cho tất cả subprojects (để hỗ trợ lớp `BAKLAVA` và các phương thức Java mới trong `sqflite_android`).
6. **Build**: Biên dịch thành công ứng dụng ở chế độ Release.

## Kết quả đầu ra

File APK đã được tạo thành công tại:
- **Đường dẫn trên máy**: [app-release.apk](file:///Volumes/Data/Builder/So_Viet/build/app/outputs/flutter-apk/app-release.apk)
- **Kích thước**: ~96.0 MB
- **Phiên bản**: 1.1.1+1

## Hướng dẫn cài đặt thử nghiệm trên điện thoại Android

1. **Sao chép file APK sang điện thoại**:
   - Gửi qua Zalo/Telegram (chọn gửi file đính kèm để tránh bị thay đổi định dạng).
   - Hoặc cắm cáp kết nối máy Mac với điện thoại rồi chép trực tiếp vào bộ nhớ máy.
   - Hoặc tải lên Google Drive rồi tải về trên điện thoại.
2. **Cài đặt**:
   - Mở file APK vừa chép trên điện thoại.
   - Điện thoại có thể cảnh báo "Cài đặt ứng dụng từ nguồn không xác định" (do app chưa đưa lên Google Play Store). Bạn chọn **Cài đặt** (Install) hoặc **Cho phép cài đặt từ nguồn này** để tiếp tục.
