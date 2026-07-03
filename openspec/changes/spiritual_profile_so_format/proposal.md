# Brainstorming Proposal: Cải Tiến Dữ Liệu Tâm Linh & Trình Bày Sớ Điệp

Dự án: **Sớ Việt (So_Viet)**  
Tác giả: **Antigravity (AI Coding Assistant)**  
Ngày đề xuất: **04/07/2026**

---

## 1. Hiện trạng & Vấn đề tồn tại (DISCOVER & DEFINE)

Qua quét cấu trúc mã nguồn và cơ sở dữ liệu hiện tại, hệ thống quản lý gia chủ (`KhachHang`) và thành viên gia đình (`ThanhVienGiaDinh`) đang gặp một số hạn chế lớn về mặt nghiệp vụ tâm linh truyền thống:

### Vấn đề 1: Trộn lẫn người sống và người đã khuất trong Sớ cầu bình an
*   **Hiện trạng:** Khi tạo sớ, người dùng chọn các thành viên gia đình từ danh sách. Hàm `ThongTinGiaChu.toMap()` sẽ gộp toàn bộ thành viên được chọn vào danh sách `{nam_sinh}` đại diện cho `"hiệp đồng bản gia quyến"`.
*   **Hậu quả:** Kẻ sống và người chết bị trộn lẫn trong cùng danh sách "gia quyến". Điều này vi phạm nghiêm trọng cấm kỵ tâm linh (người đã mất không thể nằm trong danh sách cầu an cùng người sống, họ thuộc phần âm và chỉ được cầu siêu/cúng giỗ).

### Vấn đề 2: Địa chỉ ghi sớ chưa đúng cấu trúc ngược truyền thống
*   **Hiện trạng:** Trường địa chỉ `diaChi` trong `KhachHang` là một chuỗi văn bản tự do (flat string). Khi đưa vào sớ, nó được điền nguyên văn `{dia_chi}` (thường theo chuẩn hiện đại: *Số nhà -> Ngõ -> Phường -> Quận -> Tỉnh*).
*   **Hậu quả:** Trong sớ truyền thống (chữ Hán/Hán Việt), địa chỉ bắt buộc phải viết ngược lại từ lớn đến nhỏ: *Quốc gia (Việt Nam quốc) -> Tỉnh/Thành phố -> Huyện/Quận -> Xã/Phường -> Thôn/Xóm/Số nhà -> Kết tự (Đầu vu / Nghệ vu / Y vu)*. Hiện tại gia chủ phải tự gõ thủ công định dạng này khi nhập địa chỉ, gây bất tiện lớn.

### Vấn đề 3: Thiếu thông tin đổi họ tên tránh vận hạn & bán khoán (con nuôi cửa Thánh/Phật)
*   **Hiện trạng:** Nhiều trường hợp gia chủ hoặc con cái phải đổi họ tên tâm linh để tránh sao hạn xấu (Kế Đô, La Hầu, Thái Bạch), hoặc làm lễ bán khoán gửi vào chùa/đền làm con nuôi Đức Ông/Đức Thánh.
*   **Hậu quả:** Hệ thống chưa hỗ trợ lưu trữ "Tên tâm linh/Tên trong sớ" và "Thông tin bán khoán", dẫn đến sớ in ra vẫn dùng tên khai sinh, không đúng với nghi lễ thực tế.

---

## 2. Phân tích 9 Khung cửa sổ (9 Windows TRIZ)

Để hiểu rõ hơn sự phát triển của hệ thống trong mối quan hệ với thế giới xung quanh, chúng ta lập bảng phân tích 9 ô cửa sổ:

| Cấp độ | Quá khứ (Past) | Hiện tại (Present) | Tương lai (Future) |
| :--- | :--- | :--- | :--- |
| **Hệ thống lớn (Super-System)** | Người dân viết sớ giấy thủ công bằng Hán Nôm; việc dịch địa chỉ/danh xưng phụ thuộc hoàn toàn vào các cụ đồ nho. | Ứng dụng di động giúp tạo sớ nhanh bằng cách điền mẫu chữ Quốc ngữ/Hán tự tự động. | Phần mềm thông minh tối ưu hóa toàn bộ quy trình tâm linh, tự động chuyển đổi ngôn ngữ, kiểm soát cấm kỵ tâm linh và đồng bộ gia phả âm dương. |
| **Hệ thống chính (System)** | Trình soạn thảo văn bản thô hoặc ứng dụng Flutter v1 chỉ hỗ trợ thay thế chuỗi đơn giản cho các placeholder sớ. | Ứng dụng hỗ trợ quản lý tín chủ cơ bản, in sớ PDF phỏng theo giấy vàng truyền thống, hỗ trợ Hán tự song song phiên âm. | Hệ thống quản lý hồ sơ gia đạo thông minh phân tách rõ ràng người sống/đã mất, tự động đảo địa chỉ cổ, dịch nghĩa Hán tự tự động và cho phép tùy biến tên tâm linh linh hoạt. |
| **Hệ thống con (Sub-system)** | Cơ sở dữ liệu SQLite phẳng, trường địa chỉ tự do, không phân loại sống/chết chặt chẽ. | SQLite v4 hỗ trợ thêm ngày sinh dương/âm và giờ sinh âm. Các bảng `khach_hang` và `thanh_vien` độc lập. | SQLite v5 hỗ trợ cấu trúc địa chỉ phân cấp, trường thông tin cải danh, bán khoán, trạng thái âm dương phân định rõ trong engine sinh sớ. |

---

## 3. Các phương án giải quyết (DEVELOP)

Chúng ta có 3 phương án để thực hiện cải tiến này:

### Phương án A: Mở rộng trường dữ liệu tối giản (Simple Data Extension)
*   **Cách tiếp cận:** Thêm các trường text tự do vào database (`tên tâm linh`, `địa chỉ cổ`) và hiển thị lên form để người dùng tự nhập tay hoàn toàn.
*   **Nỗ lực:** Nhỏ (S) - khoảng 1 ngày làm việc.
*   **Ưu điểm:** Rất dễ code, rủi ro lỗi thấp.
*   **Nhược điểm:** Người dùng vẫn phải tự dịch địa chỉ ngược, tự dịch họ tên sang Hán tự. Tiện ích ứng dụng thấp.

### Phương án B: Hồ sơ tâm linh thông minh & Engine dịch Hán-Việt tự động (Recommended)
*   **Cách tiếp cận:**
    1.  **Cấu trúc lại cơ sở dữ liệu:** Nâng cấp SQLite lên Phiên bản 5. Bổ sung trường địa chỉ cấu trúc (`tinhThanh`, `quanHuyen`, `phuongXa`, `thonXom`, `soNha`, `huongGui`, `dungDiaChiCauTruc`) và trường tâm linh (`hoTenTamLinh`, `dungTenTamLinh`, `isBanKhoan`, `noiBanKhoan`, `phapDanhBanKhoan`).
    2.  **Bộ biên dịch Hán-Việt tự động (`SinoVietnameseConverter`):** Viết thư viện phân tích âm tiết Hán-Việt để tự động chuyển họ tên và địa chỉ sang Hán tự Phồn thể (ví dụ: *Nguyễn Văn A* -> *阮文A*, *Hà Nội* -> *河內*). Người dùng có thể chỉnh sửa lại bản dịch Hán tự này nếu muốn.
    3.  **Bộ đảo địa chỉ (Address Reverser):** Tự động biên dịch từ địa chỉ cấu trúc thành dạng sớ ngược cho cả Hán Việt và Hán tự.
    4.  **Tách lọc Âm Dương khi tạo sớ:** Engine render sớ tự động lọc `conSong == true` đưa vào `"hiệp đồng bản gia quyến"`, loại bỏ người đã khuất khỏi sớ Cầu An, tự động đưa người đã khuất vào mục hương linh của sớ Cầu Siêu.
*   **Nỗ lực:** Trung bình (M) - khoảng 2-3 ngày làm việc.
*   **Ưu điểm:** Mang lại trải nghiệm tuyệt vời cho Thầy cúng (WOW factor), giải quyết triệt để lỗi cấm kỵ tâm linh, nâng tầm chuyên nghiệp của ứng dụng.
*   **Nhược điểm:** Code logic dịch thuật và giao diện chỉnh sửa Hán tự phức tạp hơn.

---

## 4. Đánh giá và So sánh (EVALUATE)

| Tiêu chí | Trọng số | Phương án A | Phương án B |
| :--- | :--- | :---: | :---: |
| **Kỹ thuật** (Feasibility, Maintainability) | 25% | **9/10** | **8/10** |
| **Sản phẩm** (User Value, Feature completeness) | 30% | **5/10** | **9.5/10** |
| **Thiết kế & Trải nghiệm** (UX, Wow Factor) | 20% | **4/10** | **9/10** |
| **Kinh doanh/Tâm linh** (Nghiệp vụ chính xác) | 25% | **6/10** | **10/10** |
| **Tổng điểm trọng số** | **100%** | **6.05/10** | **9.15/10** |

### 🎯 Khuyến nghị: Chọn Phương án B.
Phương án B tuy đòi hỏi công sức phát triển nhiều hơn nhưng giải quyết được đúng gốc rễ yêu cầu của người dùng về sự chính xác trong tâm linh (phân định âm dương), tối ưu hóa trải nghiệm điền sớ (đảo địa chỉ ngược) và tạo ra tính năng dịch Hán tự đột phá.

---

## 5. Kế hoạch triển khai chi tiết

### Giai đoạn 1: Cấu trúc dữ liệu & Di cư SQLite
*   Cập nhật class `KhachHang` và `ThanhVienGiaDinh` trong `khach_hang.dart`.
*   Tăng phiên bản DB lên `5` trong `database_helper.dart`. Viết mã di cư (`_onUpgrade`) để thêm các cột mới mà không mất dữ liệu cũ của khách hàng.

### Giai đoạn 2: Phát triển Engine Biên dịch & Định dạng Sớ
*   Viết file tiện ích `sino_vietnamese_converter.dart` hỗ trợ dịch âm tiết Hán-Việt sang Hán tự phồn thể.
*   Cập nhật `ThongTinGiaChu` trong `so_template.dart` để:
    *   Tự động đảo địa chỉ dựa trên các trường cấu trúc.
    *   Phân lọc chỉ lấy thành viên còn sống cho phần "hiệp đồng bản gia quyến".
    *   Tự động giải quyết họ tên/địa chỉ Hán tự tương ứng khi render PDF.

### Giai đoạn 3: Cập nhật giao diện UI/UX
*   **KhachHangEditScreen & ThanhVienEditDialog:**
    *   Thêm tab hoặc section "Địa chỉ cấu trúc (dành cho Sớ)" hỗ trợ nhập Tỉnh -> Huyện -> Xã -> Thôn -> Số nhà.
    *   Thêm section "Thông tin Tâm linh & Bán khoán" để bật/tắt tên tâm linh, điền nơi bán khoán, pháp danh.
    *   Thêm trường xem thử và sửa đổi trực tiếp Hán tự của tên/địa chỉ.
*   **KhachHangDetailScreen:**
    *   Hiển thị thông tin tâm linh, bán khoán và địa chỉ dạng sớ ngược bên cạnh địa chỉ thường trú.

---

## 6. Câu hỏi làm rõ dành cho Người dùng

> [!IMPORTANT]
> 1. **Cách dịch địa danh chữ Nôm đặc thù:** Với các địa danh thuần Việt (ví dụ: làng Chớp, xóm Sếu), hệ thống sẽ giữ nguyên chữ Latin nếu không tìm thấy trong từ điển Hán-Việt. Anh thấy phương án này ổn không, hay có cần cơ chế gõ tay chữ Nôm riêng biệt?
> 2. **Danh xưng cụ thể của con nuôi Đức Ông:** Trong sớ bán khoán Đức Ông, danh xưng của bé trai thường được ghi là `Mại tử (Mại nam)` hoặc `Mại nữ` đối với bé gái. Có cần tự động áp dụng danh xưng này vào mẫu sớ bán khoán riêng biệt không?
