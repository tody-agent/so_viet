# Design: Khách hàng / Gia chủ => Tín chủ & UI Refinements

## Context & Technical Approach
Sớ Việt Pro app manages devotee/believer profiles, currently labeled in the UI as "Khách hàng" (in professional mode) or "Gia chủ" (in standard/family mode).
The user wants to rename all user-facing terminology from "Khách hàng" and "Gia chủ" to "Tín chủ" to better suit the spiritual/traditional context of writing petitions.
Additionally, the user requested UI adjustments to the devotee list screen (`KhachHangListScreen`):
1. Remove the redundant "+ THÊM KHÁCH HÀNG / GIA CHỦ" floating action button (FAB) at the bottom right.
2. Make the "+" action in the AppBar clearer by displaying it as a "+ Thêm" button.

## Proposed Changes

### UI / Presentation Layer

#### [MODIFY] [khach_hang_list_screen.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/screens/khach_hang/khach_hang_list_screen.dart)
- Remove `floatingActionButton: FloatingActionButton.extended(...)`.
- Change the `appBar` actions: replace `IconButton` with `TextButton.icon` showing "+ Thêm".
- Update screen title and local labels from "Khách hàng" / "Gia đình" / "Gia chủ" to "Tín chủ".

#### [MODIFY] [khach_hang_detail_screen.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/screens/khach_hang/khach_hang_detail_screen.dart)
- Update "TẠO SỚ CHO KHÁCH HÀNG NÀY" to "TẠO SỚ CHO TÍN CHỦ NÀY".

#### [MODIFY] [khach_hang_edit_screen.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/screens/khach_hang/khach_hang_edit_screen.dart)
- Update appBar title to "Sửa thông tin tín chủ" or "Thêm tín chủ mới".
- Update button texts from "LƯU KHÁCH HÀNG" to "LƯU TÍN CHỦ", "XÓA KHÁCH HÀNG" to "XÓA TÍN CHỦ".
- Update dialogs and snackbar messages to refer to "tín chủ" instead of "khách hàng".

#### [MODIFY] [so_create_screen.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/screens/so_create_screen.dart)
- Update selector dropdown, instructions, section titles, and button labels from "Khách hàng" / "Gia chủ" to "Tín chủ".

#### [MODIFY] [settings_screen.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/screens/settings_screen.dart)
- Update UiMode details to refer to "tín chủ" instead of "gia chủ" or "khách hàng".

#### [MODIFY] [onboarding_screen.dart](file:///Volumes/Data/Builder/So_Viet/lib/presentation/screens/onboarding/onboarding_screen.dart)
- Update descriptions and voice over texts regarding "gia chủ" or "khách hàng" to "tín chủ".

#### [MODIFY] [app_vi.arb](file:///Volumes/Data/Builder/So_Viet/lib/l10n/app_vi.arb)
- Rename localization key `"navCustomers"` to `"Tín chủ"`.

## Verification
- Run local static analysis: `flutter analyze`
- Run the Flutter app and verify the list screen UI (no FAB, action button "+ Thêm" in AppBar).
- Check settings page, creation flow, onboarding, and details screen to ensure all occurrences are correctly replaced.
