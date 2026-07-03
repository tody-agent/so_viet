# 🪷 Sớ Việt - Vietnamese Traditional Worship App

**Ứng dụng Flutter đa nền tảng giúp người dùng in sớ khấn cúng, tra cứu văn khấn và hướng dẫn nghi lễ truyền thống Việt Nam (tập trung miền Bắc).**

[![Flutter](https://img.shields.io/badge/Flutter-3.16+-02569B?logo=flutter)](https://flutter.dev)
[![License](https://img.shields.io/badge/License-Educational-yellow)](LICENSE)
[![Platform](https://img.shields.io/badge/Platform-iOS%20%7C%20Android%20%7C%20Web%20%7C%20Desktop-blue)]()

---

## 🌟 Tính năng chính

| Module | Mô tả |
|--------|-------|
| 📜 **Tạo sớ** | Tạo sớ truyền thống (5 mẫu) - xuất PDF có viền trang trí - in trực tiếp |
| 📿 **Văn khấn** | Thư viện 15+ bài văn khấn miền Bắc đầy đủ (gia tiên, đền phủ, nghi lễ đặc biệt) |
| 🏯 **Nghi lễ** | Hướng dẫn 10 nghi lễ chi tiết: lễ vật, thời gian, trình tự, kiêng kỵ |
| 🌙 **Lịch âm** | Lịch âm dương, can chi, tiết khí, ngày vía Phật/Thánh/Mẫu |
| 👨‍👩‍👧 **Gia đình** | Lưu danh sách gia tiên + ngày giỗ (SQLite local) |
| ⚙️ **Cài đặt** | Theme sáng/tối, điều chỉnh cỡ chữ phù hợp người lớn tuổi |

## 📱 Nền tảng hỗ trợ

✅ Android 6.0+ (API 23+)
✅ iOS 12.0+
✅ Web (Chrome, Safari, Edge)
✅ Windows 10+
✅ macOS 10.15+
✅ Linux (Ubuntu 20.04+)

## 🚀 Cài đặt & Chạy

### Yêu cầu
- Flutter SDK 3.16.0 trở lên
- Dart SDK 3.2.0 trở lên
- Android Studio / VS Code / IntelliJ IDEA

### Các bước

```bash
# 1. Clone hoặc giải nén project
cd so_viet

# 2. Cài đặt dependencies
flutter pub get

# 3. Chạy app (tự động chọn device)
flutter run

# Chạy trên platform cụ thể:
flutter run -d chrome           # Web
flutter run -d windows          # Windows desktop
flutter run -d macos            # macOS
flutter run -d linux            # Linux
flutter run -d <android_id>     # Android device
flutter run -d <ios_id>         # iOS device

# Build release:
flutter build apk --release             # Android APK
flutter build appbundle --release       # Android App Bundle (Play Store)
flutter build ios --release             # iOS
flutter build web --release             # Web
flutter build windows --release         # Windows
flutter build macos --release           # macOS
flutter build linux --release           # Linux
```

## 📂 Cấu trúc dự án

```
so_viet/
├── lib/
│   ├── main.dart                        # Entry point
│   ├── app.dart                         # Root MaterialApp
│   │
│   ├── core/                            # Core utilities
│   │   ├── theme/                       # AppTheme + AppColors (đỏ-vàng truyền thống)
│   │   ├── constants/                   # App constants
│   │   └── utils/
│   │       ├── lunar_calendar.dart      # Lịch âm wrapper
│   │       └── pdf_generator.dart       # Sinh PDF sớ có viền trang trí
│   │
│   ├── data/
│   │   ├── models/                      # VanKhan, SoTemplate, NghiLe, GiaTien
│   │   ├── datasources/
│   │   │   ├── van_khan_data.dart       # 15+ bài văn khấn miền Bắc đầy đủ
│   │   │   ├── so_templates_data.dart   # 5 mẫu sớ Hán-Việt + nghĩa Việt
│   │   │   └── nghi_le_data.dart        # 10 hướng dẫn nghi lễ
│   │   └── local/
│   │       └── database_helper.dart     # SQLite CRUD
│   │
│   └── presentation/
│       ├── screens/                     # 11 màn hình
│       └── providers/                   # State management (provider)
│
├── assets/
│   ├── images/                          # Placeholder cho hoa văn, logo
│   └── fonts/                           # Placeholder cho font thư pháp
│
├── pubspec.yaml                         # Dependencies
└── README.md
```

## 📚 Nội dung tri thức

### ⚡ 56 Bài văn khấn đầy đủ (mở rộng từ 16 → 56)

#### 🏠 Cúng tại gia (16 bài)
Gia tiên ngày thường • Thổ Công-Táo Quân • Thần Tài • Ông Công Ông Táo (23 Chạp) • Giao Thừa (ngoài trời + trong nhà) • Mùng 1 Tết • Hóa Vàng • Rằm tháng Giêng • Tết Hàn Thực (3/3) • Tết Đoan Ngọ (5/5) • Rằm tháng 7 (Vu Lan) • Rằm tháng 10 (Hạ Nguyên) • Cúng giỗ • Tất Niên • Tạ ơn cuối năm

#### 🏯 Đền - Phủ - Chùa (15 bài)
Tam Bảo tại chùa • Đức Ông • Đức Thánh Hiền • Quan Thế Âm Bồ Tát • Cúng Phật tại nhà • Đền Hùng • Yên Tử • Chùa Bái Đính • Chùa Hương • Đền Trần Khai Ấn • Đền Kiếp Bạc • Đền Cờ

#### 🪷 Tứ Phủ - Đạo Mẫu (12 bài)
Mẫu Liễu Hạnh • Mẫu Thượng Ngàn • Mẫu Thoải • Phủ Dầy • Phủ Tây Hồ • Đức Thánh Trần • Quan Hoàng Bảy • Quan Hoàng Mười • Cô Bơ Bông • Cô Chín Sòng • Cậu Bé Đồi Ngang • Chầu Đệ Nhị • Bà Chúa Kho • Trình Đồng Mở Phủ

#### 🌸 Nghi lễ đặc biệt (13 bài)
Cầu duyên • Cầu tự • Dâng sao giải hạn • Tam Tai • Sao theo tháng • Cắt tiền duyên • Tạ mộ • Nhập trạch • Động thổ • Khai trương • Cúng xe • Bốc bát hương • Cô hồn • Thai nhi • Hằng Thuận (đám cưới chùa)

### 5 Mẫu sớ Hán-Việt
- Sớ Cầu An
- Sớ Giải Hạn
- Sớ Cầu Siêu
- Sớ Cúng Giỗ
- Sớ Cầu Duyên

### 10 Hướng dẫn nghi lễ
Giao Thừa, Ông Công Ông Táo, Rằm tháng 7, Tất Niên, Cúng giỗ, Nhập trạch, Đầy tháng - Thôi nôi, Tạ mộ, Thần Tài, Cầu duyên

## 🎨 Design System

- **Primary**: `#8B0000` (Đỏ truyền thống)
- **Secondary**: `#D4AF37` (Vàng kim)
- **Background**: `#FAF3E0` (Giấy dó)
- **Brown**: `#5D4037` (Gỗ bàn thờ)
- **Font**: Be Vietnam Pro (body), Noto Serif (titles)
- **Material 3** với theme tùy chỉnh

## 📦 Dependencies chính

```yaml
provider: ^6.1.1           # State management
go_router: ^13.2.0         # Navigation
sqflite: ^2.3.2            # Local DB
pdf: ^3.10.8               # PDF generation
printing: ^5.12.0          # In ấn + share PDF
lunar: ^1.7.4              # Lịch âm
google_fonts: ^6.2.1       # Font tiếng Việt
share_plus: ^7.2.2         # Chia sẻ file
```

## 🛣️ Roadmap

### MVP v1.0 (Hiện tại) ✅
- [x] **56 bài văn khấn** (mở rộng từ 16 bài)
- [x] 5 mẫu sớ với PDF export có viền trang trí
- [x] 10 hướng dẫn nghi lễ chi tiết
- [x] Lịch âm + ngày vía 12 tháng
- [x] Quản lý gia tiên (SQLite)
- [x] **Logo + assets trang trí truyền thống**
- [x] **Hướng dẫn tải font Thư pháp + Hán Nôm**

### v1.1 (Sắp tới)
- [ ] Thêm 50+ bài văn khấn nữa (lên 100+)
- [ ] 10 mẫu sớ với chữ Hán Nôm đầy đủ
- [ ] Audio đọc văn khấn (TTS giọng nam Bắc Bộ)
- [ ] Push notification nhắc ngày giỗ

### v2.0 (Tương lai)
- [ ] Backend sync (Firebase/Supabase)
- [ ] AI Chatbot "Thầy AI"
- [ ] Tính ngày hoàng đạo nâng cao
- [ ] Bản đồ đền chùa miền Bắc

## ⚠️ Disclaimer

**Nội dung trong ứng dụng mang tính tham khảo văn hóa - tín ngưỡng dân gian Việt Nam, không cổ súy mê tín dị đoan.** Người dùng nên kết hợp với sự hướng dẫn của các bậc cao niên hoặc thầy có uy tín.

## 📖 Nguồn tham khảo

- "Văn khấn cổ truyền Việt Nam" - Trương Thìn (NXB Văn hóa Thông tin)
- "Việt Nam phong tục" - Phan Kế Bính
- "Đất lề quê thói" - Nhất Thanh
- "Tín ngưỡng thờ Mẫu Tứ Phủ" - Ngô Đức Thịnh
- "Tập văn cúng gia tiên" - Nguyễn Văn Huyên
- Khảo sát thực địa: Phủ Tây Hồ, Phủ Dầy, Đền Trần, Chùa Hà, Đền Bà Chúa Kho

## 📜 Giấy phép

Educational / Personal use. Phục vụ mục đích bảo tồn văn hóa truyền thống Việt Nam.

---

🪷 *Sớ Việt - Giữ gìn giá trị tâm linh truyền thống trong thời đại số* 🪷
