# Proposal: Tích hợp chọn Tín chủ / Thành viên từ Danh bạ Điện thoại

**Trạng thái:** Chờ duyệt (Brainstorming Phase)  
**Tác giả:** Antigravity (CodyMaster AI)  
**Ngày lập:** 2026-07-04  

---

## 1. Tại sao chúng ta cần làm điều này? (Why we're doing this)

### 1.1. Qualified Problem (Vấn đề đã được xác minh)
* **Đối tượng:** Thầy cúng (thầy pháp) và gia chủ có danh sách đệ tử, người thân đông đảo.
* **Nỗi đau hiện tại:** Việc nhập thủ công họ tên, số điện thoại, ngày sinh và địa chỉ của từng tín chủ (hoặc các thành viên trong gia đình họ) tốn rất nhiều thời gian và dễ xảy ra sai sót chính tả khi gõ phím trên màn hình điện thoại (đặc biệt đối với người dùng cao tuổi).
* **Mục tiêu:** Cho phép người dùng truy cập danh bạ điện thoại trực tiếp để kéo nhanh tên, số điện thoại và tự động nhận diện mối quan hệ/ngày sinh nếu có để điền vào sớ khấn hoặc lưu nhanh làm tín chủ mới.
* **Khác biệt:** Thay vì bắt người dùng gõ từng chữ, hệ thống tự động ánh xạ thông tin danh bạ thành cấu trúc dữ liệu tâm linh (`KhachHang`, `ThanhVienGiaDinh`) chỉ với 1-2 lần chạm.

### 1.2. Phân tích 9 ô (9 Windows Analysis - TRIZ)

| Cấp độ hệ thống | QUÁ KHỨ (Past) | HIỆN TẠI (Present) | TƯƠNG LAI (Future) |
|---|---|---|---|
| **SIÊU HỆ THỐNG** *(Môi trường/Ecosystem)* | Thầy cúng quản lý danh sách đệ tử bằng sổ tay giấy hoặc danh bạ điện thoại thông thường không phân loại. | Ứng dụng Sớ Việt giúp số hóa cơ sở dữ liệu tín chủ nhưng vẫn phải nhập thủ công. | Danh bạ điện thoại đồng bộ liền mạch với hồ sơ tâm linh, tự động nhắc nhở ngày giỗ từ danh bạ. |
| **HỆ THỐNG** *(Ứng dụng Sớ Việt)* | Chưa có tính năng liên kết danh bạ. Nhập liệu sớ thủ công hoàn toàn từ bàn phím. | Quản lý tín chủ theo hộ gia đình tốt, tạo sớ nhanh nhưng thao tác nhập ban đầu vẫn cồng kềnh. | Cho phép "1-Click" tạo Tín chủ/Thành viên từ danh bạ điện thoại, tự động chuyển đổi chữ Hán Nôm tương ứng. |
| **PHÂN HỆ THỐNG** *(Thành phần code)* | Chỉ có các Form nhập liệu thông thường (`TextField`). | Mẫu nhập sớ (`so_create_screen.dart`), Sửa khách hàng (`khach_hang_edit_screen.dart`). | Thêm Service kết nối danh bạ (`flutter_contacts`), parser thông tin thông minh từ chuỗi tên danh bạ. |

---

## 2. Các phương án giải quyết đề xuất (Proposed Options)

Chúng tôi đề xuất 3 phương án thiết kế kỹ thuật khác nhau về mặt trải nghiệm và khối lượng triển khai:

### Phương án A: Nhập nhanh từ danh bạ vào Form (Quick Prefill)
* **Cách tiếp cận:** Thêm nút biểu tượng danh bạ (📇) ngay cạnh ô nhập "Họ tên" trong màn hình Tạo Tín Chủ (`KhachHangEditScreen`) và Thêm Thành Viên (`ThanhVienEditDialog`).
* **Luồng chạy:** Bấm nút -> Mở picker danh bạ hệ điều hành -> Người dùng chọn 1 contact -> Trả về Tên & Số điện thoại -> Điền thẳng vào Form.
* **Chi phí triển khai:** **S (Nhẹ)** (~1 ngày)
* **Rủi ro:** Thấp. Chỉ yêu cầu quyền đọc danh bạ tối thiểu tại thời điểm bấm nút.
* **Ưu điểm:**
  - Code rất gọn, ít ảnh hưởng tới kiến trúc hiện tại.
  - Tránh sai sót chính tả khi nhập tên.
* **Nhược điểm:** Chỉ lấy được Họ tên và Số điện thoại, các thông tin chi tiết như Địa chỉ, Ngày sinh vẫn phải điền thủ công.

### Phương án B: Trình nhập danh bạ thông minh (Smart Contact Dashboard & Sync)
* **Cách tiếp cận:** Xây dựng một màn hình/Bottom Sheet chuyên biệt cho phép duyệt, tìm kiếm danh bạ và lọc thông minh.
* **Luồng chạy:** 
  1. Người dùng vào danh sách tín chủ, chọn "Nhập từ danh bạ".
  2. Hiển thị danh bạ điện thoại kèm thanh tìm kiếm.
  3. Cho phép chọn nhiều người cùng lúc (Bulk Import).
  4. Hệ thống chạy thuật toán phân tích chuỗi tên (Ví dụ: "Bà nội Nguyễn Thị A" -> Tự động gợi ý mối quan hệ là "Bà nội", giới tính Nữ, trạng thái "Đã khuất" vì có chữ "Bà nội").
* **Chi phí triển khai:** **M-L (Trung bình - Khá)** (~2.5 ngày)
* **Rủi ro:** Trung bình (cần tối ưu hóa hiệu năng khi danh bạ >1000 contacts).
* **Ưu điểm:**
  - Cực kỳ hữu dụng cho Thầy cúng khi muốn di chuyển danh sách khách hàng cũ từ điện thoại vào ứng dụng Sớ Việt.
  - Phân tích tên thông minh giảm thiểu tối đa thao tác chọn Dropdown mối quan hệ.
* **Nhược điểm:** Cần xây dựng thêm UI/UX quản lý danh bạ.

### Phương án C: Chọn nhanh danh bạ trực tiếp tại Flow lập sớ (Context-First Quick Selector)
* **Cách tiếp cận:** Ngay tại màn hình Lập sớ (`SoCreateScreen`), ở khu vực chọn Tín chủ, thêm một Tab/Lựa chọn "Chọn nhanh từ danh bạ máy".
* **Luồng chạy:** Người dùng chọn contact -> Tạo nhanh một tín chủ tạm thời (không lưu vào DB vĩnh viễn hoặc cho phép lưu sau khi in) để in sớ lập tức.
* **Chi phí triển khai:** **M (Trung bình)** (~2 ngày)
* **Rủi ro:** Trung bình. 
* **Ưu điểm:** Phục vụ trực tiếp nhu cầu "in nhanh" khi có khách vãng lai đến lễ mà thầy không muốn lưu họ vào cơ sở dữ liệu làm rác app.
* **Nhược điểm:** Vì contact điện thoại không có sẵn địa chỉ chi tiết theo chuẩn sớ (Thôn/Xã/Huyện/Tỉnh) và Năm sinh âm lịch nên việc tạo sớ lập tức sẽ bị thiếu thông tin trầm trọng, vẫn phải bắt buộc hiện popup bổ sung thông tin.

---

## 3. Đánh giá và Đề xuất lựa chọn (Evaluation & Recommendation)

### 3.1. Ma trận chấm điểm (Scoring Matrix)

| Tiêu chí đánh giá | Trọng số | Phương án A | Phương án B | Phương án C |
|---|---|---|---|---|
| **Tech** (Độ khả thi, bảo trì, ổn định) | 25% | **9/10** | **7/10** | **7/10** |
| **Product** (Trải nghiệm, giá trị mang lại) | 30% | **7/10** | **9/10** | **8/10** |
| **Design** (Thẩm mỹ, tính dễ sử dụng) | 20% | **8/10** | **9/10** | **7/10** |
| **Business/Time** (Thời gian hoàn thành, ROI) | 25% | **9/10** | **7/10** | **8/10** |
| **Tổng điểm trọng số (Weighted Score)** | **100%** | **8.20** | **7.95** | **7.55** |

### 3.2. Đề xuất lựa chọn (Recommendation)

> [!TIP]
> **Đề xuất: Chọn kết hợp Phương án A và một phần Phương án B (A + B Hybrid)**
> 
> Chúng ta sẽ triển khai theo lộ trình cuốn chiếu:
> 1. **Giai đoạn 1 (Lõi):** Triển khai **Phương án A** (Nút 📇 nhập nhanh từ danh bạ tại Form thêm Tín chủ và Form thêm Thành viên gia đình). Đây là giải pháp nhanh nhất giúp giải quyết 80% nỗi đau của người dùng với chi phí kỹ thuật thấp nhất.
> 2. **Giai đoạn 2 (Trải nghiệm nâng cao):** Thêm tính năng **Phân tích tên thông minh** khi lấy contact từ danh bạ (ví dụ nếu tên danh bạ chứa cụm từ như "Bác", "Chú", "Cô", "Dì", "Ông", "Bà", "Bố", "Mẹ" -> Tự điền trường `quanHe` (Mối quan hệ) tương ứng và đặt trạng thái phù hợp).

---

## 4. Kế hoạch triển khai kỹ thuật (Technical Spec)

### 4.1. Thư viện tích hợp
Sử dụng thư viện phổ biến và ổn định nhất của Flutter cho danh bạ:
* **`flutter_contacts`**: Hỗ trợ đầy đủ việc xin quyền (permission), mở giao diện chọn contact mặc định của máy (Contact Picker) hoặc lấy danh sách thô để tự làm UI. Chúng ta sẽ dùng tính năng **Contact Picker** mặc định để tận dụng bảo mật và trải nghiệm quen thuộc của iOS/Android mà không cần xin quyền đọc toàn bộ danh bạ (tránh bị Google Play/App Store từ chối duyệt app vì lý do bảo mật quyền riêng tư).

Cập nhật `pubspec.yaml`:
```yaml
dependencies:
  flutter_contacts: ^1.1.9
```

### 4.2. Các file sẽ thay đổi (Proposed Changes)

#### [MODIFY] [pubspec.yaml](file:///Volumes/Data/Builder/So_Viet/pubspec.yaml)
* Thêm dependency `flutter_contacts`.

#### [MODIFY] [ios/Runner/Info.plist](file:///Volumes/Data/Builder/So_Viet/ios/Runner/Info.plist)
* Bổ sung key cấu hình quyền truy cập danh bạ:
  ```xml
  <key>NSContactsUsageDescription</key>
  <string>Ứng dụng cần truy cập danh bạ để giúp bách gia chọn nhanh họ tên tín chủ hoặc người thân khi lập sớ.</string>
  ```

#### [MODIFY] [android/app/src/main/AndroidManifest.xml](file:///Volumes/Data/Builder/So_Viet/android/app/src/main/AndroidManifest.xml)
* Bổ sung quyền:
  ```xml
  <uses-permission android:name="android.permission.READ_CONTACTS" />
  ```

#### [MODIFY] [lib/presentation/screens/khach_hang/khach_hang_edit_screen.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/screens/khach_hang/khach_hang_edit_screen.dart)
* Thêm nút chọn danh bạ bên cạnh ô nhập họ tên Tín chủ (Gia chủ).
* Sau khi chọn, tự động tách/chuẩn hóa tên và điền vào form.

#### [MODIFY] [lib/presentation/screens/khach_hang/thanh_vien_edit_dialog.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/screens/khach_hang/thanh_vien_edit_dialog.dart)
* Thêm nút chọn danh bạ cạnh ô nhập họ tên Thành viên.
* Bổ sung logic Parser thông minh:
  - Nếu tên chứa "Ông", "Bà", "Cụ", "Bố", "Mẹ", "Anh", "Chị", "Em", "Bác", "Chú", "Cô" -> Tự động chọn dropdown Quan hệ tương ứng.

---

## 5. Kế hoạch xác minh (Verification Plan)

### Kiểm thử thủ công
1. **Kiểm tra quyền:** Từ chối quyền truy cập danh bạ lần đầu -> Hệ thống hiển thị thông báo yêu cầu cấp quyền hợp lý.
2. **Nhập Tín chủ:** Vào thêm Tín chủ mới -> Bấm nút Danh bạ -> Chọn một người -> Xác nhận Họ tên và Số điện thoại được điền đúng.
3. **Nhập Thành viên:** Vào sửa gia đình của Tín chủ -> Thêm thành viên -> Chọn contact tên "Bác Hùng" -> Kiểm tra xem Quan hệ có tự động nhảy sang "Bác" hay không.
4. **Tạo sớ:** Lập sớ khấn bằng Tín chủ vừa nhập từ danh bạ -> Đảm bảo sớ hiển thị đúng chữ quốc ngữ và chữ Hán Nôm dịch tự động.
