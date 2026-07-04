# Design: Đánh Dấu Lễ & Hiển Thị Lịch Lễ Sắp Tới Tránh Trùng Lịch

## Context & Technical Approach
Người dùng cần dễ dàng nhận biết ngày lễ hội truyền thống/ngày vía trên Lịch lưới tháng (LichAmScreen) qua màu sắc và biểu tượng nổi bật, đồng thời có thể theo dõi danh sách lễ sắp tới và nhận cảnh báo nếu trùng với các Đàn Lễ (Lịch Cúng) cá nhân đã tạo trong hệ thống.

Chúng ta sẽ giải quyết yêu cầu này thông qua các bước kỹ thuật sau:
1. **Dữ liệu**:
   - Thêm định nghĩa cấu trúc `HolidayInfo` chứa thông tin ngày Dương, ngày Âm, danh sách tên lễ và thuộc tính kiểm tra xem có phải lễ lớn (`isMajorFestival`).
   - Viết các phương thức tiện ích trong `LunarCalendarUtil` để lấy thông tin ngày lễ của một ngày dương lịch và danh sách các ngày lễ sắp tới trong vòng 60 ngày tiếp theo.
2. **Quản lý trạng thái (State Management)**:
   - Thêm phương thức `loadAllSchedules()` và danh sách `allSchedules` trong `LichCungProvider` để nạp lịch cúng trong vòng 60 ngày tiếp theo, phục vụ cho việc kiểm tra trùng lịch hiệu quả mà không làm ảnh hưởng đến danh sách 7 ngày cận kề hiển thị trên trang chủ.
3. **Giao diện**:
   - Cập nhật `LunarMonthGrid` để tô màu nền đặc trưng và vẽ icon lễ hội tương ứng (`🏮`, `🪷`, `👑`). Thêm một chỉ báo chấm đỏ dưới chân ô lưới nếu ngày đó trùng lịch cúng đã đăng ký.
   - Nâng cấp `LichAmScreen`:
     - Khi bấm vào ngày, hiển thị danh sách lễ hội của ngày đó ngay dưới panel thông tin ngày.
     - Thay thế danh sách ngày Vía mặc định ở dưới cùng bằng widget **"Lịch Lễ Sắp Tới"** mới. Hiển thị 7 ngày lễ tiếp theo kèm theo cảnh báo trùng lịch cúng (nếu có). Cho phép bấm vào để nhảy nhanh tới ngày đó trên lịch.

---

## Proposed Changes

### 1. [MODIFY] [lunar_calendar.dart](file:///Volumes/Data/Builder/So_Viet/lib/core/utils/lunar_calendar.dart)
- Thêm lớp `HolidayInfo` để đóng gói thông tin ngày lễ:
  ```dart
  class HolidayInfo {
    final DateTime solarDate;
    final int lunarDay;
    final int lunarMonth;
    final List<String> holidayNames;
    final bool isMajorFestival;
    
    HolidayInfo({
      required this.solarDate,
      required this.lunarDay,
      required this.lunarMonth,
      required this.holidayNames,
      required this.isMajorFestival,
    });
  }
  ```
- Thêm phương thức `static List<String> getHolidaysForDate(DateTime solarDate)`:
  - Lấy ngày lễ lớn bằng `getLeTietName`.
  - Lấy ngày vía trong tháng bằng `getNgayViaInMonth`, lọc theo ngày âm lịch trùng khớp.
  - Hợp nhất và trả về danh sách tên ngày lễ.
- Thêm phương thức `static List<HolidayInfo> getUpcomingHolidays(DateTime startDate, {int count = 10})`:
  - Lặp qua từng ngày từ `startDate` (tối đa 60 ngày).
  - Quét xem ngày đó có lễ cúng/ngày lễ hội nào không bằng `getHolidaysForDate`.
  - Thu thập đầy đủ thông tin lễ hội và giới hạn trả về `count` bản ghi.

### 2. [MODIFY] [lich_cung_provider.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/providers/lich_cung_provider.dart)
- Thêm danh sách `List<LichCung> _allSchedules = []` và getter tương ứng.
- Thêm phương thức `Future<void> loadAllSchedules()` để nạp lịch cúng từ ngày hôm nay đến 60 ngày tiếp theo.
- Gọi cập nhật `loadAllSchedules()` trong các phương thức `add`, `update`, `delete`.

### 3. [MODIFY] [lunar_month_grid.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/widgets/lunar_month_grid.dart)
- Lấy thông tin lễ hội cho ngày đang render bằng `LunarCalendarUtil.getHolidaysForDate(date)`.
- Xác định xem ngày đó có phải ngày lễ (`hasHolidays = holidays.isNotEmpty`) hay không.
- Nếu ngày có lễ:
  - Đổi màu nền cell sang tông màu vàng cam nhạt (`Colors.amber.withOpacity(0.08)` hoặc `Colors.orange.withOpacity(0.04)`) để gây sự chú ý thị giác.
  - Chọn icon phù hợp nhất:
    - Nếu có lễ tiết lớn: dùng `🏮`.
    - Nếu có ngày Vía Phật (chứa từ "Phật", "Bồ Tát", "Di Lặc", "Dược Sư", "A Di Đà"): dùng `🪷`.
    - Nếu có ngày Vía Thánh/Thổ thần/Hội đền: dùng `👑`.
- Đọc danh sách lịch cúng từ `LichCungProvider`. Nếu ngày đang vẽ trùng khớp với ngày cúng nào trong danh sách `allSchedules`, vẽ một chấm tròn đỏ nhỏ `Container(width: 5, height: 5, decoration: BoxDecoration(color: Colors.red, shape: BoxShape.circle))` ở chân cell lịch lưới để báo hiệu đã có đàn lễ đăng ký.

### 4. [MODIFY] [lich_am_screen.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/screens/lich_am_screen.dart)
- Khi khởi động màn hình (`initState`), thực hiện gọi nạp lịch cúng mở rộng:
  ```dart
  WidgetsBinding.instance.addPostFrameCallback((_) {
    context.read<LichCungProvider>().loadAllSchedules();
  });
  ```
- Thêm mục hiển thị **Danh sách lễ trong ngày** khi người dùng bấm chọn một ngày có lễ. Đặt mục này ngay bên dưới phần Lễ tiết của Panel chi tiết ngày.
- Thiết kế widget **"Lịch Lễ Sắp Tới & Tránh Trùng Lịch"** thay thế cho danh sách Vía tĩnh cũ:
  - Lấy 7 ngày lễ tiếp theo từ hôm nay bằng `LunarCalendarUtil.getUpcomingHolidays(DateTime.now(), count: 7)`.
  - Hiển thị dưới dạng các thẻ đẹp mắt (Cards) sử dụng tông màu hoàng gia (amber/red).
  - Đối chiếu ngày lễ của mỗi thẻ với `allSchedules` từ `LichCungProvider`.
  - Nếu trùng với một đàn lễ đã lên lịch, hiển thị nhãn cảnh báo nổi bật: `⚠️ Trùng: Lễ cúng cho [Tên gia chủ] ([Tên bài khấn/sớ])` màu đỏ.
  - Bổ sung nút bấm hành động "Xem ngày" (khi click sẽ đổi ngày đang chọn của `LichAmProvider` sang ngày lễ đó để hiển thị trên lưới tháng) và nút "Tạo sớ dâng lễ" (đối với các ngày lễ chưa có đàn cúng, giúp tránh trùng lịch nhanh chóng).

---

## Verification
- Khởi chạy ứng dụng và kiểm tra lưới lịch tháng.
- Xác nhận các ngày lễ có màu nền vàng cam nhạt cùng các icon đặc thù như `🏮`, `🪷`, `👑`.
- Tạo một lịch cúng vào một ngày lễ sắp tới và xác thực nhãn báo trùng xuất hiện trong danh sách Lễ sắp tới.
