# Proposal: Khắc phục lỗi hiển thị Font chữ và Hán tự trong Sớ

## Why we're doing this

### Qualified Problem
- **For:** Các thầy cúng, gia chủ sử dụng ứng dụng **Sớ Việt Pro** để in sớ cầu an, cầu siêu, giải hạn.
- **Who:** Gặp hiện tượng chữ bị lỗi hiển thị (ô vuông đại diện cho ký tự thiếu - tofu, hoặc lỗi font dấu tiếng Việt) khi thiết bị ngoại tuyến (offline) hoặc khi điền thông tin tiếng Việt (họ tên, địa chỉ bằng chữ Quốc ngữ) vào các phần văn bản Hán tự.
- **The:** Hệ thống in và hiển thị PDF (`PdfGenerator` và `HanTuFontLoader`).
- **That:** Cần hiển thị chính xác cả tiếng Việt Quốc ngữ và chữ Hán tự (chữ Hán Nôm phồn thể) mà không phụ thuộc vào kết nối mạng, đồng thời không làm lỗi font khi trộn lẫn hai loại chữ này trên cùng một dòng.
- **Unlike:** Trạng thái hiện tại ứng dụng tải font từ Google Fonts trực tuyến tại thời điểm tạo PDF (gây lỗi khi offline) và dùng font CJK để vẽ cả dòng chữ có chứa tiếng Việt Quốc ngữ (gây lỗi hiển thị các từ tiếng Việt chứa dấu kép).

---

### 9 Windows Analysis (TRIZ)

| Hệ thống / Thời gian | QUÁ KHỨ | HIỆN TẠI | TƯƠNG LAI |
| :--- | :--- | :--- | :--- |
| **SUPER-SYSTEM** (Hệ sinh thái) | Người dùng soạn sớ thủ công hoặc in từ phần mềm Word trên máy tính (sử dụng font TCVN3/VNI cũ). | Ứng dụng di động bùng nổ; người dùng mong muốn nhập họ tên/địa chỉ tiếng Việt và in sớ ngay trên điện thoại di động qua file PDF/máy in Wifi. | Chia sẻ file sớ định dạng PDF qua Zalo, in trực tiếp chất lượng cao với các font chữ thư pháp cổ phong thẩm mỹ. |
| **SYSTEM** (Ứng dụng) | Chỉ hiển thị phiên âm tiếng Việt đơn giản, không hỗ trợ chế độ hiển thị song ngữ Hán tự + Phiên âm hoặc bị lỗi hiển thị chữ Hán. | Hỗ trợ in sớ PDF đa chế độ, dùng Google Fonts online. Tuy nhiên, khi offline ứng dụng bị lỗi hiển thị font sớ, và phần chữ Hán bị lỗi ô vuông khi chèn tiếng Việt. | Ứng dụng chạy offline hoàn toàn, hiển thị sớ chuẩn đẹp, không bao giờ lỗi font dù trộn chữ Hán và chữ Việt. Hỗ trợ thay đổi font Hán Nôm tùy chọn. |
| **SUB-SYSTEM** (Thành phần) | Chưa tích hợp các bộ font vào gói tài nguyên app (assets). | `HanTuFontLoader` gọi `PdfGoogleFonts` tải font online. Font Hán tự chỉ dùng duy nhất 1 font `NotoSerifCJKsc` (giản thể) và áp dụng cho cả dòng hỗn hợp. | Tích hợp font local (Viet + Han) chuẩn vào assets. Bộ dựng `Hybrid Font Span Renderer` tự động bóc tách chữ Hán/chữ Việt để dùng đúng font tương thích. |

---

## What's changing

### Options Evaluated

#### Option A: Tích hợp Font nội bộ (Local Assets) + Bộ dựng hỗn hợp tự động (Hybrid Font Span Renderer) — [RECOMMENDED]
- **Approach:** 
  1. Tải và cấu hình các font tiếng Việt (`NotoSerif-Regular/Bold/Italic`) và font chữ Hán (`NotoSerifCJKsc-Regular.otf` hoặc bản rút gọn) trực tiếp vào thư mục `assets/fonts/` của ứng dụng.
  2. Sửa đổi `HanTuFontLoader` để load font trực tiếp từ gói ứng dụng thông qua `rootBundle` thay vì gọi API online, bảo đảm 100% tính năng hoạt động offline.
  3. Viết hàm tiện ích phân tách chuỗi ký tự hỗn hợp (chứa cả chữ Hán và tiếng Việt Quốc ngữ) thành các đoạn (spans) nhỏ dựa trên Unicode block. Sử dụng `pw.RichText` và `pw.TextSpan` trong thư viện PDF để gán font chữ Việt cho phần chữ Quốc ngữ và font chữ Hán cho phần chữ Hán tự.
- **Effort:** Medium (~1.5 ngày làm việc).
- **Risk:** Thấp.
- **Pros:** 
  - Khắc phục triệt để lỗi ô vuông (tofu) khi chèn tên tiếng Việt vào sớ Hán tự.
  - Ứng dụng in sớ offline hoàn toàn không cần kết nối Internet.
  - Không thay đổi cấu trúc mẫu sớ (layout truyền thống được giữ nguyên).
- **Cons:**
  - Tăng dung lượng file APK/IPA lên thêm khoảng 15MB do phải nhúng font Hán tự (có thể tối ưu bằng cách nén subset hoặc dùng font CJK nhẹ hơn).

#### Option B: Tải font bất đồng bộ và lưu bộ nhớ đệm (Caching Font Online)
- **Approach:**
  - Giữ dung lượng app nhỏ gọn bằng cách không đóng gói font chữ Hán CJK sẵn trong app.
  - Khi người dùng cài đặt app lần đầu hoặc chọn in sớ lần đầu, ứng dụng sẽ tải các font chữ này từ CDN và lưu vào thư mục lưu trữ của ứng dụng (`path_provider`). Các lần in sau sẽ dùng font cache này offline.
  - Vẫn áp dụng `Hybrid Font Span Renderer` để xử lý chuỗi hỗn hợp.
- **Effort:** Medium-High (~2 ngày làm việc - cần viết thêm logic tải, kiểm tra tiến trình và xử lý lỗi mạng).
- **Pros:** 
  - Dung lượng cài đặt ban đầu cực nhẹ.
- **Cons:** 
  - Phải có mạng trong lần chạy đầu tiên, nếu người dùng tải app xong đi cúng ở nơi không có sóng/offline thì tính năng in sớ sẽ bị hỏng hoàn toàn.

#### Option C: Tách biệt nội dung chữ Hán và thông tin gia chủ tiếng Việt
- **Approach:**
  - Thay đổi thiết kế mẫu sớ PDF: Nội dung chữ Hán sẽ chỉ in thuần chữ Hán (không chèn tên gia chủ/địa chỉ tiếng Việt vào trong).
  - Toàn bộ thông tin gia chủ tiếng Việt (Họ tên, địa chỉ, ngày cúng) sẽ được tách riêng ra một bảng hoặc phần chân sớ (footer) riêng biệt dùng hoàn toàn font tiếng Việt.
- **Effort:** Medium.
- **Pros:** Không phải viết thuật toán phân tách ký tự phức tạp.
- **Cons:** Làm mất đi cấu trúc sớ truyền thống (thông tin gia chủ bắt buộc phải nằm trong nội dung sớ để dâng lên thần linh), người dùng (các thầy cúng) sẽ không chấp nhận cách trình bày này.

---

### Multi-Dimensional Scoring Matrix

| Tiêu chí đánh giá | Trọng số | Option A (Local + Hybrid) | Option B (Cache Online) | Option C (Tách biệt) |
| :--- | :--- | :--- | :--- | :--- |
| **Kỹ thuật (Feasibility)** | 30% | **9/10** (Khả thi cao, thư viện PDF hỗ trợ RichText tốt) | **7/10** (Xử lý mạng và cache phức tạp hơn) | **8/10** (Đơn giản về mặt font nhưng sửa nhiều layout) |
| **Sản phẩm (Product Value)** | 30% | **10/10** (Offline hoàn toàn, giữ nguyên định dạng truyền thống) | **8/10** (Rủi ro lỗi lần đầu cúng không có mạng) | **5/10** (Không đúng chuẩn sớ cổ truyền, thầy cúng không thích) |
| **Thiết kế (UX/UI & Polish)** | 20% | **10/10** (Hiển thị mượt mà, không lỗi ký tự) | **10/10** (Chất lượng hiển thị tương đương Option A) | **6/10** (Bố cục sớ bị chia cắt kém tự nhiên) |
| **Kinh doanh (App Size / Cost)**| 20% | **8/10** (Tăng 15MB dung lượng APK, chấp nhận được với ứng dụng in ấn chuyên nghiệp) | **9/10** (App nhẹ, tối ưu lượt tải đầu) | **8/10** (Không thay đổi tài nguyên) |
| **Tổng điểm có trọng số** | **100%** | **9.3 / 10** | **8.3 / 10** | **6.7 / 10** |

---

## 🎯 Recommendation

**Lựa chọn Option A: Tích hợp Font nội bộ (Local Assets) + Bộ dựng hỗn hợp tự động (Hybrid Font Span Renderer)**

### Tại sao chọn Option A:
1. **Giải quyết triệt để bài toán Offline:** Sớ Việt Pro phục vụ các lễ cúng, thường diễn ra ở đình, chùa, gia đình ở vùng quê có thể có sóng di động yếu hoặc không có wifi. Việc đóng gói font nội bộ giúp ứng dụng hoạt động ổn định 100% trong mọi tình huống.
2. **Loại bỏ hoàn toàn lỗi hiển thị hỗn hợp:** Cơ chế `Hybrid Font Span Renderer` tự động phát hiện ký tự chữ Hán (CJK) và ký tự Latin (tiếng Việt có dấu) để gán chính xác font tương thích. Tránh hoàn toàn việc font Hán tự cố gắng vẽ chữ Việt gây ra các ô vuông lỗi.
3. **Giữ gìn cấu trúc sớ truyền thống:** Họ tên gia chủ và địa chỉ được chèn mượt mà vào đúng mạch văn chữ Hán của sớ giống như viết tay truyền thống.

---

## Next Steps for cm-planning:

1. **Chuẩn bị file font:** Tải các file font chữ Việt (`NotoSerif-Regular.ttf`, `NotoSerif-Bold.ttf`, `NotoSerif-Italic.ttf`) và font chữ Hán (`NotoSerifCJKsc-Regular.otf` hoặc font Hán Nôm `HanNomA.ttf`) vào thư mục `assets/fonts/`.
2. **Cập nhật `pubspec.yaml`:** Khai báo cấu trúc font nội bộ để Flutter biên dịch vào gói tài nguyên.
3. **Cải tiến `HanTuFontLoader`:** Chuyển đổi cơ chế load từ `rootBundle` thay vì `PdfGoogleFonts` online.
4. **Viết thuật toán `Hybrid Font Span Renderer`:** Viết hàm phân tách ký tự dựa trên mã Unicode để tách chuỗi sớ hỗn hợp thành các `pw.TextSpan`.
5. **Cập nhật `PdfGenerator`:** Thay thế các widget `pw.Text` hiển thị nội dung Hán tự hỗn hợp bằng widget RichText được dựng từ hàm bóc tách trên.
