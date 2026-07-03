#!/bin/bash
# =====================================================
# Script tự động tải fonts miễn phí cho Sớ Việt App
# =====================================================
# Yêu cầu: curl, unzip
# Sử dụng: bash download_fonts.sh
# =====================================================

set -e
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
cd "$SCRIPT_DIR"

echo "🪷 Sớ Việt - Đang tải fonts truyền thống Việt Nam..."
echo "==================================================="

# 1. NOTO SERIF VIETNAMESE (font Hán-Việt phổ thông)
echo ""
echo "📥 [1/4] Tải Noto Serif Vietnamese (cho thân văn khấn)..."
curl -L -o noto_serif.zip "https://fonts.google.com/download?family=Noto%20Serif" 2>/dev/null || {
  echo "⚠ Không tải được trực tiếp. Vui lòng tải thủ công tại:"
  echo "   https://fonts.google.com/noto/specimen/Noto+Serif"
}
[ -f noto_serif.zip ] && unzip -o noto_serif.zip "static/NotoSerif-Regular.ttf" "static/NotoSerif-Bold.ttf" "static/NotoSerif-Italic.ttf" -d . 2>/dev/null
[ -f static/NotoSerif-Regular.ttf ] && mv static/NotoSerif-*.ttf . && rmdir static 2>/dev/null
rm -f noto_serif.zip

# 2. BE VIETNAM PRO (font hiện đại có hỗ trợ tiếng Việt)
echo ""
echo "📥 [2/4] Tải Be Vietnam Pro (font UI hiện đại)..."
curl -L -o bevietnampro.zip "https://fonts.google.com/download?family=Be%20Vietnam%20Pro" 2>/dev/null || {
  echo "⚠ Vui lòng tải thủ công tại:"
  echo "   https://fonts.google.com/specimen/Be+Vietnam+Pro"
}
[ -f bevietnampro.zip ] && unzip -o bevietnampro.zip "BeVietnamPro-Regular.ttf" "BeVietnamPro-Bold.ttf" -d . 2>/dev/null
rm -f bevietnampro.zip

# 3. NOTO SERIF CJK (font Hán Nôm chuẩn từ Google)
echo ""
echo "📥 [3/4] Tải Noto Serif CJK SC (cho chữ Hán trong sớ)..."
curl -L -o noto_serif_cjk.otf "https://github.com/googlefonts/noto-cjk/raw/main/Serif/OTF/SimplifiedChinese/NotoSerifCJKsc-Regular.otf" 2>/dev/null || {
  echo "⚠ Vui lòng tải thủ công tại:"
  echo "   https://github.com/googlefonts/noto-cjk"
}

# 4. THƯ PHÁP VIỆT (UVN Thư Pháp) - khuyến khích tải thủ công
echo ""
echo "📥 [4/4] Hướng dẫn tải font Thư Pháp Việt:"
echo ""
echo "   Vì lý do bản quyền, bạn nên tải thủ công các font sau:"
echo ""
echo "   ✓ UVN Thư Pháp:"
echo "     https://www.fontspace.com/category/calligraphy/vietnamese"
echo ""
echo "   ✓ SVN-AlexBrush (thư pháp đẹp):"
echo "     https://befonts.com/search/svn-alexbrush"
echo ""
echo "   ✓ HAN NOM A/B (Font Hán Nôm chuẩn của Viện Hán Nôm):"
echo "     http://hannom.org/font.html"
echo ""
echo "   Tải xong, copy file .ttf vào thư mục này."
echo ""

# Kiểm tra kết quả
echo "==================================================="
echo "✅ Hoàn tất! Các font đã có trong thư mục:"
ls -lh *.ttf *.otf 2>/dev/null | awk '{print "   " $NF " (" $5 ")"}'
echo ""
echo "📝 Sau khi tải xong, mở pubspec.yaml và uncomment phần fonts."
echo "🪷 Cảm ơn bạn đã dùng Sớ Việt!"
