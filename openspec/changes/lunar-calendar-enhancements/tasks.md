# Implementation Checklist - Cải tiến Lịch âm Tháng, Tra cứu Ngày/Giờ Tốt & Liên kết Chéo

- [ ] 1.1 Khai báo cấu trúc `NhuCauViec` và danh sách tĩnh `nhuCauViecList` trong [lunar_calendar.dart](file:///Volumes/Data/Builder/So_Viet/lib/core/utils/lunar_calendar.dart).
- [ ] 1.2 Viết hàm `isGoodDayFor(DateTime solarDate, String nhuCauKey)` và `getTrachCatReason(DateTime solarDate, String nhuCauKey)` trong [lunar_calendar.dart](file:///Volumes/Data/Builder/So_Viet/lib/core/utils/lunar_calendar.dart) sử dụng thư viện `package:lunar`.
- [ ] 1.3 Thêm unit tests cho thuật toán trạch cát mới trong [lunar_calendar_test.dart](file:///Volumes/Data/Builder/So_Viet/test/lunar_calendar_test.dart).
- [ ] 2.1 Cập nhật [lich_am_provider.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/providers/lich_am_provider.dart) để hỗ trợ bộ lọc nhu cầu, điều hướng tháng và lấy danh sách các ngày trong lưới tháng.
- [ ] 3.1 Tạo widget lưới lịch tháng [lunar_month_grid.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/widgets/lunar_month_grid.dart) hỗ trợ các chế độ hiển thị thường, Cao tuổi (chữ lớn) và Thầy cúng (Can Chi ngày).
- [ ] 4.1 Tái cấu trúc [lich_am_screen.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/screens/lich_am_screen.dart) tích hợp lưới lịch tháng mặc định, bộ lọc nhu cầu và bottom drawer chi tiết ngày có kèm các nút liên kết nhanh sang Văn khấn/Tạo sớ.
- [ ] 5.1 Cập nhật màn hình chi tiết văn khấn [van_khan_detail_screen.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/screens/van_khan_detail_screen.dart) để bổ sung nút hành động liên kết "Tạo sớ dâng lễ" và "Chọn ngày tốt cúng lễ".
- [ ] 6.1 Cải tiến trường chọn ngày cúng lễ trong [so_create_screen.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/screens/so_create_screen.dart), tích hợp lịch mini custom hiển thị các ngày Hoàng đạo.
- [ ] 7.1 Chạy toàn bộ các test kiểm thử tự động để xác minh không có lỗi runtime/layout.
