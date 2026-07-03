# Kế hoạch triển khai: Cải tiến màn hình Văn khấn & Tích hợp Tín chủ động

Tài liệu này trình bày phương án thiết kế và thay đổi kỹ thuật để tinh giản giao diện bài văn khấn, đồng thời bổ sung tính năng chọn Tín chủ/Gia chủ để tự động điền thông tin và danh sách thành viên vào bài khấn.

## Phân tích vấn đề & Định hướng (Brainstorming)

### 1. Tinh giản nút bấm trên AppBar
- **Hiện trạng:** AppBar của màn hình chi tiết văn khấn đang chứa 4 nút: *Đọc khấn & Nhắc chữ*, *Cỡ chữ*, *Chia sẻ*, và *Sao chép*. Giao diện bị rối và không tập trung vào việc đọc khấn.
- **Giải pháp:** Giữ lại nút quan trọng nhất là **Đọc khấn & Nhắc chữ** (Teleprompter) ở dạng icon chính. Gom các tính năng bổ trợ (*Cỡ chữ*, *Chia sẻ*, *Sao chép*) vào nút menu thả xuống `...` (PopupMenuButton).

### 2. Chọn Tín chủ & Điền bài khấn tự động
- **Hiện trạng:** Bài văn khấn hiện tại chứa các khoảng trống tĩnh bằng dấu chấm (ví dụ: `Tín chủ con là:....................`, `Ngụ tại:....................`, `Hôm nay ngày... tháng... năm...`). Người dùng phải tự nhẩm hoặc điền khi khấn, chưa tận dụng được danh bạ Tín chủ và gia đình sẵn có trong cơ sở dữ liệu.
- **Giải pháp:**
  - Thêm một khu vực chọn Tín chủ/Gia đình trực tiếp trên màn hình chi tiết văn khấn.
  - Nếu đã chọn Tín chủ, tự động truy vấn danh sách thành viên gia đình và hiển thị dưới dạng các thẻ (Chips) có checkbox để chọn người tham gia.
  - Tự động thay thế các placeholder trong văn bản khấn bằng thông tin thực tế theo thời gian thực (real-time).

---

## Các phương án đề xuất

### 🌟 Phương án A: Hộp chọn Tín chủ tích hợp đầu bài khấn (Khuyến nghị)
- **Thiết kế giao diện:**
  - Ngay dưới tên bài văn khấn, thêm một khung bo góc nổi bật dạng card: **"✍️ Điền thông tin tín chủ"**.
  - Người dùng bấm vào để mở rộng, chọn Tín chủ từ danh sách lưu sẵn (kết nối trực tiếp với `KhachHangProvider`).
  - Nếu Tín chủ được chọn có thành viên gia đình, hiển thị danh sách dạng thẻ nhỏ (FilterChip) có tích để bật/tắt người tham gia khấn.
  - Có tùy chọn quay lại **"Khấn mẫu (văn bản gốc)"** nhanh chóng.
  - Bố cục AppBar:
    - Nút 1: `Icons.chrome_reader_mode_rounded` (Đọc khấn)
    - Nút 2: `PopupMenuButton` chứa: *Sao chép*, *Chia sẻ*, *Thay đổi cỡ chữ*.
- **Ưu điểm:**
  - Rất trực quan, thừa hưởng mô hình tương tác chọn tín chủ giống như ở màn hình **Tạo sớ**.
  - Tiết kiệm diện tích nhờ thiết kế thu gọn (collapsible).
- **Nhược điểm:** Chiếm một phần không gian nhỏ phía trên nội dung văn khấn khi mở ra.

### Phương án B: Panel cấu hình dạng Bottom Sheet hoặc Floating Action Button
- **Thiết kế giao diện:**
  - AppBar rút gọn hoàn toàn. Chỉ để nút Đọc khấn và nút `...`.
  - Phía dưới góc màn hình có nút tròn nổi (FAB) hoặc một thanh trượt từ dưới lên (Bottom Sheet) để người dùng chọn Tín chủ và các thành viên.
- **Ưu điểm:**
  - Màn hình chính cực kỳ sạch sẽ, chỉ có nội dung văn khấn.
- **Nhược điểm:**
  - Khó thao tác hơn vì các tùy chọn bị ẩn sâu trong Bottom Sheet. Người dùng không thấy được trạng thái hiện tại đang khấn cho ai nếu không mở sheet lên.

> [!TIP]
> **Khuyến nghị chọn Phương án A** vì nó mang lại trải nghiệm nhất quán với phần Tạo sớ và giúp người dùng dễ dàng theo dõi xem bài khấn đang được điền thông tin của những ai.

---

## Chi tiết Thay đổi Kỹ thuật (Theo Phương án A)

### 1. Xây dựng Bộ phân tích & Thay thế Văn khấn (`VanKhanParser`)
Tạo file tiện ích mới [van_khan_parser.dart](file:///Volumes/Data/Builder/So_Viet/lib/core/utils/van_khan_parser.dart) chứa logic xử lý chuỗi:
- Thay thế placeholder Tín chủ:
  - Nếu chọn Tín chủ: `Nguyễn Văn A` (sinh năm 1980) và các thành viên: `Trần Thị B` (Vợ, sinh năm 1982), `Nguyễn Văn C` (Con trai, sinh năm 2010).
  - Chuỗi thay thế sẽ là: `Tín chủ con là Nguyễn Văn A tuổi 47 (sinh năm 1980), cùng thê Trần Thị B (sinh năm 1982), nam tử Nguyễn Văn C (sinh năm 2010) và các thành viên trong gia đình`.
- Thay thế địa chỉ: `Ngụ tại: [địa chỉ của tín chủ]`.
- Thay thế ngày âm lịch: `Hôm nay là ngày... tháng... năm...` thành ngày âm lịch thực tế được đồng bộ từ ngày đang chọn trên ứng dụng (lấy từ `LichAmProvider`).

### 2. Cập nhật giao diện `VanKhanDetailScreen`
- Sửa đổi AppBar để gom các nút phụ vào `PopupMenuButton`.
- Tích hợp `KhachHangProvider` để lấy danh sách tín chủ.
- Thêm Widget `_buildTinchuSelectorCard()` ở đầu trang:
  - Dropdown chọn Tín chủ.
  - Hàng thẻ FilterChip chọn thành viên gia đình.
- Cập nhật Widget hiển thị văn bản sử dụng nội dung đã qua bộ dịch `VanKhanParser`.
- Cập nhật dữ liệu truyền vào TeleprompterScreen để đảm bảo khi đọc chữ cuộn cũng dùng nội dung đã điền thông tin cá nhân.

---

## Kế hoạch Xác minh & Kiểm thử (Verification Plan)

### Kiểm thử Thủ công (Manual Verification)
1. **Kiểm tra tinh giản AppBar:**
   - Mở màn hình chi tiết bài văn khấn bất kỳ.
   - Xác nhận AppBar chỉ còn nút Đọc khấn và nút `...`.
   - Bấm vào nút `...` và thử nghiệm các chức năng: Cỡ chữ, Chia sẻ, Sao chép.
2. **Kiểm tra chọn Tín chủ:**
   - Tạo mới 1 Tín chủ có 2 thành viên gia đình (ví dụ: Chồng, Vợ).
   - Vào lại màn hình chi tiết văn khấn, chọn Tín chủ vừa tạo.
   - Xác nhận bài khấn hiển thị đầy đủ: tên Tín chủ, tuổi, địa chỉ và ngày âm lịch hôm nay.
   - Thử bật/tắt thành viên gia đình và kiểm tra bài khấn cập nhật tương ứng theo thời gian thực.
   - Chạy tính năng "Đọc khấn & Nhắc chữ" (Teleprompter) để kiểm tra xem nội dung chạy chữ có khớp với thông tin đã điền không.
