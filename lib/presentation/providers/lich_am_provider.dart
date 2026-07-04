import 'package:flutter/foundation.dart';

import '../../core/utils/lunar_calendar.dart';

class LichAmProvider extends ChangeNotifier {
  DateTime _selectedDate = DateTime.now();

  String _selectedNhuCau = 'all';
  int _currentTabIndex = 0;

  String? _prefilledSoTemplateId;
  DateTime? _prefilledDate;
  String? _prefilledVanKhanId;
  int? _prefilledKhachHangId;

  DateTime get selectedDate => _selectedDate;
  String get selectedNhuCau => _selectedNhuCau;
  int get currentTabIndex => _currentTabIndex;

  String? get prefilledSoTemplateId => _prefilledSoTemplateId;
  DateTime? get prefilledDate => _prefilledDate;
  String? get prefilledVanKhanId => _prefilledVanKhanId;
  int? get prefilledKhachHangId => _prefilledKhachHangId;

  LunarInfo get currentLunarInfo {
    try {
      return LunarCalendarUtil.getLunarInfo(_selectedDate);
    } catch (e) {
      debugPrint('LichAmProvider: Error getting lunar info: $e');
      // Return a safe default
      return LunarCalendarUtil.getLunarInfo(DateTime.now());
    }
  }

  String? get leTietToday {
    try {
      final info = currentLunarInfo;
      return LunarCalendarUtil.getLeTietName(info.lunarDay, info.lunarMonth);
    } catch (e) {
      debugPrint('LichAmProvider: Error getting le tiet: $e');
      return null;
    }
  }

  void setDate(DateTime date) {
    _selectedDate = date;
    notifyListeners();
  }

  void setSelectedNhuCau(String key) {
    _selectedNhuCau = key;
    notifyListeners();
  }

  void setTabIndex(int index) {
    _currentTabIndex = index;
    notifyListeners();
  }

  void prefillSo(String templateId, DateTime date) {
    _prefilledSoTemplateId = templateId;
    _prefilledDate = date;
    _prefilledKhachHangId = null;
    _currentTabIndex = 2; // Tab Tạo Sớ
    notifyListeners();
  }

  void prefillSoWithCustomer(String templateId, DateTime date, int khachHangId) {
    _prefilledSoTemplateId = templateId;
    _prefilledDate = date;
    _prefilledKhachHangId = khachHangId;
    _currentTabIndex = 2; // Tab Tạo Sớ
    notifyListeners();
  }

  void clearPrefill() {
    _prefilledSoTemplateId = null;
    _prefilledDate = null;
    _prefilledKhachHangId = null;
  }

  void prefillVanKhan(String vanKhanId) {
    _prefilledVanKhanId = vanKhanId;
    _currentTabIndex = 1; // Tab Văn Khấn
    notifyListeners();
  }

  void clearPrefillVanKhan() {
    _prefilledVanKhanId = null;
  }

  void nextDay() {
    _selectedDate = _selectedDate.add(const Duration(days: 1));
    notifyListeners();
  }

  void previousDay() {
    _selectedDate = _selectedDate.subtract(const Duration(days: 1));
    notifyListeners();
  }

  void nextMonth() {
    _selectedDate = DateTime(_selectedDate.year, _selectedDate.month + 1, 1);
    notifyListeners();
  }

  void previousMonth() {
    _selectedDate = DateTime(_selectedDate.year, _selectedDate.month - 1, 1);
    notifyListeners();
  }

  void today() {
    _selectedDate = DateTime.now();
    notifyListeners();
  }

  /// Trả về 42 ngày (6 tuần) để vẽ lưới lịch tháng (từ Thứ 2 đến Chủ nhật)
  List<DateTime> getDaysInMonthView() {
    try {
      final firstDayOfMonth = DateTime(_selectedDate.year, _selectedDate.month, 1);
      int weekday = firstDayOfMonth.weekday; // Thứ 2 = 1, Chủ nhật = 7
      int daysBefore = weekday - 1; // số ngày bù từ tháng trước
      final start = firstDayOfMonth.subtract(Duration(days: daysBefore));
      return List.generate(42, (index) => start.add(Duration(days: index)));
    } catch (e) {
      debugPrint('LichAmProvider: Error generating month view: $e');
      // Fallback to current month
      final now = DateTime.now();
      final firstDay = DateTime(now.year, now.month, 1);
      final start = firstDay.subtract(Duration(days: firstDay.weekday - 1));
      return List.generate(42, (index) => start.add(Duration(days: index)));
    }
  }
}
