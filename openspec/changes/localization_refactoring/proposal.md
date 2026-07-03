# Implementation Plan - Gắn và Hoàn thiện Đa ngôn ngữ (Localization) Triệt để

## Goal Description
Hiện tại, ứng dụng "Sớ Việt Pro" bị tình trạng giao diện hiển thị lẫn lộn tiếng Anh và tiếng Việt (chữ loạn lên) do:
1. Thiếu cấu hình chọn ngôn ngữ chủ động (`locale` trong `MaterialApp.router` không được gắn với `SettingsProvider`), dẫn đến việc ứng dụng tự động hiển thị theo ngôn ngữ của máy và không thể thay đổi thủ công.
2. Nhiều màn hình chính như màn hình quản lý Tín chủ, Gia quyến/Gia tiên, Lịch cúng, Lịch âm, Văn khấn chi tiết... còn hardcode ngôn ngữ tiếng Việt trong code Flutter, không qua class `AppLocalizations`.

Kế hoạch này sẽ giải quyết triệt để vấn đề trên bằng cách:
1. Bổ sung trường cấu hình ngôn ngữ (`localeCode` lưu qua `SharedPreferences`) vào `SettingsProvider`.
2. Truyền `locale` từ `SettingsProvider` vào `MaterialApp.router` để đảm bảo chuyển đổi động mượt mà.
3. Thêm một mục (Tile) chọn Ngôn ngữ (Tiếng Việt / English) trong màn hình Thiết lập (`SettingsScreen`).
4. Khảo sát và bóc tách các chuỗi chữ hiển thị dạng hardcode tiếng Việt trong các màn hình UI sang `AppLocalizations` và đồng bộ đầy đủ các key giữa 2 file `app_vi.arb` và `app_en.arb`.

---

## User Review Required

> [!IMPORTANT]
> **Quyết định cấu trúc key ARB:**
> Để bảo toàn cấu trúc dữ liệu, các chuỗi liên quan đến sớ và văn bản cúng tâm linh (tên bài cúng, nội dung cúng, địa chỉ sớ theo cấu trúc chữ Hán) sẽ được giữ nguyên ở dạng tiếng Việt / Hán Việt vì các nội dung cúng bái truyền thống này không thể dịch nghĩa thô sơ sang tiếng Anh. Chỉ các chuỗi giao diện người dùng (UI Labels, Buttons, Hints, Tooltips) mới được quốc tế hóa hoàn chỉnh.

---

## Proposed Changes

### 1. Settings & Core App Config

#### [MODIFY] [settings_provider.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/providers/settings_provider.dart)
- Thêm trường `_localeCode` (mặc định là `'vi'`).
- Thêm getter `Locale get locale => Locale(_localeCode);`.
- Thêm phương thức `Future<void> setLocale(String code)`.
- Đọc/ghi `locale_code` thông qua `SharedPreferences` trong hàm `load()`.

#### [MODIFY] [app.dart](file:///Volumes/Data/Builder/So_Viet/lib/app.dart)
- Truyền tham số `locale: settings.locale` vào widget `MaterialApp.router`.

#### [MODIFY] [settings_screen.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/screens/settings_screen.dart)
- Bổ sung một `Card` / `ListTile` chọn ngôn ngữ trong mục **PHƯƠNG THỨC TÁC PHÁP & ĐÀN TIỀN** (hoặc ngay dưới chế độ hiển thị).
- Khi chạm vào sẽ mở Dialog chọn giữa `Tiếng Việt` và `English`.

---

### 2. Localization Dictionary Data (.arb)

#### [MODIFY] [app_vi.arb](file:///Volumes/Data/Builder/So_Viet/lib/l10n/app_vi.arb)
- Thêm các key cấu hình ngôn ngữ:
  - `labelLanguage`: "Ngôn ngữ hệ thống"
  - `labelLanguageVi`: "Tiếng Việt"
  - `labelLanguageEn`: "English"
- Thêm các key cần thiết cho giao diện Gia đình, Tín chủ, Lịch lễ sắp tới và các màn hình khác (sẽ liệt kê và bổ sung đồng đều).

#### [MODIFY] [app_en.arb](file:///Volumes/Data/Builder/So_Viet/lib/l10n/app_en.arb)
- Thêm các key tương ứng bản tiếng Anh của các trường trên.
- Đồng bộ tất cả các key với `app_vi.arb`.

---

### 3. UI Localization (Bóc tách hardcode sang AppLocalizations)

#### [MODIFY] [gia_dinh_screen.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/screens/gia_dinh_screen.dart)
- Thay thế tiêu đề, nhãn nhập liệu (Họ tên, tên húy, ngày/tháng giỗ âm), nút bấm (Hủy, Lưu, Xóa), tin nhắn trống và hội thoại xác nhận bằng `AppLocalizations`.

#### [MODIFY] [khach_hang_list_screen.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/screens/khach_hang/khach_hang_list_screen.dart)
- Bản địa hóa tiêu đề động ("Tín chủ" / "Devotees"), nhãn số lượng ("Tổng: {count} tín chủ"), nhãn trống và nút bấm thêm mới.

#### [MODIFY] [khach_hang_detail_screen.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/screens/khach_hang/khach_hang_detail_screen.dart)
- Bản địa hóa nút tạo sớ, tiêu đề danh sách thành viên, các nút hành động (Chọn tất cả, Bỏ chọn, Thêm thành viên), nhãn tuổi, bán khoán, địa chỉ, số điện thoại, ghi chú và danh sách lịch cúng đi kèm.

#### [MODIFY] [khach_hang_edit_screen.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/screens/khach_hang/khach_hang_edit_screen.dart)
- Bản địa hóa toàn bộ các nhãn form: thông tin tín chủ, họ tên chủ, năm sinh, địa chỉ, điện thoại, bán khoán, địa chỉ chi tiết theo cấp hành chính (Quốc gia, tỉnh thành, quận huyện...), nút Lưu/Hủy.

#### [MODIFY] [thanh_vien_edit_dialog.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/screens/khach_hang/thanh_vien_edit_dialog.dart)
- Bản địa hóa form nhập thành viên gia đình (Họ tên, quan hệ, tuổi/năm sinh, giới tính).

#### [MODIFY] [home_screen.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/screens/home_screen.dart)
- Bản địa hóa Lịch lễ sắp tới cận kề 7 ngày (nhãn "Lịch lễ sắp tới", nút "In sớ", "Đọc khấn", v.v.).

#### [MODIFY] [van_khan_detail_screen.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/screens/van_khan_detail_screen.dart)
- Bản địa hóa các đề mục thông tin bài cúng (Lễ vật, bài văn khấn, hướng dẫn đọc, kiêng kỵ), thông báo chưa điền thông tin tín chủ, chọn thành viên đi kèm.

#### [MODIFY] [birth_date_picker_widget.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/widgets/birth_date_picker_widget.dart)
- Bản địa hóa nhãn Dương lịch, Âm lịch, Ngày, Tháng, Năm, Tháng nhuận, Giờ sinh.

#### [MODIFY] [lunar_month_grid.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/widgets/lunar_month_grid.dart)
- Bản địa hóa nhãn đánh giá ngày "Cát" (Good) / "Kỵ" (Bad).

---

## Verification Plan

### Automated Tests
Chạy bộ test widget và unit test hiện có để đảm bảo không làm gãy các tính năng cũ:
```bash
flutter test
```
Đồng thời chạy phân tích mã nguồn để kiểm tra cú pháp:
```bash
flutter analyze
```

### Manual Verification
1. Mở ứng dụng, vào mục Thiết lập Đàn Tràng -> chọn thay đổi Ngôn ngữ sang **English**.
2. Kiểm tra xem toàn bộ giao diện từ màn hình chính, thiết lập, tín chủ, gia quyến, lịch âm, văn khấn... đã được chuyển đổi đồng bộ sang tiếng Anh.
3. Chọn lại **Tiếng Việt** và kiểm tra độ nhạy và tính nhất quán.
4. Tắt app hoàn toàn, bật lại để đảm bảo trạng thái ngôn ngữ được lưu giữ và khởi tạo chính xác từ lần chạy trước.
