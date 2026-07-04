# Implementation Checklist - Đánh Dấu Lễ & Hiển Thị Lịch Lễ Sắp Tới Tránh Trùng Lịch

## Step 1: Mở rộng LunarCalendarUtil và Thêm Unit Tests
- [ ] 1.1 Khai báo lớp `HolidayInfo` và viết hàm `getHolidaysForDate(DateTime solarDate)` trong [lunar_calendar.dart](file:///Volumes/Data/Builder/So_Viet/lib/core/utils/lunar_calendar.dart).
- [ ] 1.2 Viết hàm `getUpcomingHolidays(DateTime startDate, {int count = 10})` trong [lunar_calendar.dart](file:///Volumes/Data/Builder/So_Viet/lib/core/utils/lunar_calendar.dart).
- [ ] 1.3 Thêm các trường hợp kiểm thử cho hai hàm này trong [lunar_calendar_test.dart](file:///Volumes/Data/Builder/So_Viet/test/lunar_calendar_test.dart). Chạy `flutter test test/lunar_calendar_test.dart` để xác minh.

## Step 2: Cập nhật LichCungProvider
- [ ] 2.1 Bổ sung biến `_allSchedules` và hàm `loadAllSchedules()` trong [lich_cung_provider.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/providers/lich_cung_provider.dart).
- [ ] 2.2 Gọi cập nhật `loadAllSchedules()` trong các hàm thay đổi dữ liệu (`add`, `update`, `delete`) của provider.

## Step 3: Nâng cấp Lưới Lịch Tháng (LunarMonthGrid)
- [ ] 3.1 Cập nhật [lunar_month_grid.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/widgets/lunar_month_grid.dart) để lấy danh sách ngày lễ và cập nhật màu nền của cell lịch.
- [ ] 3.2 Tích hợp hiển thị icon lễ hội tương ứng (`🏮`, `🪷`, `👑`) thay thế cho icon mặc định khi ngày có lễ.
- [ ] 3.3 Đọc danh sách `allSchedules` và vẽ chấm đỏ báo hiệu trùng lịch cúng ở chân ô lịch lưới.

## Step 4: Cập nhật màn hình Lịch âm (LichAmScreen)
- [ ] 4.1 Khởi tạo lệnh `loadAllSchedules()` trên màn hình [lich_am_screen.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/screens/lich_am_screen.dart).
- [ ] 4.2 Thêm danh mục hiển thị chi tiết các ngày lễ hội của ngày được chọn ngay dưới panel thông tin ngày khi có lễ.
- [ ] 4.3 Xây dựng widget **"Lịch Lễ Sắp Tới & Tránh Trùng Lịch"** hiển thị danh sách 7 ngày lễ tiếp theo kèm countdown, đối chiếu trùng lịch với các Đàn Lễ cúng và cung cấp các nút thao tác nhanh (Xem ngày, Tạo sớ).

## Step 5: Xác minh và Hoàn thiện
- [ ] 5.1 Chạy toàn bộ các test của hệ thống bằng lệnh `flutter test`.
- [ ] 5.2 Kiểm tra hoạt động thực tế trên Simulator, tạo thử các lịch cúng trùng với ngày lễ lớn để xem cảnh báo.
