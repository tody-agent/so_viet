import 'package:flutter/foundation.dart';

import '../../core/error/app_error_handler.dart';
import '../../core/services/notification_service.dart';
import '../../data/local/database_helper.dart';
import '../../data/models/lich_cung.dart';

class LichCungProvider extends ChangeNotifier {
  final DatabaseHelper _db;

  LichCungProvider({DatabaseHelper? db}) : _db = db ?? DatabaseHelper.instance;

  List<LichCung> _upcomingSchedules = [];
  List<LichCung> _customerSchedules = [];
  List<LichCung> _allSchedules = [];
  String? _errorMessage;

  List<LichCung> get upcomingSchedules => _upcomingSchedules;
  List<LichCung> get customerSchedules => _customerSchedules;
  List<LichCung> get allSchedules => _allSchedules;
  String? get errorMessage => _errorMessage;


  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  /// Nạp tất cả lịch lễ trong vòng 60 ngày tới phục vụ kiểm tra trùng lịch cúng
  Future<void> loadAllSchedules() async {
    try {
      final now = DateTime.now();
      final startOfToday = DateTime(now.year, now.month, now.day);
      final endOf60Days = DateTime(now.year, now.month, now.day, 23, 59, 59).add(const Duration(days: 59));
      
      _allSchedules = await _db.getUpcomingLichCung(startOfToday, endOf60Days);
      notifyListeners();
    } catch (e, stack) {
      debugPrint('LichCungProvider: Error loading all schedules: $e');
      AppErrorHandler.instance.reportError(
        e, stackTrace: stack, source: 'LichCungProvider.loadAllSchedules',
      );
    }
  }

  /// Nạp các lịch lễ trong vòng 7 ngày tới (từ đầu ngày hôm nay)
  Future<void> loadUpcomingSchedules() async {
    try {
      _errorMessage = null;
      final now = DateTime.now();
      final startOfToday = DateTime(now.year, now.month, now.day);
      final endOf7Days = DateTime(now.year, now.month, now.day, 23, 59, 59).add(const Duration(days: 6));
      
      _upcomingSchedules = await _db.getUpcomingLichCung(startOfToday, endOf7Days);
      
      // Schedule notifications for all upcoming schedules
      for (final lc in _upcomingSchedules) {
        await _scheduleSingleNotification(lc);
      }
      
      // Load all schedules for conflict check too
      await loadAllSchedules();
      
      notifyListeners();
    } catch (e, stack) {
      _errorMessage = 'Không thể tải lịch cúng sắp tới';
      notifyListeners();
      AppErrorHandler.instance.reportError(
        e, stackTrace: stack, source: 'LichCungProvider.loadUpcomingSchedules',
      );
    }
  }

  /// Nạp các lịch lễ của một gia chủ cụ thể
  Future<void> loadSchedulesForCustomer(int khachHangId) async {
    try {
      _customerSchedules = await _db.getLichCungByKhachHang(khachHangId);
      notifyListeners();
    } catch (e, stack) {
      _customerSchedules = [];
      notifyListeners();
      AppErrorHandler.instance.reportError(
        e, stackTrace: stack, source: 'LichCungProvider.loadSchedulesForCustomer',
      );
    }
  }

  /// Thêm mới lịch cúng
  Future<bool> add(LichCung lc) async {
    try {
      final insertedId = await _db.insertLichCung(lc);
      final newLc = lc.copyWith(id: insertedId);
      await loadUpcomingSchedules();
      await loadSchedulesForCustomer(lc.khachHangId);
      
      // Schedule notification
      await _scheduleSingleNotification(newLc);
      return true;
    } catch (e, stack) {
      AppErrorHandler.instance.reportError(
        e, stackTrace: stack, source: 'LichCungProvider.add',
        userMessage: 'Không thể thêm lịch cúng',
      );
      return false;
    }
  }

  /// Cập nhật lịch cúng
  Future<bool> update(LichCung lc) async {
    try {
      await _db.updateLichCung(lc);
      await loadUpcomingSchedules();
      await loadSchedulesForCustomer(lc.khachHangId);
      
      // Reschedule notification
      await _scheduleSingleNotification(lc);
      return true;
    } catch (e, stack) {
      AppErrorHandler.instance.reportError(
        e, stackTrace: stack, source: 'LichCungProvider.update',
        userMessage: 'Không thể cập nhật lịch cúng',
      );
      return false;
    }
  }

  /// Xóa lịch cúng
  Future<bool> delete(int id, int khachHangId) async {
    try {
      await _db.deleteLichCung(id);
      await loadUpcomingSchedules();
      await loadSchedulesForCustomer(khachHangId);
      
      // Cancel notification
      await NotificationService.instance.cancel(id);
      return true;
    } catch (e, stack) {
      AppErrorHandler.instance.reportError(
        e, stackTrace: stack, source: 'LichCungProvider.delete',
        userMessage: 'Không thể xóa lịch cúng',
      );
      return false;
    }
  }

  Future<void> _scheduleSingleNotification(LichCung lc) async {
    if (lc.id == null) return;
    
    // Cancel existing one first to avoid duplicates
    await NotificationService.instance.cancel(lc.id!);
    
    // Target 8:00 AM on the day before the event
    final notifyDate = DateTime(
      lc.ngayCung.year,
      lc.ngayCung.month,
      lc.ngayCung.day,
      8,
      0,
    ).subtract(const Duration(days: 1));

    if (notifyDate.isAfter(DateTime.now())) {
      await NotificationService.instance.schedule(
        id: lc.id!,
        title: 'Sắp đến lịch lễ cúng',
        body: 'Ngày mai lễ cúng cho gia chủ ${lc.hoTenChu ?? "gia chủ"} (${lc.ghiChu ?? "Khóa lễ"}).',
        scheduledDate: notifyDate,
      );
    }
  }
}
