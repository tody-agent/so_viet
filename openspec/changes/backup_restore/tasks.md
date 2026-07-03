# Implementation Checklist - Simple Local Backup & Restore

## Phase 1: Dependencies & Configuration
- [ ] 1.1 Add `file_picker: ^8.0.0` to [pubspec.yaml](file:///Volumes/Data/Builder/So_Viet/pubspec.yaml) and run `flutter pub get`.
- [ ] 1.2 Enable Android Auto Backup in [AndroidManifest.xml](file:///Volumes/Data/Builder/So_Viet/android/app/src/main/AndroidManifest.xml) by adding `android:allowBackup="true"`, `android:fullBackupContent="@xml/backup_rules_legacy"`, and `android:dataExtractionRules="@xml/backup_rules"`.
- [ ] 1.3 Create [backup_rules.xml](file:///Volumes/Data/Builder/So_Viet/android/app/src/main/res/xml/backup_rules.xml) and [backup_rules_legacy.xml](file:///Volumes/Data/Builder/So_Viet/android/app/src/main/res/xml/backup_rules_legacy.xml).

## Phase 2: Database Helper Extensions
- [ ] 2.1 Add `closeDatabase()` in [database_helper.dart](file:///Volumes/Data/Builder/So_Viet/lib/data/local/database_helper.dart) to close current SQLite database connection.
- [ ] 2.2 Implement `restoreDatabase(String backupPath)` in [database_helper.dart](file:///Volumes/Data/Builder/So_Viet/lib/data/local/database_helper.dart) to backup the current DB locally as a temporary file, copy the new file over, validate it, and reinitialize.

## Phase 3: Backup UI Screen & Navigation
- [ ] 3.1 Add new translations for Backup/Restore UI in [app_vi.arb](file:///Volumes/Data/Builder/So_Viet/lib/l10n/app_vi.arb) and [app_en.arb](file:///Volumes/Data/Builder/So_Viet/lib/l10n/app_en.arb).
- [ ] 3.2 Create [backup_screen.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/screens/settings/backup_screen.dart) UI with export/import actions.
- [ ] 3.3 Add navigation tile to the Backup & Restore screen in [settings_screen.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/screens/settings_screen.dart).

## Phase 4: Verification & Handover
- [ ] 4.1 Verify that exporting database (Share sheet) works.
- [ ] 4.2 Verify that importing database (File picker -> overwrite -> reload) works correctly and refreshes list views immediately.
- [ ] 4.3 Run `dart analyze` to ensure the project contains no warnings or static errors.
