import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/utils/lunar_calendar.dart';
import '../../data/models/khach_hang.dart';
import '../../l10n/app_localizations.dart';

/// Kết quả trả về từ BirthDatePickerWidget
class BirthDateResult {
  final String? ngaySinhDuong; // YYYY-MM-DD
  final String? ngaySinhAm;   // YYYY-MM-DD (lunar)
  final String? gioSinhAm;
  final String? tuoiCanChi;   // e.g. "Quý Hợi"
  final String? namSinh;      // năm dương lịch dạng String

  BirthDateResult({
    this.ngaySinhDuong,
    this.ngaySinhAm,
    this.gioSinhAm,
    this.tuoiCanChi,
    this.namSinh,
  });
}

/// Widget nhập ngày sinh hỗ trợ 2 chế độ Dương lịch / Âm lịch.
/// Tự động chuyển đổi qua lại giữa 2 hệ lịch.
/// Tối giản, chữ to, dễ dùng cho người lớn tuổi.
class BirthDatePickerWidget extends StatefulWidget {
  final String? initialNgaySinhDuong;
  final String? initialNgaySinhAm;
  final String? initialGioSinhAm;
  final ValueChanged<BirthDateResult> onChanged;

  const BirthDatePickerWidget({
    super.key,
    this.initialNgaySinhDuong,
    this.initialNgaySinhAm,
    this.initialGioSinhAm,
    required this.onChanged,
  });

  @override
  State<BirthDatePickerWidget> createState() => _BirthDatePickerWidgetState();
}

class _BirthDatePickerWidgetState extends State<BirthDatePickerWidget> {
  bool _isSolarMode = true; // true = Dương lịch, false = Âm lịch
  bool _isLeapMonth = false;

  late TextEditingController _dayCtrl;
  late TextEditingController _monthCtrl;
  late TextEditingController _yearCtrl;

  late FocusNode _dayFocusNode;
  late FocusNode _monthFocusNode;
  late FocusNode _yearFocusNode;

  String? _dayError;
  String? _monthError;

  String? _gioSinhAm;
  String? _convertedInfo; // hiển thị kết quả chuyển đổi
  String? _tuoiCanChi;

  // Stored results
  String? _ngaySinhDuong;
  String? _ngaySinhAm;

  @override
  void initState() {
    super.initState();
    _dayFocusNode = FocusNode();
    _monthFocusNode = FocusNode();
    _yearFocusNode = FocusNode();
    _gioSinhAm = widget.initialGioSinhAm;

    // Pre-fill from initial values
    if (widget.initialNgaySinhDuong != null && widget.initialNgaySinhDuong!.isNotEmpty) {
      final parts = widget.initialNgaySinhDuong!.split('-');
      if (parts.length == 3) {
        _dayCtrl = TextEditingController(text: '${int.tryParse(parts[2]) ?? ''}');
        _monthCtrl = TextEditingController(text: '${int.tryParse(parts[1]) ?? ''}');
        _yearCtrl = TextEditingController(text: parts[0]);
        _isSolarMode = true;
        _ngaySinhDuong = widget.initialNgaySinhDuong;
        _ngaySinhAm = widget.initialNgaySinhAm;
        // Calculate can chi
        final year = int.tryParse(parts[0]);
        if (year != null) {
          _tuoiCanChi = LunarCalendarUtil.getCanChiYear(year);
        }
      } else {
        _dayCtrl = TextEditingController();
        _monthCtrl = TextEditingController();
        _yearCtrl = TextEditingController();
      }
    } else {
      _dayCtrl = TextEditingController();
      _monthCtrl = TextEditingController();
      _yearCtrl = TextEditingController();
    }
  }

  @override
  void dispose() {
    _dayFocusNode.dispose();
    _monthFocusNode.dispose();
    _yearFocusNode.dispose();
    _dayCtrl.dispose();
    _monthCtrl.dispose();
    _yearCtrl.dispose();
    super.dispose();
  }

  void _onDateChanged() {
    final l10n = AppLocalizations.of(context)!;
    final isVi = l10n.localeName == 'vi';

    final dayStr = _dayCtrl.text.trim();
    final monthStr = _monthCtrl.text.trim();
    final yearStr = _yearCtrl.text.trim();

    final day = int.tryParse(dayStr);
    final month = int.tryParse(monthStr);
    final year = int.tryParse(yearStr);

    setState(() {
      if (dayStr.isNotEmpty && day != null && (day < 1 || day > 31)) {
        _dayError = isVi ? 'Ngày không hợp lệ (1-31)' : 'Invalid day (1-31)';
      } else {
        _dayError = null;
      }

      if (monthStr.isNotEmpty && month != null && (month < 1 || month > 12)) {
        _monthError = isVi ? 'Tháng không hợp lệ (1-12)' : 'Invalid month (1-12)';
      } else {
        _monthError = null;
      }
    });

    if (day == null || month == null || year == null || year < 1900 || year > 2100 || _dayError != null || _monthError != null) {
      // Incomplete or invalid input — still notify with partial data
      if (year != null && year >= 1900 && year <= 2100) {
        _tuoiCanChi = LunarCalendarUtil.getCanChiYear(year);
      }
      setState(() => _convertedInfo = null);
      _notifyResult();
      return;
    }

    if (_isSolarMode) {
      // Solar → Lunar
      final lunarInfo = LunarCalendarUtil.solarToLunarDateString(year, month, day);
      if (lunarInfo != null) {
        final lunarMonth = lunarInfo.isLeapMonth ? -lunarInfo.lunarMonth : lunarInfo.lunarMonth;
        _ngaySinhDuong = '$year-${month.toString().padLeft(2, '0')}-${day.toString().padLeft(2, '0')}';
        _ngaySinhAm = '${lunarInfo.lunarYear}-${lunarMonth.toString().padLeft(2, '0')}-${lunarInfo.lunarDay.toString().padLeft(2, '0')}';
        _tuoiCanChi = LunarCalendarUtil.getCanChiYear(year);
        setState(() {
          _convertedInfo = (isVi ? 'Âm lịch: ' : 'Lunar date: ') +
              '${lunarInfo.lunarDay}/${lunarInfo.isLeapMonth ? "${-lunarInfo.lunarMonth} (nhuận)" : lunarInfo.lunarMonth}/${lunarInfo.lunarYear}' +
              (isVi ? '\nTuổi: ' : '\nAge/Sign: ') + '$_tuoiCanChi';
        });
      } else {
        setState(() => _convertedInfo = isVi ? 'Không chuyển đổi được' : 'Conversion failed');
      }
    } else {
      // Lunar → Solar
      final solarDate = LunarCalendarUtil.lunarToSolarDate(year, month, day, isLeapMonth: _isLeapMonth);
      if (solarDate != null) {
        _ngaySinhDuong = '${solarDate.year}-${solarDate.month.toString().padLeft(2, '0')}-${solarDate.day.toString().padLeft(2, '0')}';
        final lunarMonth = _isLeapMonth ? -month : month;
        _ngaySinhAm = '$year-${lunarMonth.toString().padLeft(2, '0')}-${day.toString().padLeft(2, '0')}';
        _tuoiCanChi = LunarCalendarUtil.getCanChiYear(year);
        setState(() {
          _convertedInfo = (isVi ? 'Dương lịch: ' : 'Solar date: ') +
              '${solarDate.day}/${solarDate.month}/${solarDate.year}' +
              (isVi ? '\nTuổi: ' : '\nAge/Sign: ') + '$_tuoiCanChi';
        });
      } else {
        setState(() => _convertedInfo = isVi ? 'Không chuyển đổi được' : 'Conversion failed');
      }
    }
    _notifyResult();
  }

  void _notifyResult() {
    widget.onChanged(BirthDateResult(
      ngaySinhDuong: _ngaySinhDuong,
      ngaySinhAm: _ngaySinhAm,
      gioSinhAm: _gioSinhAm,
      tuoiCanChi: _tuoiCanChi,
      namSinh: _yearCtrl.text.trim().isEmpty ? null : _yearCtrl.text.trim(),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isVi = l10n.localeName == 'vi';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Toggle Dương lịch / Âm lịch
        Container(
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            borderRadius: BorderRadius.circular(10),
          ),
          padding: const EdgeInsets.all(4),
          child: Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    if (!_isSolarMode) {
                      setState(() => _isSolarMode = true);
                      _dayCtrl.clear();
                      _monthCtrl.clear();
                      _yearCtrl.clear();
                      _convertedInfo = null;
                    }
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: _isSolarMode ? const Color(0xFF8B0000) : Colors.transparent,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: Text(
                        isVi ? 'Dương lịch' : 'Solar calendar',
                        style: TextStyle(
                          color: _isSolarMode ? Colors.white : Colors.black87,
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    if (_isSolarMode) {
                      setState(() => _isSolarMode = false);
                      _dayCtrl.clear();
                      _monthCtrl.clear();
                      _yearCtrl.clear();
                      _convertedInfo = null;
                    }
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: !_isSolarMode ? const Color(0xFF8B0000) : Colors.transparent,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: Text(
                        isVi ? 'Âm lịch' : 'Lunar calendar',
                        style: TextStyle(
                          color: !_isSolarMode ? Colors.white : Colors.black87,
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),

        // Date inputs: Day / Month / Year
        Row(
          children: [
            Expanded(
              flex: 2,
              child: TextField(
                key: const Key('birth_day_input'),
                controller: _dayCtrl,
                focusNode: _dayFocusNode,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(2)],
                decoration: InputDecoration(
                  labelText: isVi ? 'Ngày' : 'Day',
                  hintText: _isSolarMode ? 'DD' : 'DD',
                  errorText: _dayError,
                ),
                style: const TextStyle(fontSize: 18),
                onChanged: (v) {
                  if (v.length == 2 && _dayError == null) {
                    _monthFocusNode.requestFocus();
                  }
                  _onDateChanged();
                },
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              flex: 2,
              child: TextField(
                key: const Key('birth_month_input'),
                controller: _monthCtrl,
                focusNode: _monthFocusNode,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(2)],
                decoration: InputDecoration(
                  labelText: isVi ? 'Tháng' : 'Month',
                  hintText: _isSolarMode ? 'MM' : 'MM',
                  errorText: _monthError,
                ),
                style: const TextStyle(fontSize: 18),
                onChanged: (v) {
                  if (v.length == 2 && _monthError == null) {
                    _yearFocusNode.requestFocus();
                  }
                  _onDateChanged();
                },
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              flex: 3,
              child: TextField(
                key: const Key('birth_year_input'),
                controller: _yearCtrl,
                focusNode: _yearFocusNode,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(4)],
                decoration: InputDecoration(
                  labelText: isVi ? 'Năm' : 'Year',
                  hintText: 'YYYY',
                ),
                style: const TextStyle(fontSize: 18),
                onChanged: (_) => _onDateChanged(),
              ),
            ),
          ],
        ),

        // Leap month switch (only in Lunar mode)
        if (!_isSolarMode) ...[
          const SizedBox(height: 8),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(isVi ? 'Tháng nhuận' : 'Leap month', style: const TextStyle(fontSize: 15)),
            value: _isLeapMonth,
            onChanged: (v) {
              setState(() => _isLeapMonth = v);
              _onDateChanged();
            },
          ),
        ],

        // Converted result display
        if (_convertedInfo != null) ...[
          const SizedBox(height: 10),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFE8F5E9),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: const Color(0xFF4CAF50).withValues(alpha: 0.3)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('🔄 ', style: TextStyle(fontSize: 18)),
                Expanded(
                  child: Text(
                    _convertedInfo!,
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500, height: 1.4),
                  ),
                ),
              ],
            ),
          ),
        ],

        // Giờ sinh dropdown
        const SizedBox(height: 14),
        Text(isVi ? 'Giờ sinh (tùy chọn)' : 'Birth hour (optional)', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
        const SizedBox(height: 6),
        DropdownButtonFormField<String>(
          value: _gioSinhAm,
          isExpanded: true,
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.access_time),
            hintText: isVi ? 'Chọn giờ sinh' : 'Select birth hour',
          ),
          items: [
            DropdownMenuItem<String>(
              value: null,
              child: Text(isVi ? 'Không biết giờ sinh' : 'Unknown birth hour'),
            ),
            ...GioSinhAm.danhSach.map(
              (g) => DropdownMenuItem<String>(
                value: g,
                child: Text(g, style: const TextStyle(fontSize: 16)),
              ),
            ),
          ],
          onChanged: (v) {
            setState(() => _gioSinhAm = v);
            _notifyResult();
          },
        ),
      ],
    );
  }
}
