# 📝 Hướng dẫn cài đặt Fonts cho Sớ Việt

## 🎯 Tổng quan

App hỗ trợ **3 nhóm font**:

| Loại font | Mục đích | Khuyến nghị |
|-----------|----------|-------------|
| **Thân văn** (body) | Đọc văn khấn, UI thường | Be Vietnam Pro |
| **Tiêu đề** (titles) | Tên sớ, heading | Noto Serif |
| **Hán-Việt** (calligraphy) | Chữ Hán trong sớ | Noto Serif CJK SC |
| **Thư pháp** (decorative) | Trang trí sớ, tiêu đề lớn | UVN Thư Pháp |

## 🚀 Cách 1: Dùng Google Fonts (Tự động - đang dùng)

✅ **Không cần làm gì** - app đã dùng `google_fonts` package, tự động tải khi chạy lần đầu.

Font đang dùng:
- `Be Vietnam Pro` (body)
- `Noto Serif` (titles)

## 🎨 Cách 2: Bổ sung Font Thư Pháp Việt (Tùy chọn nâng cao)

### Bước 1: Tải font

**A. Font Thư Pháp Việt (cho trang trí sớ):**
- Tải miễn phí tại: https://www.fontspace.com/category/calligraphy
- Font đề xuất: `UVF Bell Bottom`, `SVN-AlexBrush`, `iCiel Cadena`
- Tải file `.ttf` về thư mục này

**B. Font Hán Nôm chuẩn:**

| Font | Nguồn | Ghi chú |
|------|-------|---------|
| Noto Sans CJK SC | [GitHub googlefonts/noto-cjk](https://github.com/googlefonts/noto-cjk) | Miễn phí, mã nguồn mở |
| HAN NOM A/B | [Viện Hán Nôm](http://hannom.org/font.html) | Chuẩn nghiên cứu Hán Nôm VN |
| SourceHanSerifSC | [Adobe Fonts](https://github.com/adobe-fonts/source-han-serif) | Đẹp, có nhiều style |

### Bước 2: Đặt file vào assets/fonts/

```
assets/fonts/
├── BeVietnamPro-Regular.ttf
├── BeVietnamPro-Bold.ttf
├── NotoSerif-Regular.ttf
├── NotoSerif-Bold.ttf
├── ThuPhap-Regular.ttf          # ← font thư pháp Việt
├── NotoSerifCJKsc-Regular.otf   # ← font Hán
└── HanNomA.ttf                  # ← font Hán Nôm
```

### Bước 3: Cập nhật pubspec.yaml

Mở `pubspec.yaml` và uncomment + sửa phần `fonts`:

```yaml
flutter:
  fonts:
    - family: BeVietnamPro
      fonts:
        - asset: assets/fonts/BeVietnamPro-Regular.ttf
        - asset: assets/fonts/BeVietnamPro-Bold.ttf
          weight: 700

    - family: NotoSerif
      fonts:
        - asset: assets/fonts/NotoSerif-Regular.ttf
        - asset: assets/fonts/NotoSerif-Bold.ttf
          weight: 700

    - family: ThuPhap
      fonts:
        - asset: assets/fonts/ThuPhap-Regular.ttf

    - family: HanNom
      fonts:
        - asset: assets/fonts/NotoSerifCJKsc-Regular.otf
        - asset: assets/fonts/HanNomA.ttf
```

### Bước 4: Sửa AppTheme

Mở `lib/core/theme/app_theme.dart` và thay `GoogleFonts.beVietnamProTextTheme(...)` thành:

```dart
// Dùng font local thay vì Google Fonts
fontFamily: 'BeVietnamPro',
```

### Bước 5: Chạy lại

```bash
flutter clean
flutter pub get
flutter run
```

## 🛠️ Cách 3: Dùng script tải tự động

```bash
cd assets/fonts/
chmod +x download_fonts.sh
./download_fonts.sh
```

Script sẽ tự động tải các font miễn phí từ Google Fonts và GitHub.

## 📋 Bảng tham khảo font phổ biến

### Font Thư pháp Việt miễn phí:
- **UVN Bay Buom** - Mềm mại, đẹp cho sớ
- **SVN-AlexBrush** - Cổ điển
- **iCiel Cadena** - Hiện đại
- **TFL Anberea** - Có hoa văn

### Font Hán Nôm uy tín:
- **Noto Serif CJK SC** - Google (miễn phí 100%)
- **Source Han Serif SC** - Adobe (miễn phí)
- **HAN NOM A/B** - Viện Hán Nôm Việt Nam (giáo dục)

## ⚠️ Lưu ý bản quyền

- Chỉ dùng font có giấy phép phù hợp (SIL OFL, Apache 2.0, MIT...)
- Không dùng font crack/lậu
- Khi publish app lên store, đảm bảo có quyền sử dụng font

---

🪷 *Font đẹp giúp sớ thêm trang trọng - giữ gìn nét đẹp văn hóa Việt!*
