# Kế hoạch Thiết lập Môi trường Android và Đóng gói APK

Tài liệu này mô tả các bước tự động cài đặt các công cụ cần thiết (JDK, Android SDK Command-line Tools) qua Homebrew, cấu hình môi trường Flutter và tiến hành đóng gói file APK của ứng dụng **Sớ Việt**.

## Các bước thực hiện đề xuất

1. **Cài đặt Java Runtime (JDK)**:
   - Sử dụng Homebrew Cask để cài đặt `temurin` (JDK được khuyên dùng cho lập trình Android/Flutter).
   - Lệnh: `brew install --cask temurin`

2. **Cài đặt Android Command-line Tools**:
   - Cài đặt bộ công cụ dòng lệnh của Android SDK.
   - Lệnh: `brew install --cask android-commandlinetools`

3. **Cấu hình môi trường cho Flutter**:
   - Cấu hình Flutter trỏ đến Android SDK được cài đặt bởi Homebrew tại đường dẫn `/Users/hailm/homebrew/share/android-commandlinetools`.
   - Lệnh: `flutter config --android-sdk /Users/hailm/homebrew/share/android-commandlinetools`

4. **Chấp nhận giấy phép Android (Android Licenses)**:
   - Chấp nhận toàn bộ giấy phép điều khoản của Android SDK tự động bằng cách gửi phản hồi đồng ý (`yes`) cho tất cả các câu hỏi.
   - Lệnh: `yes | flutter doctor --android-licenses`

5. **Đóng gói APK (Build APK)**:
   - Chạy tập lệnh build có sẵn của dự án để xuất ra file APK.
   - Lệnh: `./scripts/build.sh apk`

## Kế hoạch Xác minh

Sau khi hoàn tất quá trình đóng gói, tôi sẽ xác minh:
- File APK được tạo thành công tại thư mục `build/app/outputs/flutter-apk/app-release.apk`.
- Đường dẫn tải về hoặc cài đặt để bạn có thể sao chép vào điện thoại Android.
