import 'package:flutter/foundation.dart';

import '../../data/local/database_helper.dart';
import '../../data/models/lich_cung.dart';

class LichCungProvider extends ChangeNotifier {
  final DatabaseHelper _db;

  LichCungProvider({DatabaseHelper? db}) : _db = db ?? DatabaseHelper.instance;

  List<LichCung> _upcomingSchedules = [];
  List<LichCung> _customerSchedules = [];

  List<LichCung> get upcomingSchedules => _upcomingSchedules;
  List<LichCung> get customerSchedules => _customerSchedules;

  /// Nạp các lịch lễ trong vòng 7 ngày tới (từ đầu ngày hôm nay)
  Future<void> loadUpcomingSchedules() async {
    try {
      final now = DateTime.now();
      final startOfToday = DateTime(now.year, now.month, now.day);
      final endOf7Days = DateTime(now.year, now.month, now.day, 23, 59, 59).add(const Duration(days: 6));
      
      _upcomingSchedules = await _db.getUpcomingLichCung(startOfToday, endOf7Days);
      notifyListeners();
    } catch (e) {
      debugPrint('Lỗi khi nạp lịch cúng sắp tới: $e');
    }
  }

  /// Nạp các lịch lễ của một tín chủ cụ thể
  Future<void> loadSchedulesForCustomer(int khachHangId) async {
    try {
      _customerSchedules = await _db.getLichCungByKhachHang(khachHangId);
      notifyListeners();
    } catch (e) {
      debugPrint('Lỗi khi nạp lịch cúng cho khách hàng $khachHangId: $e');
    }
  }

  /// Thêm mới lịch cúng
  Future<void> add(LichCung lc) async {
    await _db.insertLichCung(lc);
    await loadUpcomingSchedules();
    await loadSchedulesForCustomer(lc.khachHangId);
  }

  /// Cập nhật lịch cúng
  Future<void> update(LichCung lc) async {
    await _db.updateLichCung(lc);
    await loadUpcomingSchedules();
    await loadSchedulesForCustomer(lc.khachHangId);
  }

  /// Xóa lịch cúng
  Future<void> delete(int id, int khachHangId) async {
    await _db.deleteLichCung(id);
    await loadUpcomingSchedules();
    await loadSchedulesForCustomer(khachHangId);
  }
}
