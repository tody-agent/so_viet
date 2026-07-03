# Walkthrough: macOS Build Configuration & Verification

We have successfully resolved environment, Xcode deployment settings, and Dart compilation errors to build and run the macOS version of the application.

## Changes Made

### 1. Environment Configuration
* **Modified File**: [env.sh](file:///Volumes/Data/Builder/So_Viet/scripts/env.sh)
* **Change**: Added `export DEVELOPER_DIR="/Applications/Xcode-beta.app/Contents/Developer"` to ensure the shell scripts can find and use Xcode-beta's `xcodebuild` utility.

### 2. macOS Deployment Target Updates
* **Modified File**: [Podfile](file:///Volumes/Data/Builder/So_Viet/macos/Podfile)
  * Updated platform target version from `10.15` to `12.0`.
  * Updated the `post_install` hook to dynamically force all Pod dependencies (such as `flutter_tts`, `share_plus`, and `FlutterMacOS`) to compile with `MACOSX_DEPLOYMENT_TARGET = 12.0` to resolve Xcode compilation errors.
* **Modified File**: [project.pbxproj](file:///Volumes/Data/Builder/So_Viet/macos/Runner.xcodeproj/project.pbxproj)
  * Updated `MACOSX_DEPLOYMENT_TARGET` to `12.0` across all configurations (Debug, Release, Profile).

### 3. Product Name & Localization Adjustment
* **Modified File**: [AppInfo.xcconfig](file:///Volumes/Data/Builder/So_Viet/macos/Runner/Configs/AppInfo.xcconfig)
  * Updated internal `PRODUCT_NAME` to `so_viet` (ASCII only) to bypass macOS code-signing folder path issues caused by Vietnamese accents.
* **Modified File**: [Info.plist](file:///Volumes/Data/Builder/So_Viet/macos/Runner/Info.plist)
  * Added `CFBundleDisplayName` set to `Văn Khấn Vũ Minh` to retain the localized display name in the Dock, Finder, and menus.

### 4. Dart Compiler Fix
* **Modified File**: [khach_hang_edit_screen.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/screens/khach_hang/khach_hang_edit_screen.dart)
  * Fixed a compile error where the undefined getter `localeCode` was called on `AppLocalizations`. Changed it to use the standard `Localizations.localeOf(context).languageCode == 'vi'` check.

---

## Verification Results

### Build Execution
We cleaned the project cache, removed the old build, and successfully built the macOS debug application from scratch:
```bash
./scripts/build.sh macos debug
```
Output:
```
✓ Built build/macos/Build/Products/Debug/so_viet.app
```

### Application Launch
Launched the application on macOS using:
```bash
open build/macos/Build/Products/Debug/so_viet.app
```
The app has successfully started on your screen.
