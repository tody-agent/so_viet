#!/bin/bash
# scripts/test.sh - Script chạy test ứng dụng Sớ Việt

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
if [ -f "$SCRIPT_DIR/env.sh" ]; then
  source "$SCRIPT_DIR/env.sh"
fi

echo "🔍 Đang phân tích mã nguồn (Static analysis)..."
flutter analyze

echo "🧪 Đang chạy unit/widget tests..."
flutter test --coverage

echo "✅ Tất cả các kiểm thử hoàn tất!"
