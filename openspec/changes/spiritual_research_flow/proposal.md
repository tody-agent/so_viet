# Kế Hoạch Triển Khai: Cải Tiến Dữ Liệu Tâm Linh & Trình Bày Sớ Điệp

Tài liệu này chi tiết hóa cách thức kỹ thuật để thực hiện các yêu cầu cải tiến hồ sơ tín chủ, phân loại âm dương gia quyến, đảo địa chỉ sớ tự động và biên dịch Hán tự cho tên/địa danh.

---

## 1. Mục Tiêu Thực Hiện

1.  **Cấu trúc lại địa chỉ:** Tách địa chỉ thường trú thành các cấu phần phân cấp (`Tỉnh/Thành phố`, `Quận/Huyện`, `Phường/Xã`, `Thôn/Xóm/Đường`, `Số nhà`).
2.  **Đảo ngược địa chỉ truyền thống:** Tự động biên dịch địa chỉ cấu trúc thành dạng sớ ngược (lớn -> nhỏ) cho cả Hán Việt và Hán tự (kết thúc bằng `đầu vu / nghệ vu / y vu`).
3.  **Hồ sơ tâm linh & Bán khoán:**
    *   Hỗ trợ lưu trữ Tên tâm linh, Họ tên trong sớ và cho phép tùy chọn sử dụng.
    *   Hỗ trợ thiết lập thông tin bán khoán (gửi con vào chùa/đền làm con nuôi Đức Ông, Đức Thánh, cửa Phật), tự động điền danh xưng sớ tương ứng (`Mại tử`, `Mại nam`, `Mại nữ`, `Kí đồng`).
4.  **Phân tách Âm Dương gia quyến:**
    *   Khi tạo sớ, tự động tách thành viên còn sống đưa vào mục `"Hiệp đồng bản gia quyến"` của sớ Cầu An.
    *   Tự động tách thành viên đã khuất đưa vào mục hương linh của sớ Cầu Siêu / Cúng Giỗ.
5.  **Biên dịch chữ Hán tự động (`SinoVietnameseConverter`):** Tự động chuyển đổi tên người và địa danh sang chữ Hán phồn thể bằng từ điển âm tiết Hán-Việt. Cho phép người dùng xem và chỉnh sửa tay bản dịch Hán tự này trên UI trước khi xuất PDF.
6.  **Tính Sao - Hạn tự động:** Tự động tính toán sao chiếu mệnh (Cửu Diệu) và hạn tuổi (Bát Hạn) cho từng thành viên dựa trên giới tính và tuổi âm lịch khi làm sớ Giải Hạn.

---

## 2. Thiết Kế Cơ Sở Dữ Liệu & Model (SQLite Version 5)

### 2.1 Cập nhật Model `KhachHang` và `ThanhVienGiaDinh`
Thêm các cột mới vào SQLite và thuộc tính tương ứng vào Dart class:

#### [KhachHang] (Chủ hộ / Tín chủ)
*   `quocGia` TEXT (mặc định: `'Việt Nam quốc'`)
*   `tinhThanh` TEXT (e.g. `'Hà Nội'`)
*   `quanHuyen` TEXT (e.g. `'Hoàng Mai'`)
*   `phuongXa` TEXT (e.g. `'Định Công'`)
*   `thonXom` TEXT (e.g. `'Đường Giải Phóng'`)
*   `soNha` TEXT (e.g. `'Số 12'`)
*   `huongGui` TEXT (mặc định: `'đầu vu'`)
*   `dungDiaChiCauTruc` INTEGER (0 hoặc 1)
*   `hoTenTamLinh` TEXT (Tên cúng cơm / Tên đổi tránh hạn)
*   `dungTenTamLinh` INTEGER (0 hoặc 1)
*   `isBanKhoan` INTEGER (0 hoặc 1)
*   `noiBanKhoan` TEXT
*   `phapDanhBanKhoan` TEXT
*   `loaiBanKhoan` TEXT (e.g. `'Đức Ông'`, `'Đức Thánh Trần'`, `'Chùa cửa Phật'`)
*   `quanHeBanKhoan` TEXT (e.g. `'Mại tử'`, `'Mại nam'`, `'Mại nữ'`)

#### [ThanhVienGiaDinh] (Thành viên)
*   `hoTenTamLinh` TEXT
*   `dungTenTamLinh` INTEGER (0 hoặc 1)
*   `isBanKhoan` INTEGER (0 hoặc 1)
*   `noiBanKhoan` TEXT
*   `phapDanhBanKhoan` TEXT
*   `loaiBanKhoan` TEXT
*   `quanHeBanKhoan` TEXT

---

## 3. Kiến Trúc Chi Tiết Các Bộ Phận

### 3.1 Bộ dịch âm tiết Hán-Việt sang Hán tự phồn thể (`SinoVietnameseConverter`)
Tạo một tiện ích dịch thuật dựa trên từ điển âm tiết Hán-Việt phổ biến. Với các từ không có trong từ điển (ví dụ tên riêng không rõ âm Hán Việt hoặc từ đặc thù), hệ thống sẽ giữ nguyên chữ Latin.
*   **Danh bạ họ:** Nguyễn -> 阮, Trần -> 陳, Lê -> 黎, Phạm -> 范, Hoàng/Huỳnh -> 黃, Phan -> 潘, Vũ/Võ -> 武, Đặng -> 鄧, Bùi -> 裴, Đỗ -> 杜, Hồ -> 胡, Ngô -> 吳, Dương -> 楊, Lý -> 李.
*   **Hành chính:** Tỉnh -> 省, Thành phố -> 城庯, Quận -> 郡, Huyện -> 縣, Phường -> 坊, Xã -> 社, Thôn -> 村, Xóm -> 峝, Phố -> 庯, Đường -> 路, Ngõ -> 巷, Ngách -> 𡓏, Số -> 號.

### 3.2 Bộ đảo địa chỉ (Address Reverser)
Khi `dungDiaChiCauTruc` là true:
*   **Hán Việt:** `[Quốc gia], [Tỉnh] tỉnh, [Huyện] huyện, [Xã] xã, [Thôn] thôn, [Số nhà], [Hướng gửi]`.
*   **Hán tự:** `[Quốc gia]國 [Tỉnh]省 [Huyện]縣 [Xã]社 [Thôn]村 [Số nhà] [Hướng gửi Hán tự]`. (ví dụ: `越南國 河內市 黃梅郡 定功坊 十二號 投於`).

### 3.3 Cách xưng hô & Phân lọc gia quyến (Âm Dương phân định)
Trong `ThongTinGiaChu.toMap()`:
1.  **Gia quyến còn sống:** Chỉ lấy các `ThanhVienGiaDinh` có `conSong == true`.
    *   Nếu có `isBanKhoan` và `dungTenTamLinh`: Áp dụng danh xưng bán khoán (ví dụ: `Mại tử Nguyễn Văn A`).
    *   Mối quan hệ được ánh xạ sang từ Hán-Việt cổ tương ứng (`phu`, `thê`, `nam tử`, `nữ tử`, `túc phụ`, `tế tử`, `tôn tử`, `ngoại tôn`).
2.  **Hương linh đã khuất:** Chỉ lấy `ThanhVienGiaDinh` có `conSong == false`.
    *   Ánh xạ quan hệ tế lễ tương ứng (`Hiển khảo`, `Hiển tỷ`, `Hiển tổ khảo`, `Hiển tổ tỷ`...).
    *   Điền vào mục `{ten_nguoi}` hoặc `{vong_linh}` của sớ cầu siêu / cúng giỗ.

---

## 4. Danh Sách Các File Thay Đổi

### [NEW] [sino_vietnamese_converter.dart](file:///Volumes/Data/Builder/So_Viet/lib/core/utils/sino_vietnamese_converter.dart)
*   Thư viện tiện ích chứa ánh xạ hơn 300 âm tiết Hán-Việt phổ thông phục vụ dịch tên riêng và địa danh sang chữ Hán phồn thể.

### [MODIFY] [khach_hang.dart](file:///Volumes/Data/Builder/So_Viet/lib/data/models/khach_hang.dart)
*   Cập nhật các thuộc tính mới cho class `KhachHang` và `ThanhVienGiaDinh`.
*   Thêm phương thức `toDiaChiSo(bool isHanTu)` và `toTitleName(bool isHanTu)`.

### [MODIFY] [database_helper.dart](file:///Volumes/Data/Builder/So_Viet/lib/data/local/database_helper.dart)
*   Nâng cấp version lên `5`.
*   Cập nhật mã lệnh SQL `onCreate` và viết logic `onUpgrade` thêm cột mới để đảm bảo tính an toàn dữ liệu.

### [MODIFY] [so_template.dart](file:///Volumes/Data/Builder/So_Viet/lib/data/models/so_template.dart)
*   Cập nhật `ThongTinGiaChu.toMap()` để phân tách âm dương gia quyến chuẩn xác và xử lý Hán tự tự động từ model mới.

### [MODIFY] [khach_hang_edit_screen.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/screens/khach_hang/khach_hang_edit_screen.dart)
*   Bổ sung giao diện chỉnh sửa địa chỉ dạng cấu trúc và thông tin tâm linh (tên tâm linh, checkbox sử dụng, thông tin bán khoán).

### [MODIFY] [thanh_vien_edit_dialog.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/screens/khach_hang/thanh_vien_edit_dialog.dart)
*   Bổ sung các trường thông tin tâm linh, bán khoán và chỉnh sửa Hán tự cho thành viên gia đình.

### [MODIFY] [so_create_screen.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/screens/so_create_screen.dart)
*   Thêm chức năng phân biệt thành viên khi làm sớ (người nhận cầu an vs hương linh cầu siêu).
*   Thêm phần collapsible chỉnh sửa nhanh Hán tự của địa chỉ/tên trước khi in PDF.

---

## 5. Kế Hoạch Xác Minh (Verification Plan)

### Kiểm thử tự động
Chạy bộ test kiểm tra:
*   Chuyển đổi Hán-Việt sang Hán tự phồn thể chính xác cho các bộ tên mẫu.
*   Đảo ngược địa chỉ đúng trật tự lớn -> nhỏ.
*   Logic phân lọc âm dương không đưa người mất vào quyến cầu an và ngược lại.

### Xác minh thủ công
*   In thử sớ Cầu An và sớ Cầu Siêu để đối chiếu cách hiển thị họ tên gia quyến.
*   Kiểm tra việc in sớ Giải Hạn xem sao hạn của từng người đã xuất hiện chính xác chưa.
*   Kiểm tra tính năng lưu/sửa thông tin bán khoán và đảo ngược địa chỉ trên UI điện thoại và tablet.
