#!/bin/bash
# scripts/env.sh - Cấu hình môi trường Flutter

# Vị trí cài đặt mặc định của Flutter qua brew cask
FLUTTER_BREW_PATH="/Users/hailm/homebrew/share/flutter/bin"

if [ -d "$FLUTTER_BREW_PATH" ]; then
  export PATH="$FLUTTER_BREW_PATH:$PATH"
else
  # Dự phòng nếu người dùng cài đặt ở chỗ khác
  DEFAULT_HOME_FLUTTER="/Users/hailm/development/flutter/bin"
  if [ -d "$DEFAULT_HOME_FLUTTER" ]; then
    export PATH="$DEFAULT_HOME_FLUTTER:$PATH"
  fi
fi

# Fix lỗi chứng chỉ SSL cho CocoaPods/Ruby cài qua Homebrew
export SSL_CERT_FILE="/Users/hailm/homebrew/etc/ca-certificates/cert.pem"

# Cấu hình JDK và Android SDK cài qua Homebrew
export PATH="/Users/hailm/homebrew/opt/openjdk@17/bin:$PATH"
export JAVA_HOME="/Users/hailm/homebrew/opt/openjdk@17"
export ANDROID_HOME="/Users/hailm/homebrew/share/android-commandlinetools"
export PATH="$ANDROID_HOME/cmdline-tools/latest/bin:$ANDROID_HOME/platform-tools:$PATH"

# Cấu hình Developer Directory cho Xcode
export DEVELOPER_DIR="/Applications/Xcode-beta.app/Contents/Developer"

