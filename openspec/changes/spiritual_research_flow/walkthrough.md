# Walkthrough - Cải Tiến Dữ Liệu Tâm Linh & Trình Bày Sớ Điệp

Dưới đây là tóm tắt các thay đổi đã thực hiện và kết quả xác minh cho việc cải tiến dữ liệu tín chủ, đảo ngược địa chỉ, tính toán Sao-Hạn và bán khoán làm con nuôi các Thánh/Phật.

## Các cải tiến đã thực hiện

### 1. Bộ dịch Hán-Việt tự động (`sino_vietnamese_converter.dart`)
* [NEW] [sino_vietnamese_converter.dart](file:///Volumes/Data/Builder/So_Viet/lib/core/utils/sino_vietnamese_converter.dart):
  * Chứa từ điển tra cứu âm tiết Hán-Việt phồn thể tinh gọn.
  * Hỗ trợ dịch tự động họ tên chủ tế, tên thành viên gia đình và các địa danh hành chính sang chữ Hán phồn thể chuẩn sớ điệp.

### 2. Cấu trúc dữ liệu Tín chủ nâng cấp (SQLite v5 Migration)
* [MODIFY] [khach_hang.dart](file:///Volumes/Data/Builder/So_Viet/lib/data/models/khach_hang.dart):
  * Thêm các trường địa chỉ phân cấp: `quocGia`, `tinhThanh`, `quanHuyen`, `phuongXa`, `thonXom`, `soNha`, `huongGui`, `dungDiaChiCauTruc`.
  * Thêm các trường tâm linh & bán khoán: `hoTenTamLinh`, `dungTenTamLinh`, `isBanKhoan`, `phapDanhBanKhoan`, `quanHeBanKhoan`, `loaiBanKhoan`, `noiBanKhoan`, `ghiChuBanKhoan`.
* [MODIFY] [database_helper.dart](file:///Volumes/Data/Builder/So_Viet/lib/data/local/database_helper.dart):
  * Nâng cấp Database lên Version 5, viết logic di cư dữ liệu (`onUpgrade`) để thêm các cột mới an toàn mà không làm mất dữ liệu tín chủ cũ của thầy cúng.

### 3. Logic Đảo địa chỉ, Tách Âm Dương & Tính Sao-Hạn (`so_template.dart`)
* [MODIFY] [so_template.dart](file:///Volumes/Data/Builder/So_Viet/lib/data/models/so_template.dart):
  * **Địa danh ngược:** Tự động định dạng địa chỉ ngược từ lớn tới nhỏ cho chữ Hán (Quốc -> Tỉnh -> Huyện -> Xã -> Thôn -> Số nhà -> Hướng gửi) và giữ nguyên xuôi cho tiếng Việt thường nhật.
  * **Tính Sao-Hạn:** Tự động tra bảng Cửu Diệu và Bát Hạn dựa trên tuổi âm lịch và giới tính (nam giới bắt đầu La Hầu/Huỳnh Tuyền, nữ giới bắt đầu Kế Đô/Toán Tận) cho sớ dâng sao giải hạn.
  * **Tách Âm Dương:** Sớ cầu an chỉ lấy thành viên còn sống (`conSong == true`) vào bản quyến hiệp đồng, tự động lọc vong linh đã mất cho sớ cầu siêu/giỗ kỵ.
  * **Bán khoán & Đổi họ tên:** Tự động nhận diện danh xưng bán khoán như `Mại tử`, `Mại nam`, `Mại nữ`, `Kí đồng`, `Kí sắc` và sử dụng tên tâm linh khi được kích hoạt.

### 4. Giao diện biên tập tín chủ & thành viên
* [MODIFY] [khach_hang_edit_screen.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/screens/khach_hang/khach_hang_edit_screen.dart):
  * Giao diện nhập liệu địa chỉ phân cấp đẹp mắt, có công tắc bật tắt dùng địa chỉ cấu trúc sớ ngược.
  * Giao diện điền thông tin tâm linh & bán khoán trực quan.
* [MODIFY] [thanh_vien_edit_dialog.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/screens/khach_hang/thanh_vien_edit_dialog.dart):
  * Cho phép chỉnh sửa thông tin tâm linh và bán khoán Đức Ông/Đức Thánh/cửa Phật tương tự tín chủ.

### 5. Giao diện chi tiết gia chủ & Biên tập Hán tự thủ công
* [MODIFY] [khach_hang_detail_screen.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/screens/khach_hang/khach_hang_detail_screen.dart):
  * Hiển thị chi tiết thông tin tâm linh và địa chỉ cấu trúc sớ của tín chủ cùng các thành viên.
* [MODIFY] [so_create_screen.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/screens/so_create_screen.dart):
  * Thêm panel mở rộng cho phép **chỉnh sửa thủ công chữ Hán** của Họ tên, Địa chỉ, và Mục đích cúng trực tiếp trước khi in sớ, giúp các thầy cúng chủ động tinh chỉnh từ ngữ.

---

## Kết quả xác minh

### Kiểm thử tự động (Unit Tests)
Đã cập nhật các kịch bản kiểm thử trong [so_template_test.dart](file:///Volumes/Data/Builder/So_Viet/test/models/so_template_test.dart) để xác minh định dạng Hán-Việt & Hán tự chứa thông tin Sao-Hạn, cách phân tách gia quyến và dịch thuật.

Tất cả 49 test cases đã chạy thành công và xanh 100%:
```bash
flutter test
...
00:05 +49: All tests passed!
```
