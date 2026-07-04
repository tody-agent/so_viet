# Continuity Memory

- **Active Goal**: Thêm 2 chức năng gõ mõ tụng kinh sâu chuỗi hạt & chuông đồng cho thầy cúng (Phòng Hành Lễ Số)
- **Next Actions**:
  - [x] Đã hoàn thành toàn bộ checklist bao gồm: sound service, state management, widget panels, hub screen, integration và router.
- **Current Phase**: reviewed
- **Working Context**:
  - Tính năng Phòng Hành Lễ Số đã được triển khai đầy đủ và tích hợp vào màn hình chính + màn hình chi tiết nghi lễ. Các unit tests đã pass thành công.

## Mistakes & Learnings
- What Failed:      Yêu cầu quyền truy cập danh bạ bị từ chối lập tức hoặc lỗi trên Android (Pixel 3).
- Why It Failed:    Thư viện `permission_handler` khi yêu cầu nhóm quyền danh bạ `Permission.contacts` sẽ yêu cầu cả hai quyền `READ_CONTACTS` và `WRITE_CONTACTS` trên hệ điều hành Android. Việc thiếu khai báo `WRITE_CONTACTS` trong `AndroidManifest.xml` sẽ khiến yêu cầu quyền bị Android từ chối ngay lập tức hoặc bị lỗi.
- How to Prevent:   Luôn khai báo đầy đủ cả `READ_CONTACTS` và `WRITE_CONTACTS` trong `AndroidManifest.xml` khi sử dụng `permission_handler` để quản lý quyền danh bạ trên Android.
- Scope:            file:android/app/src/main/AndroidManifest.xml

- What Failed:      'package:flutter/src/widgets/autocomplete.dart': Failed assertion: line 192 pos 15: '(focusNode == null) == (textEditingController == null)': is not true.
- Why It Failed:    Flutter's Autocomplete widget asserts that either both focusNode and textEditingController are null, or both are non-null. Passing a custom textEditingController without a focusNode violates this assertion.
- How to Prevent:   Always instantiate and pass a custom FocusNode when passing a custom TextEditingController to the Autocomplete widget.
- Scope:            global
