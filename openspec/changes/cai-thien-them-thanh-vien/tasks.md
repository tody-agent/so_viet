# Implementation Checklist — Cải thiện màn hình thêm thành viên

## 1. Cải tiến BirthDatePickerWidget
- [ ] 1.1 Thêm logic tự động chuyển Focus (`FocusScope.of(context).nextFocus()`) khi nhập đủ 2 ký tự ở ô Ngày và ô Tháng.
- [ ] 1.2 Thêm hiển thị cảnh báo đỏ trực quan dưới trường nhập nếu Ngày > 31 hoặc Tháng > 12.

## 2. Refactor màn hình thêm/sửa thành viên (thanh_vien_edit_dialog.dart)
- [ ] 2.1 Đổi tên hàm hiển thị từ `showThanhVienDialog` sang `showThanhVienBottomSheet` và cấu trúc lại bằng `showModalBottomSheet`.
- [ ] 2.2 Thiết kế khung Bottom Sheet cao 90% màn hình, bo góc tròn phía trên, chứa Header cố định (Tiêu đề + nút Đóng) và Footer cố định (Hủy + Lưu).
- [ ] 2.3 Lắng nghe sự thay đổi của `_hoTenCtrl` để tự động bật/tắt (enable/disable) nút "Lưu thành viên" ở Footer dựa trên tính hợp lệ của dữ liệu.
- [ ] 2.4 Đưa nhóm "Thông tin tâm linh & Bán khoán" vào `ExpansionTile` để thu gọn mặc định. Kiểm tra trạng thái `widget.existing` để tự động mở ra nếu đã có sẵn dữ liệu tâm linh.

## 3. Cập nhật các nơi gọi màn hình thêm thành viên
- [ ] 3.1 Cập nhật các điểm gọi ở file `khach_hang_detail_screen.dart` sang hàm mới `showThanhVienBottomSheet`.
- [ ] 3.2 Cập nhật điểm gọi ở file `so_create_screen.dart` sang hàm mới `showThanhVienBottomSheet`.

## 4. Xác nhận chất lượng (Verification)
- [ ] 4.1 Chạy lệnh `dart analyze` để đảm bảo code sạch, không có lỗi cú pháp hoặc cảnh báo linter nào.
