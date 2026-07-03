import 'package:flutter/material.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../l10n/app_localizations.dart';

class ContactService {
  /// Kiểm tra trạng thái quyền danh bạ hiện tại
  static Future<bool> hasPermission() async {
    return await Permission.contacts.isGranted;
  }

  /// Yêu cầu quyền truy cập danh bạ, tích hợp Rationale và điều hướng đến Cài đặt (Settings) nếu bị từ chối
  static Future<bool> requestPermission(BuildContext context) async {
    final status = await Permission.contacts.status;

    if (status.isGranted) {
      return true;
    }

    final l10n = AppLocalizations.of(context)!;

    // Nếu bị từ chối trước đó (nhưng chưa bị vĩnh viễn trên Android)
    if (status.isDenied) {
      // Kiểm tra xem có cần giải thích lý do không (chỉ hoạt động chuẩn xác trên Android)
      final showRationale = await Permission.contacts.shouldShowRequestRationale;
      if (showRationale) {
        final confirmed = await _showRationaleDialog(context, l10n);
        if (!confirmed) return false;
      }

      // Kích hoạt popup xin quyền của hệ thống
      final requestStatus = await Permission.contacts.request();
      if (requestStatus.isGranted) {
        return true;
      }
      
      // Nếu sau khi hiện prompt mà người dùng từ chối
      if (requestStatus.isPermanentlyDenied) {
        await _showSettingsDialog(context, l10n);
      }
      return false;
    }

    // Nếu bị từ chối vĩnh viễn (hoặc đã từ chối một lần trên iOS)
    if (status.isPermanentlyDenied || status.isRestricted) {
      await _showSettingsDialog(context, l10n);
      return false;
    }

    return false;
  }

  /// Hiển thị hộp thoại Rationale để thuyết phục cấp quyền
  static Future<bool> _showRationaleDialog(BuildContext context, AppLocalizations l10n) async {
    return await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: Text(l10n.permissionContactsTitle),
            content: Text(l10n.permissionContactsRationale),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: Text(l10n.btnCancel),
              ),
              ElevatedButton(
                onPressed: () => Navigator.pop(ctx, true),
                child: const Text('Tiếp tục'),
              ),
            ],
          ),
        ) ??
        false;
  }

  /// Hiển thị hộp thoại hướng dẫn đi tới Cài đặt để kích hoạt thủ công
  static Future<void> _showSettingsDialog(BuildContext context, AppLocalizations l10n) async {
    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.permissionContactsTitle),
        content: Text(l10n.permissionContactsDeniedForever),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.btnCancel),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(ctx);
              await openAppSettings();
            },
            child: Text(l10n.btnGoToSettings),
          ),
        ],
      ),
    );
  }

  /// Mở màn hình picker danh bạ mặc định của thiết bị để chọn 1 contact
  static Future<Contact?> pickContact(BuildContext context) async {
    final granted = await requestPermission(context);
    if (!granted) return null;

    try {
      final contact = await FlutterContacts.openExternalPick();
      if (contact == null) return null;

      // Nạp thông tin đầy đủ của contact vừa chọn
      final fullContact = await FlutterContacts.getContact(contact.id);
      return fullContact;
    } catch (e) {
      debugPrint('Lỗi chọn contact từ danh bạ: $e');
      return null;
    }
  }

  /// Tìm kiếm danh sách gợi ý contact dựa trên query của họ tên hoặc SĐT
  static Future<List<Contact>> searchContacts(String query) async {
    if (query.trim().isEmpty) return [];
    
    final granted = await hasPermission();
    if (!granted) return [];

    try {
      final contacts = await FlutterContacts.getContacts(withProperties: true);
      final queryLower = query.toLowerCase().trim();

      return contacts.where((contact) {
        final displayName = contact.displayName.toLowerCase();
        final phones = contact.phones.map((p) => p.number.replaceAll(RegExp(r'\s+'), '')).toList();
        
        return displayName.contains(queryLower) || 
               phones.any((phone) => phone.contains(queryLower));
      }).toList();
    } catch (e) {
      debugPrint('Lỗi tìm kiếm danh bạ: $e');
      return [];
    }
  }
}
