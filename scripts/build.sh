#!/bin/bash
# scripts/build.sh - Script build ứng dụng Sớ Việt

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
if [ -f "$SCRIPT_DIR/env.sh" ]; then
  source "$SCRIPT_DIR/env.sh"
fi

PLATFORM=$1
MODE=${2:-release}

if [ -z "$PLATFORM" ]; then
  echo "Usage: $0 <platform> [mode: debug|profile|release]"
  echo "Platforms: apk, appbundle, ios, web, macos, windows, linux"
  exit 1
fi

# Chạy pub get trước để đảm bảo dependencies đầy đủ
flutter pub get

# 🛡️ CHẠY AUTOMATION TEST GATE TRƯỚC KHI BUILD
echo "🛡️ Chạy Test Gate tự động trước khi build..."
if [ -f "$SCRIPT_DIR/run_tests.sh" ]; then
  SKIP_INTEGRATION_TESTS=true "$SCRIPT_DIR/run_tests.sh"
  TEST_EXIT_CODE=$?
  if [ $TEST_EXIT_CODE -ne 0 ]; then
    echo "❌ Test Gate THẤT BẠI! Hủy bỏ quá trình build."
    exit $TEST_EXIT_CODE
  fi
  echo "✅ Test Gate ĐẠT YÊU CẦU! Tiếp tục build..."
else
  echo "⚠️ Không tìm thấy scripts/run_tests.sh, bỏ qua bước chạy test."
fi

case "$PLATFORM" in
  apk)
    flutter build apk --$MODE
    ;;
  appbundle)
    flutter build appbundle --$MODE
    ;;
  ios)
    flutter build ios --$MODE --no-codesign
    ;;
  web)
    flutter build web --$MODE
    ;;
  macos)
    flutter build macos --$MODE
    ;;
  windows)
    flutter build windows --$MODE
    ;;
  linux)
    flutter build linux --$MODE
    ;;
  *)
    echo "❌ Nền tảng không hỗ trợ: $PLATFORM"
    exit 1
    ;;
esac

echo "✅ Build hoàn tất!"
