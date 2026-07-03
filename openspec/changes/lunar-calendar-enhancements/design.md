# Design: Cải tiến Lịch âm Tháng, Tra cứu Ngày/Giờ Tốt & Liên kết Chéo

## 1. Context & Technical Approach

Tab Lịch âm hiện tại chỉ hiển thị một ngày riêng lẻ, chưa đáp ứng được nhu cầu xem tổng quan cả tháng của người dùng, đặc biệt là Thầy cúng (cần lên lịch trước cho các khóa lễ) và người cao tuổi (cần biết các ngày Rằm, Mùng 1 sắp tới). Ngoài ra, các tính năng Lịch, Văn khấn và Sớ chưa liên kết với nhau, làm tăng gánh nặng thao tác thủ công của người dùng.

Giải pháp thiết kế kỹ thuật bao gồm:
1. **Lịch Tháng custom:** Xây dựng Grid View hiển thị các ngày trong tháng dương lịch hiện tại, có chú thích ngày âm lịch, đánh dấu ngày lễ/vía Phật và các ngày tốt cho từng nhu cầu cụ thể.
2. **Thuật toán Trạch Cát (package:lunar):** Dùng dữ liệu từ class `Lunar` để đánh giá cát hung của một ngày đối với các nhu cầu: Động thổ (`dong_tho`), Khai trương (`khai_truong`), Cưới hỏi (`cuoi_hoi`), Tế tự/Cúng bái (`te_tu`), Xuất hành (`xuat_hanh`), Cải táng (`cat_tang`).
3. **Liên kết chéo (Cross-linking Metadata):**
   - Lịch -> Văn khấn/Sớ: Bấm vào một ngày cúng -> Hiển thị các văn khấn/sớ gợi ý cho ngày đó -> Nhấp vào nút "Tạo sớ" sẽ mở màn hình tạo sớ với `ngayLamLe` được chọn trước.
   - Văn khấn -> Sớ/Lịch: Ở chi tiết bài khấn, thêm các nút "Tạo sớ liên quan" và "Chọn ngày tốt cúng lễ".
   - Sớ -> Lịch: Khi chọn ngày làm lễ, hiển thị Lịch Tháng mini để xem ngày hoàng đạo.

---

## 2. Proposed Changes

### A. Core & Utils

#### `lib/core/utils/lunar_calendar.dart`
- Định nghĩa class `NhuCauViec` và danh sách tĩnh `nhuCauViecList`:
  ```dart
  class NhuCauViec {
    final String key;
    final String ten;
    final String icon;
    final List<String> vanKhanIds;
    final List<String> soTemplateIds;
    const NhuCauViec({
      required this.key,
      required this.ten,
      required this.icon,
      required this.vanKhanIds,
      required this.soTemplateIds,
    });
  }
  ```
- Định nghĩa danh mục `nhuCauViecList` bao gồm:
  - `te_tu` (Tế tự, Cúng bái): `vanKhanIds: ['vk_001', 'vk_002', 'vk_009']`, `soTemplateIds: ['so_001', 'so_002', 'so_009']`.
  - `dong_tho` (Động thổ, Sửa nhà): `vanKhanIds: ['vk_015', 'vk_016']`, `soTemplateIds: ['so_006', 'so_021']`.
  - `khai_truong` (Khai trương): `vanKhanIds: ['vk_018']`, `soTemplateIds: ['so_005']`.
  - `cuoi_hoi` (Cưới hỏi): `vanKhanIds: ['vk_020']`, `soTemplateIds: ['so_012']`.
  - `xuat_hanh` (Xuất hành): `vanKhanIds: ['vk_019']`, `soTemplateIds: ['so_001']`.
  - `cat_tang` (Cải táng, Tạ mộ): `vanKhanIds: ['vk_013', 'vk_014']`, `soTemplateIds: ['so_011', 'so_022']`.

- Cài đặt thuật toán `isGoodDayFor(DateTime solarDate, String nhuCauKey)`:
  - Lấy `lunar = Solar.fromYmd(...).getLunar()`.
  - Kiểm tra xem ngày đó có thuộc các ngày kỵ lớn (Nguyệt Kỵ: mùng 5, 14, 23 âm lịch; hoặc Tam Nương: mùng 3, 7, 13, 18, 22, 27 âm lịch) hay không. Nếu có, đa phần các nhu cầu đại sự (động thổ, cưới hỏi, khai trương) sẽ là xấu (Hung).
  - Trực ngày: Trực tốt gồm *Khai, Thành, Mãn, Kiến, Định*.
  - Sao tốt (Thần sát): Dựa trên `lunar.getDayYi()`, nếu danh sách việc nên làm có từ khóa liên quan đến nhu cầu thì đó là ngày tốt (Cát).
  - Trả về: `true` (Cát/Tốt), `false` (Hung/Xấu hoặc Trung bình).
  
- Thêm hàm `getTrachCatReason(DateTime solarDate, String nhuCauKey)`: Trả về chuỗi mô tả ngắn lý do cát hung, ví dụ: "Trực Thành, sao Tư Mệnh Hoàng Đạo, rất tốt cho động thổ. Tránh ngày Nguyệt Kỵ".

---

### B. State Management

#### `lib/presentation/providers/lich_am_provider.dart`
- Thêm biến `String _selectedNhuCau = 'all';`
- Thêm getter/setter cho `selectedNhuCau`.
- Thêm các phương thức thay đổi tháng: `nextMonth()`, `previousMonth()`.
- Thêm getter `List<DateTime> getDaysInMonthView(DateTime month)` để tính toán danh sách ngày cần hiển thị trong Grid (bao gồm các ngày dư ra của tháng trước và tháng sau để làm đầy lưới 6 dòng x 7 cột).

---

### C. UI & Components

#### `lib/presentation/widgets/lunar_month_grid.dart` [NEW]
- Lưới hiển thị các ngày trong tháng được chọn.
- Thích ứng với các UiMode:
  - Ở chế độ Cao tuổi: Kích thước chữ lớn, ô lịch to, tăng độ tương phản.
  - Ở chế độ Thầy cúng: Hiển thị thêm Can Chi ngày ngay trong ô lịch (nếu đủ diện tích) hoặc hiển thị chữ Hán trang trọng.
- Hiển thị biểu tượng 🪷 đỏ hoặc 🪙 vàng tương ứng ở các ngày Mùng 1, Rằm, ngày lễ tiết lớn.
- Đánh dấu màu nền/viền:
  - Ngày tốt cho nhu cầu đang chọn: nền xanh lá nhạt (`Colors.green.shade50`) hoặc viền lục.
  - Ngày xấu cho nhu cầu đang chọn: nền đỏ nhạt (`Colors.red.shade50`) hoặc viền đỏ nhạt.
  - Ngày bình thường: giữ nguyên nền `AppColors.paper`.

#### `lib/presentation/screens/lich_am_screen.dart`
- Tái cấu trúc giao diện để hiển thị:
  - Header điều hướng tháng + năm (dương lịch và âm lịch tương ứng).
  - Thanh trượt ngang lọc Nhu cầu cuộc sống.
  - Lưới tháng `LunarMonthGrid`.
  - Panel chi tiết ngày bên dưới:
    - Hiển thị ngày được chọn, can chi ngày, can chi giờ.
    - Danh sách giờ tốt (Hoàng Đạo) hiển thị bằng các chip màu vàng kim/xanh lá.
    - Đánh giá Cát/Hung cho nhu cầu đang lọc + lý do.
    - **Nút liên kết**: "Đọc Văn Khấn" (mở bài khấn tương ứng), "Tạo Sớ" (chuyển sang màn hình tạo sớ và tự động điền ngày cúng lễ).

#### `lib/presentation/screens/van_khan_detail_screen.dart`
- Ở cuối phần thông tin văn khấn, bổ sung phần "Nghi lễ liên quan":
  - Nếu bài khấn có sớ đi kèm (dựa trên metadata): Hiển thị nút "Tạo sớ liên kết" (dẫn sang màn hình tạo sớ tương ứng).
  - Thêm nút "Chọn ngày tốt cúng lễ" để mở màn hình Lịch âm và tự động chọn nhu cầu cúng bái thích hợp.

#### `lib/presentation/screens/so_create_screen.dart`
- Trong form điền thông tin sớ, nâng cấp trường chọn ngày làm lễ:
  - Thêm nút "Gợi ý ngày tốt". Khi nhấn vào, mở ra hộp thoại lịch mini có đánh dấu ngày Hoàng Đạo của tháng đó để người dùng dễ chọn.

---

## 3. Verification

### Automated Tests
- Chạy `flutter test test/lunar_calendar_test.dart` sau khi bổ sung các case kiểm tra thuật toán trạch cát.
- Viết widget test cho `LunarMonthGrid` để kiểm tra độ hiển thị của lịch lưới ở các chế độ Cao tuổi / Thầy cúng.

### Manual Verification
- Kiểm tra tính tương tác của bộ lọc nhu cầu trên Lịch tháng.
- Xác minh ngày làm lễ được truyền chính xác sang màn hình Tạo sớ từ Lịch âm.
