# Design: Simple Local Backup & Restore System

This initiative designs a simple, robust, and offline-friendly database Backup & Restore system for the Sớ Việt app. It ensures that the user's customer database, family lists, and prayer schedules are preserved across app updates, re-installations, or device changes.

## Context & Technical Approach

### Target Architecture
We implement a hybrid local-first approach:
1. **OS-Level Auto Backup (Zero-Touch)**:
   - **iOS (iCloud Backup)**: All files in the `ApplicationDocumentsDirectory` (including `so_viet_v3.db`) are automatically backed up to iCloud by default. When the app is reinstalled from the App Store on the same iCloud account, the OS automatically restores the directory.
   - **Android (Google Drive Auto Backup)**: We configure `AndroidManifest.xml` and backup rules so that Google Drive automatically backs up the database file and shared preferences (up to 25MB).
2. **Manual Backup & Restore (Local File Export/Import)**:
   - **Export**: Copies the active `so_viet_v3.db` file to a temporary location and triggers `share_plus` to open the native share sheet. The user can save the file to their Files app, Google Drive, iCloud, or share it via Zalo/Messenger/Email.
   - **Import**: Allows the user to pick a `.db` file using `file_picker`. The app validates the database structure (checks that it is a valid SQLite file with correct tables), makes a temporary fallback copy of the current database, overwrites the active database file, and reloads the data in all active providers.

### Database Version Alignment
The app uses SQLite (`sqflite` package) for local data storage under the name `so_viet_v3.db` (Schema Version 5). The file size is typically very small (under 5MB for thousands of records), making direct file copying extremely fast, safe, and resource-friendly.

## Proposed Changes

### Dependencies
- **[file_picker](https://pub.dev/packages/file_picker) (version `^8.0.0`)**: Used to select the database backup file from the device storage.
- **[share_plus](https://pub.dev/packages/share_plus)**: Already in `pubspec.yaml`, used to share the database file.

### Component 1: OS-Level Auto Backup Configuration (Android)

We will enable Google Auto Backup on Android by configuring the manifest and defining the backup rules.

#### [MODIFY] [AndroidManifest.xml](file:///Volumes/Data/Builder/So_Viet/android/app/src/main/AndroidManifest.xml)
- Add `android:allowBackup="true"`, `android:fullBackupContent="@xml/backup_rules_legacy"` and `android:dataExtractionRules="@xml/backup_rules"` to the `<application>` tag.

#### [NEW] [backup_rules.xml](file:///Volumes/Data/Builder/So_Viet/android/app/src/main/res/xml/backup_rules.xml)
- Configures modern Android (API 31+) to back up the database directory and shared preferences.

#### [NEW] [backup_rules_legacy.xml](file:///Volumes/Data/Builder/So_Viet/android/app/src/main/res/xml/backup_rules_legacy.xml)
- Configures legacy Android (API 23-30) for full backups.

---

### Component 2: Manual Backup & Restore Logic

#### [MODIFY] [database_helper.dart](file:///Volumes/Data/Builder/So_Viet/lib/data/local/database_helper.dart)
- Add `closeDatabase()` to close the active connection.
- Add `restoreDatabase(String backupPath)` to safely validate and restore from a backup file.

#### [MODIFY] [settings_provider.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/providers/settings_provider.dart)
- Expose methods to trigger backup (copy to temp & share) and restore (file picker -> database helper restore -> reload providers).

---

### Component 3: Backup UI Screen

#### [NEW] [backup_screen.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/screens/settings/backup_screen.dart)
- Create a dedicated UI under Settings for "Sao lưu & Khôi phục dữ liệu".
- Displays clear, simple explanations for users (especially elderly users) on how to back up and restore their data (e.g. "Gửi file qua Zalo" or "Lưu vào máy").
- Buttons:
  - **Sao lưu dữ liệu (Xuất file)**: Exports and shares the `.db` file.
  - **Khôi phục dữ liệu (Nhập file)**: Launches the file picker, validates, imports, and refreshes the database.

---

## Verification Plan

### Automated Verification
- Verify database helper tests for closing and reloading connections.
- Run `dart analyze` to ensure no lint warnings or static analysis errors.

### Manual Verification
1. **Export Test**: Tap "Sao lưu dữ liệu" and ensure the system Share Sheet appears with the file. Send/save the file successfully.
2. **Import Test**:
   - Add a dummy customer to the directory.
   - Tap "Khôi phục dữ liệu" and select the backup file.
   - Verify that the app reloads the data, overwriting the current state with the backup state.
3. **Android Build Test**: Compile and run the app on an Android device/emulator to ensure configurations in `AndroidManifest.xml` do not cause build errors.
