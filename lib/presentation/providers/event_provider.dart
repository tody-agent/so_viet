import 'package:flutter/material.dart';

import '../../core/error/app_error_handler.dart';
import '../../core/utils/lunar_calendar.dart';
import '../../data/local/database_helper.dart';
import '../../core/services/notification_service.dart';

/// Loại sự kiện trên Dashboard
enum DashboardEventType {
  lichCung(label: 'Lịch cúng', icon: Icons.event_note, color: Color(0xFFC62828)),
  sinhNhat(label: 'Sinh nhật', icon: Icons.cake, color: Color(0xFFEF6C00)),
  ngayGio(label: 'Ngày giỗ', icon: Icons.local_florist, color: Color(0xFF6A1B9A)),
  leTiet(label: 'Lễ tiết', icon: Icons.festival, color: Color(0xFF2E7D32));

  final String label;
  final IconData icon;
  final Color color;

  const DashboardEventType({
    required this.label,
    required this.icon,
    required this.color,
  });
}

/// Khoảng thời gian lọc sự kiện
enum EventPeriod { today, thisWeek, thisMonth }

/// Sự kiện thống nhất trên Dashboard
class DashboardEvent {
  final String id;
  final DashboardEventType type;
  final String title;
  final String? subtitle;
  final DateTime eventDate;
  final int? khachHangId;
  final String? khachHangName;
  final String? soDienThoai;
  final String? soTemplateId;
  final String? vanKhanId;
  final int daysUntil;
  final String? ghiChu;

  const DashboardEvent({
    required this.id,
    required this.type,
    required this.title,
    this.subtitle,
    required this.eventDate,
    this.khachHangId,
    this.khachHangName,
    this.soDienThoai,
    this.soTemplateId,
    this.vanKhanId,
    required this.daysUntil,
    this.ghiChu,
  });
}

/// Provider tổng hợp sự kiện từ nhiều nguồn:
/// - Lịch cúng (lich_cung table)
/// - Sinh nhật gia chủ (ngaySinhAm từ khach_hang)
/// - Ngày giỗ thành viên (ngayGioAm/thangGioAm từ thanh_vien, conSong == false)
class EventProvider extends ChangeNotifier {
  final DatabaseHelper _db;

  EventProvider({DatabaseHelper? db}) : _db = db ?? DatabaseHelper.instance;

  List<DashboardEvent> _allEvents = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<DashboardEvent> get allEvents => _allEvents;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  /// Sự kiện hôm nay
  List<DashboardEvent> get todayEvents =>
      _allEvents.where((e) => e.daysUntil == 0).toList();

  /// Sự kiện trong tuần (1-7 ngày tới)
  List<DashboardEvent> get weekEvents =>
      _allEvents.where((e) => e.daysUntil > 0 && e.daysUntil <= 7).toList();

  /// Sự kiện trong tháng (8-30 ngày tới)
  List<DashboardEvent> get monthEvents =>
      _allEvents.where((e) => e.daysUntil > 7 && e.daysUntil <= 30).toList();

  /// Tổng số sự kiện
  int get totalCount => _allEvents.length;

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  /// Nạp tất cả sự kiện từ các nguồn trong vòng 30 ngày tới
  Future<void> loadAllEvents() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final events = <DashboardEvent>[];
      final now = DateTime.now();
      final startOfToday = DateTime(now.year, now.month, now.day);
      final endOf30Days = DateTime(now.year, now.month, now.day, 23, 59, 59)
          .add(const Duration(days: 29));

      // 1. Lịch cúng từ DB
      final lichCungList = await _db.getUpcomingLichCung(startOfToday, endOf30Days);
      for (final lc in lichCungList) {
        final daysUntil = lc.ngayCung.difference(startOfToday).inDays;
        events.add(DashboardEvent(
          id: 'lich_cung_${lc.id}',
          type: DashboardEventType.lichCung,
          title: lc.hoTenChu ?? 'Khóa lễ',
          subtitle: lc.diaChi,
          eventDate: lc.ngayCung,
          khachHangId: lc.khachHangId,
          khachHangName: lc.hoTenChu,
          soTemplateId: lc.soTemplateId,
          vanKhanId: lc.vanKhanId,
          daysUntil: daysUntil < 0 ? 0 : daysUntil,
          ghiChu: lc.ghiChu,
        ));
      }

      // 2. Sinh nhật & ngày giỗ từ Khách hàng
      final khachHangList = await _db.getAllKhachHang();

      // Pre-compute lunar info cho 30 ngày tới
      final lunarDays = <DateTime, LunarInfo>{};
      for (int i = 0; i <= 30; i++) {
        final day = startOfToday.add(Duration(days: i));
        lunarDays[day] = LunarCalendarUtil.getLunarInfo(day);
      }

      for (final kh in khachHangList) {
        // 2a. Sinh nhật gia chủ (âm lịch)
        if (kh.ngaySinhAm != null && kh.ngaySinhAm!.isNotEmpty) {
          try {
            final parts = kh.ngaySinhAm!.split('-');
            if (parts.length >= 3) {
              final birthLunarMonth = int.parse(parts[1]);
              final birthLunarDay = int.parse(parts[2]);

              // Tìm ngày dương lịch tương ứng trong 30 ngày tới
              for (final entry in lunarDays.entries) {
                if (entry.value.lunarDay == birthLunarDay &&
                    entry.value.lunarMonth == birthLunarMonth) {
                  final daysUntil = entry.key.difference(startOfToday).inDays;
                  events.add(DashboardEvent(
                    id: 'sinhnhat_${kh.id}',
                    type: DashboardEventType.sinhNhat,
                    title: 'Sinh nhật ${kh.hoTenChu}',
                    subtitle: 'Ngày ${birthLunarDay}/${birthLunarMonth} âm lịch',
                    eventDate: entry.key,
                    khachHangId: kh.id,
                    khachHangName: kh.hoTenChu,
                    soDienThoai: kh.soDienThoai,
                    daysUntil: daysUntil < 0 ? 0 : daysUntil,
                  ));
                  break; // Chỉ lấy lần xuất hiện đầu tiên
                }
              }
            }
          } catch (_) {
            // Bỏ qua nếu parse lỗi
          }
        }

        // 2b. Ngày giỗ thành viên đã khuất
        if (kh.id != null) {
          try {
            final thanhViens = await _db.getThanhVienByKhachHang(kh.id!);
            for (final tv in thanhViens) {
              if (!tv.conSong &&
                  tv.ngayGioAm != null &&
                  tv.thangGioAm != null) {
                // Tìm ngày dương lịch tương ứng trong 30 ngày tới
                for (final entry in lunarDays.entries) {
                  if (entry.value.lunarDay == tv.ngayGioAm &&
                      entry.value.lunarMonth == tv.thangGioAm) {
                    final daysUntil = entry.key.difference(startOfToday).inDays;
                    events.add(DashboardEvent(
                      id: 'ngaygio_${kh.id}_${tv.id}',
                      type: DashboardEventType.ngayGio,
                      title: 'Giỗ ${tv.quanHe} ${tv.hoTen}',
                      subtitle: 'Gia chủ: ${kh.hoTenChu}',
                      eventDate: entry.key,
                      khachHangId: kh.id,
                      khachHangName: kh.hoTenChu,
                      soDienThoai: kh.soDienThoai,
                      daysUntil: daysUntil < 0 ? 0 : daysUntil,
                    ));
                    break;
                  }
                }
              }
            }
          } catch (_) {
            // Bỏ qua nếu không load được thành viên
          }
        }
      }

      // 3. Lễ tiết (Built-in festivals)
      for (final entry in lunarDays.entries) {
        final solarDate = entry.key;
        final lunar = entry.value;

        String? leTietTitle;
        String? leTietDesc;
        String? soTemplateId;
        String? vanKhanId;

        // Kiểm tra các lễ tiết âm lịch chính
        if (lunar.lunarDay == 1 && lunar.lunarMonth == 1) {
          leTietTitle = 'Tết Nguyên Đán';
          leTietDesc = 'Mùng 1 tháng Giêng đầu năm';
          soTemplateId = 'so_025';
        } else if (lunar.lunarDay == 15 && lunar.lunarMonth == 1) {
          leTietTitle = 'Tết Thượng Nguyên';
          leTietDesc = 'Rằm tháng Giêng';
          soTemplateId = 'so_024';
        } else if (lunar.lunarDay == 3 && lunar.lunarMonth == 3) {
          leTietTitle = 'Tết Hàn Thực';
          leTietDesc = 'Mùng 3 tháng 3 âm lịch';
        } else if (lunar.lunarDay == 5 && lunar.lunarMonth == 5) {
          leTietTitle = 'Tết Đoan Ngọ';
          leTietDesc = 'Mùng 5 tháng 5 âm lịch';
        } else if (lunar.lunarDay == 15 && lunar.lunarMonth == 7) {
          leTietTitle = 'Lễ Vu Lan';
          leTietDesc = 'Rằm tháng Bảy xá tội vong nhân';
          soTemplateId = 'so_010';
        } else if (lunar.lunarDay == 15 && lunar.lunarMonth == 8) {
          leTietTitle = 'Tết Trung Thu';
          leTietDesc = 'Rằm tháng Tám';
        } else if (lunar.lunarDay == 23 && lunar.lunarMonth == 12) {
          leTietTitle = 'Lễ Cúng Ông Công Ông Táo';
          leTietDesc = '23 tháng Chạp tiễn Táo';
          soTemplateId = 'so_012';
        } else {
          // Kiểm tra xem có phải ngày cuối năm âm lịch không (29 hoặc 30 tháng Chạp)
          final nextDay = solarDate.add(const Duration(days: 1));
          final nextLunar = LunarCalendarUtil.getLunarInfo(nextDay);
          if (nextLunar.lunarDay == 1 && nextLunar.lunarMonth == 1) {
            leTietTitle = 'Lễ Tất Niên & Giao Thừa';
            leTietDesc = 'Ngày cuối cùng năm cũ';
            soTemplateId = 'so_025';
          }
        }

        // Nếu không phải lễ hội lớn, tự động thêm ngày Mùng Một & Rằm hàng tháng
        if (leTietTitle == null) {
          if (lunar.lunarDay == 1) {
            leTietTitle = 'Ngày Mùng Một';
            leTietDesc = 'Mùng 1 tháng ${lunar.lunarMonth} âm lịch';
          } else if (lunar.lunarDay == 15) {
            leTietTitle = 'Ngày Rằm';
            leTietDesc = 'Rằm tháng ${lunar.lunarMonth} âm lịch';
          }
        }

        if (leTietTitle != null) {
          final daysUntil = solarDate.difference(startOfToday).inDays;
          events.add(DashboardEvent(
            id: 'letiet_${solarDate.year}_${lunar.lunarMonth}_${lunar.lunarDay}_${leTietTitle.hashCode}',
            type: DashboardEventType.leTiet,
            title: leTietTitle,
            subtitle: leTietDesc,
            eventDate: solarDate,
            daysUntil: daysUntil < 0 ? 0 : daysUntil,
            soTemplateId: soTemplateId,
            vanKhanId: vanKhanId,
          ));
        }
      }

      // Sắp xếp theo ngày
      events.sort((a, b) => a.eventDate.compareTo(b.eventDate));
      _allEvents = events;
      await _scheduleAutomatedReminders();
    } catch (e, stack) {
      _errorMessage = 'Không thể tải sự kiện';
      AppErrorHandler.instance.reportError(
        e,
        stackTrace: stack,
        source: 'EventProvider.loadAllEvents',
      );
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> _scheduleAutomatedReminders() async {
    final ns = NotificationService.instance;
    
    for (final event in _allEvents) {
      if (event.type == DashboardEventType.sinhNhat && event.khachHangId != null) {
        final id7 = event.khachHangId! * 1000 + 7;
        final id1 = event.khachHangId! * 1000 + 1;

        await ns.cancel(id7);
        await ns.cancel(id1);

        final date7 = DateTime(event.eventDate.year, event.eventDate.month, event.eventDate.day, 8, 0)
            .subtract(const Duration(days: 7));
        if (date7.isAfter(DateTime.now())) {
          await ns.schedule(
            id: id7,
            title: 'Sắp tới sinh nhật âm lịch',
            body: '7 ngày nữa là sinh nhật gia chủ ${event.khachHangName} (${event.subtitle}).',
            scheduledDate: date7,
          );
        }

        final date1 = DateTime(event.eventDate.year, event.eventDate.month, event.eventDate.day, 8, 0)
            .subtract(const Duration(days: 1));
        if (date1.isAfter(DateTime.now())) {
          await ns.schedule(
            id: id1,
            title: 'Ngày mai sinh nhật gia chủ',
            body: 'Ngày mai sinh nhật gia chủ ${event.khachHangName} (${event.subtitle}). Thầy nhắn tin hỏi thăm nhé.',
            scheduledDate: date1,
          );
        }
      } else if (event.type == DashboardEventType.ngayGio && event.khachHangId != null) {
        final baseId = event.id.hashCode;
        final id7 = baseId + 7;
        final id1 = baseId + 1;

        await ns.cancel(id7);
        await ns.cancel(id1);

        final date7 = DateTime(event.eventDate.year, event.eventDate.month, event.eventDate.day, 8, 0)
            .subtract(const Duration(days: 7));
        if (date7.isAfter(DateTime.now())) {
          await ns.schedule(
            id: id7,
            title: 'Sắp tới ngày kỵ nhật (ngày giỗ)',
            body: '7 ngày nữa là giỗ ${event.title} (${event.subtitle}).',
            scheduledDate: date7,
          );
        }

        final date1 = DateTime(event.eventDate.year, event.eventDate.month, event.eventDate.day, 8, 0)
            .subtract(const Duration(days: 1));
        if (date1.isAfter(DateTime.now())) {
          await ns.schedule(
            id: id1,
            title: 'Ngày mai kỵ nhật (ngày giỗ)',
            body: 'Ngày mai giỗ ${event.title} (${event.subtitle}). Thầy nhắn tin chia sẻ hoặc chuẩn bị lễ cúng.',
            scheduledDate: date1,
          );
        }
      }
    }
  }
}
