# Design: Cải thiện màn hình thêm thành viên (Modal Bottom Sheet & Luồng nhập liệu Foolproof)

## Context & Technical Approach

Hộp thoại thêm thành viên (`_ThanhVienDialog`) hiện tại dùng `AlertDialog` nổi bị giới hạn chiều rộng/chiều cao và hay bị bàn phím che khuất. Chúng ta sẽ thay đổi nó thành **Modal Bottom Sheet chiếm ~90% chiều cao màn hình** với Header và Footer cố định (sticky). 

Ngoài ra, cải tiến trải nghiệm nhập liệu (User Experience) nhằm đảm bảo "làm sai khó hơn làm đúng":
1. **Sticky Header/Footer:** Tách biệt thanh tiêu đề trên cùng (tiêu đề + nút đóng) và thanh hành động dưới cùng (Lưu + Hủy) cố định không bị cuộn đi, nút "Lưu" chỉ sáng lên khi điền đủ trường bắt buộc.
2. **Tiết lộ lũy tiến (Progressive Disclosure):** Thu gọn toàn bộ mục "Thông tin tâm linh & Bán khoán" trong một `ExpansionTile`. Mặc định collapse đối với thành viên mới, và tự động expand nếu đang sửa thành viên đã có dữ liệu tâm linh từ trước.
3. **Luồng nhập ngày sinh thông minh (Smart Focus & Validation):**
   - Tự động chuyển tiêu điểm (Focus) từ ô nhập Ngày -> Tháng -> Năm khi người dùng nhập đủ 2 chữ số.
   - Thêm nhãn cảnh báo trực quan khi người dùng nhập ngày > 31 hoặc tháng > 12.

---

## Proposed Changes

### Component: `lib/presentation/screens/khach_hang`

#### [MODIFY] [thanh_vien_edit_dialog.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/screens/khach_hang/thanh_vien_edit_dialog.dart)
- Đổi hàm hiển thị từ `showThanhVienDialog` (gọi `showDialog`) thành `showThanhVienBottomSheet` (gọi `showModalBottomSheet` với `isScrollControlled: true` và chiều cao cố định 90% màn hình).
- Tái cấu trúc layout của `_ThanhVienDialog`:
  - Dùng `Container` có chiều cao `MediaQuery.of(context).size.height * 0.9`.
  - Dùng `Column` chứa:
    - **Header:** `Container` màu đỏ sậm (`AppColors.primaryDark`), bo góc trên, chứa tiêu đề và nút Close (`IconButton(icon: Icon(Icons.close))`).
    - **Body:** `Expanded` chứa `SingleChildScrollView` cuộn toàn bộ nội dung nhập thông tin cơ bản và `ExpansionTile` cho thông tin tâm linh.
    - **Footer:** `Container` chứa hàng nút "Hủy" và "Lưu thành viên" nằm cố định bên dưới, nút "Lưu" lắng nghe sự thay đổi của trường Họ tên để enable/disable thích hợp.
- Lắng nghe sự thay đổi họ tên thông qua `TextEditingController` listener để cập nhật trạng thái nút Lưu.
- Thiết lập trạng thái ban đầu của `ExpansionTile` dựa trên việc `widget.existing` có chứa thông tin tâm linh hay không (`existing.dungTenTamLinh == true` hoặc `existing.isBanKhoan == true`).

### Component: `lib/presentation/widgets`

#### [MODIFY] [birth_date_picker_widget.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/widgets/birth_date_picker_widget.dart)
- Thêm cơ chế chuyển Focus tự động: khi người dùng nhập đủ 2 chữ số ở ô Ngày hoặc Tháng, tự động gọi `FocusScope.of(context).nextFocus()`.
- Thêm cảnh báo màu đỏ/cam nhạt nếu giá trị Ngày nhập > 31 hoặc Tháng nhập > 12.

### Component: Callers in Presentation Layer

#### [MODIFY] [so_create_screen.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/screens/so_create_screen.dart)
- Đổi lệnh gọi `showThanhVienDialog` thành `showThanhVienBottomSheet`.

#### [MODIFY] [khach_hang_detail_screen.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/screens/khach_hang/khach_hang_detail_screen.dart)
- Đổi các lệnh gọi `showThanhVienDialog` thành `showThanhVienBottomSheet`.

---

## Verification

### Automated Verification
- Chạy phân tích tĩnh `dart analyze` để đảm bảo không có lỗi biên dịch hoặc cảnh báo linter.

### Manual Verification
- Mở màn hình Chi tiết khách hàng, nhấn nút thêm thành viên, xác nhận Bottom Sheet hiển thị mượt mà chiếm 90% màn hình.
- Xác nhận Header và Footer đứng im khi cuộn nội dung.
- Xác nhận nút "Lưu thành viên" bị disable khi ô họ tên trống.
- Kiểm tra tính năng tự chuyển Focus khi gõ 2 chữ số Ngày/Tháng sinh.
- Kiểm tra việc thu gọn/mở rộng tự động của vùng "Thông tin tâm linh & Bán khoán".
