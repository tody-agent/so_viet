# Assets - Fonts

## Font cần thêm để có style đẹp hơn:

### Font thư pháp Việt (cho tiêu đề sớ):
- `ThuPhap-Regular.ttf` - Font thư pháp Việt
- Tải miễn phí tại: https://www.fontspace.com/category/vietnamese

### Font Hán Nôm (cho sớ chữ Hán):
- `NotoSansHK-Regular.otf` - Hỗ trợ chữ Hán
- `HanNomA.ttf` / `HanNomB.ttf` - Font Hán Nôm chuẩn của Viện Hán Nôm
- Tải tại: https://hannom-rcv.org/

### Sau khi thêm font, sửa pubspec.yaml:
```yaml
flutter:
  fonts:
    - family: ThuPhap
      fonts:
        - asset: assets/fonts/ThuPhap-Regular.ttf
    - family: HanNom
      fonts:
        - asset: assets/fonts/HanNomA.ttf
```

Hiện app dùng Google Fonts (Be Vietnam Pro + Noto Serif) tải về tự động khi chạy lần đầu.
