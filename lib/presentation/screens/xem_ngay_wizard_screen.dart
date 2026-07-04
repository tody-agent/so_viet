import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/lunar_calendar.dart';
import '../../data/local/database_helper.dart';
import '../../data/models/khach_hang.dart';
import '../../data/models/lich_cung.dart';
import '../../presentation/providers/lich_am_provider.dart';
import '../../presentation/providers/event_provider.dart';
import '../../core/services/haptic_service.dart';
import '../../core/services/sound_service.dart';
import '../../data/datasources/van_khan_data.dart';
import '../../data/datasources/so_templates_data.dart';

class XemNgayWizardScreen extends StatefulWidget {
  const XemNgayWizardScreen({super.key});

  @override
  State<XemNgayWizardScreen> createState() => _XemNgayWizardScreenState();
}

class _XemNgayWizardScreenState extends State<XemNgayWizardScreen> {
  int _currentStep = 0;
  final int _totalSteps = 5;

  // State Step 1: Chọn Tín Chủ
  List<KhachHang> _customers = [];
  List<KhachHang> _filteredCustomers = [];
  KhachHang? _selectedCustomer;
  final TextEditingController _searchCtrl = TextEditingController();
  bool _isLoadingCustomers = false;

  // State Step 2: Chọn Loại Việc
  NhuCauViec? _selectedNhuCau;

  // State Step 3: Tìm Ngày Tốt
  DateTime _currentMonth = DateTime.now();
  List<DateTime> _monthDays = [];
  DateTime? _selectedDate;
  String? _zodiacAnimal;

  // State Step 4: Chốt Ngày & Thiết lập
  TimeOfDay _selectedTime = const TimeOfDay(hour: 9, minute: 0);
  final TextEditingController _noteCtrl = TextEditingController();
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _loadCustomers();
    _generateMonthDays();
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    _noteCtrl.dispose();
    super.dispose();
  }

  // Tải danh sách gia chủ
  Future<void> _loadCustomers() async {
    setState(() => _isLoadingCustomers = true);
    try {
      final db = DatabaseHelper.instance;
      final list = await db.getAllKhachHang();
      setState(() {
        _customers = list;
        _filteredCustomers = list;
      });
    } catch (_) {}
    setState(() => _isLoadingCustomers = false);
  }

  void _filterCustomers(String query) {
    setState(() {
      _filteredCustomers = _customers.where((kh) {
        final matchesName = kh.hoTenChu.toLowerCase().contains(query.toLowerCase());
        final matchesPhone = kh.soDienThoai != null && kh.soDienThoai!.contains(query);
        return matchesName || matchesPhone;
      }).toList();
    });
  }

  // Sinh danh sách các ngày trong tháng được chọn (30 ngày từ ngày hiện tại hoặc cả tháng)
  void _generateMonthDays() {
    final start = DateTime(_currentMonth.year, _currentMonth.month, 1);
    final daysInMonth = DateUtils.getDaysInMonth(_currentMonth.year, _currentMonth.month);
    final list = <DateTime>[];
    
    // Nếu là tháng hiện tại, chỉ hiện từ hôm nay trở đi để xem ngày tương lai
    final today = DateTime.now();
    final startDay = (_currentMonth.year == today.year && _currentMonth.month == today.month) 
        ? today.day 
        : 1;

    for (int i = startDay; i <= daysInMonth; i++) {
      list.add(DateTime(_currentMonth.year, _currentMonth.month, i));
    }
    setState(() {
      _monthDays = list;
    });
  }

  // Trích xuất Địa Chi (tuổi con giáp) của khách hàng
  void _updateZodiacAnimal(KhachHang? kh) {
    if (kh == null) {
      _zodiacAnimal = null;
      return;
    }
    final fields = [kh.tuoi, kh.namSinhChu, kh.ngaySinhAm, kh.ngaySinhDuong];
    final animals = ['Tý', 'Sửu', 'Dần', 'Mão', 'Thìn', 'Tỵ', 'Ngọ', 'Mùi', 'Thân', 'Dậu', 'Tuất', 'Hợi'];
    
    for (final field in fields) {
      if (field == null || field.isEmpty) continue;
      for (final animal in animals) {
        if (field.toLowerCase().contains(animal.toLowerCase())) {
          setState(() => _zodiacAnimal = animal);
          return;
        }
      }
    }

    // Parse số năm nếu có
    for (final field in fields) {
      if (field == null || field.isEmpty) continue;
      final year = int.tryParse(field.replaceAll(RegExp(r'\D'), ''));
      if (year != null && year > 1900 && year < 2100) {
        final idx = (year - 4) % 12;
        if (idx >= 0 && idx < 12) {
          setState(() => _zodiacAnimal = animals[idx]);
          return;
        }
      }
    }
    setState(() => _zodiacAnimal = null);
  }

  // Đánh giá mức độ tốt xấu của ngày
  String _evaluateDayText(DateTime date) {
    if (_selectedNhuCau == null) return 'Bình thường';
    final isGood = LunarCalendarUtil.isGoodDayFor(date, _selectedNhuCau!.key);
    final info = LunarCalendarUtil.getLunarInfo(date);
    final dayAnimal = info.canChiNgay.split(' ').last;

    if (_zodiacAnimal != null) {
      final isHarmonious = _checkAgeHarmony(_zodiacAnimal!, dayAnimal);
      if (!isHarmonious) return 'Xung khắc (Nên tránh)';
      if (isGood && info.canChiNgay.contains('Hoàng Đạo')) return 'Rất Tốt (Cát lành)';
    }

    return isGood ? 'Tốt (Thuận lợi)' : 'Bình thường';
  }

  Color _evaluateDayColor(DateTime date) {
    final text = _evaluateDayText(date);
    if (text.startsWith('Rất Tốt')) return Colors.green.shade700;
    if (text.startsWith('Tốt')) return Colors.teal;
    if (text.startsWith('Xung khắc')) return Colors.red.shade700;
    return Colors.grey.shade700;
  }

  bool _checkAgeHarmony(String targetAnimal, String dayAnimal) {
    final lucXung = {
      'Tý': 'Ngọ', 'Ngọ': 'Tý',
      'Sửu': 'Mùi', 'Mùi': 'Sửu',
      'Dần': 'Thân', 'Thân': 'Dần',
      'Mão': 'Dậu', 'Dậu': 'Mão',
      'Thìn': 'Tuất', 'Tuất': 'Thìn',
      'Tỵ': 'Hợi', 'Hợi': 'Tỵ',
    };
    return lucXung[targetAnimal] != dayAnimal;
  }

  // Chốt ngày cúng → Auto lưu lịch cúng vào DB
  Future<void> _scheduleCeremony() async {
    if (_selectedCustomer == null || _selectedNhuCau == null || _selectedDate == null) return;

    setState(() => _isSaving = true);
    HapticService.medium();
    
    try {
      final ceremonyDate = DateTime(
        _selectedDate!.year,
        _selectedDate!.month,
        _selectedDate!.day,
        _selectedTime.hour,
        _selectedTime.minute,
      );

      final db = DatabaseHelper.instance;

      // Tìm sớ mẫu và văn khấn mặc định của loại việc
      final templateId = _selectedNhuCau!.soTemplateIds.isNotEmpty ? _selectedNhuCau!.soTemplateIds.first : 'so_001';
      final vanKhanId = _selectedNhuCau!.vanKhanIds.isNotEmpty ? _selectedNhuCau!.vanKhanIds.first : 'vk_001';

      final newLichCung = LichCung(
        khachHangId: _selectedCustomer!.id!,
        hoTenChu: _selectedCustomer!.hoTenChu,
        ngayCung: ceremonyDate,
        diaChi: _selectedCustomer!.diaChi,
        ghiChu: '${_selectedNhuCau!.ten}: ${_noteCtrl.text.trim().isNotEmpty ? _noteCtrl.text.trim() : "Đăng ký qua Xem Ngày"}',
        soTemplateId: templateId,
        vanKhanId: vanKhanId,
      );

      await db.insertLichCung(newLichCung);

      // Refresh providers
      if (mounted) {
        context.read<EventProvider>().loadAllEvents();
      }

      SoundService.playSuccess();
      setState(() {
        _currentStep = 4; // Tới bước kết quả thành công
      });
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Lỗi khi chốt ngày cúng: $e')),
        );
      }
    }
    setState(() => _isSaving = false);
  }

  // Mở dialog thêm nhanh gia chủ mới
  void _showAddCustomerDialog() {
    final formKey = GlobalKey<FormState>();
    String hoTen = '';
    String diaChi = '';
    String soDT = '';
    String namSinh = '';

    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: const Text('Thêm Nhanh Gia Chủ', style: TextStyle(fontWeight: FontWeight.bold)),
          content: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    decoration: const InputDecoration(labelText: 'Họ tên gia chủ *', prefixIcon: Icon(Icons.person)),
                    validator: (v) => (v == null || v.trim().isEmpty) ? 'Vui lòng nhập họ tên' : null,
                    onSaved: (v) => hoTen = v!.trim(),
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    decoration: const InputDecoration(labelText: 'Địa chỉ pháp đàn *', prefixIcon: Icon(Icons.home)),
                    validator: (v) => (v == null || v.trim().isEmpty) ? 'Vui lòng nhập địa chỉ' : null,
                    onSaved: (v) => diaChi = v!.trim(),
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    decoration: const InputDecoration(labelText: 'Số điện thoại', prefixIcon: Icon(Icons.phone)),
                    keyboardType: TextInputType.phone,
                    onSaved: (v) => soDT = v?.trim() ?? '',
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    decoration: const InputDecoration(labelText: 'Năm sinh / Tuổi âm lịch (VD: Bính Tý hoặc 1996)', prefixIcon: Icon(Icons.cake)),
                    onSaved: (v) => namSinh = v?.trim() ?? '',
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Hủy')),
            ElevatedButton(
              onPressed: () async {
                if (formKey.currentState!.validate()) {
                  formKey.currentState!.save();
                  final db = DatabaseHelper.instance;
                  final newKh = KhachHang(
                    hoTenChu: hoTen,
                    diaChi: diaChi,
                    soDienThoai: soDT.isNotEmpty ? soDT : null,
                    namSinhChu: namSinh.isNotEmpty ? namSinh : null,
                    tuoi: namSinh.isNotEmpty ? namSinh : null,
                  );
                  final id = await db.insertKhachHang(newKh);
                  final savedKh = newKh.copyWith(id: id);
                  await _loadCustomers();
                  setState(() {
                    _selectedCustomer = savedKh;
                    _updateZodiacAnimal(savedKh);
                  });
                  if (ctx.mounted) Navigator.pop(ctx);
                }
              },
              child: const Text('Thêm gia chủ'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Trợ lý Xem Ngày tốt', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: Column(
              children: [
                // Thanh tiến trình các bước
                _buildProgressHeader(),
                
                // Nội dung từng bước
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: _buildStepContent(),
                  ),
                ),

                // Phím điều hướng ở chân trang (không hiện ở bước cuối cùng)
                if (_currentStep < 4) _buildNavigationButtons(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProgressHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
      decoration: BoxDecoration(
        color: AppColors.getSurface(context),
        border: Border(bottom: BorderSide(color: AppColors.getSecondary(context).withOpacity(0.2))),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(_totalSteps, (idx) {
          final isDone = idx < _currentStep;
          final isCurrent = idx == _currentStep;
          return Row(
            children: [
              CircleAvatar(
                radius: 14,
                backgroundColor: isDone
                    ? Colors.green
                    : isCurrent
                        ? AppColors.getPrimary(context)
                        : Colors.grey.shade300,
                child: isDone
                    ? const Icon(Icons.check, size: 16, color: Colors.white)
                    : Text(
                        '${idx + 1}',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: isCurrent || isDone ? Colors.white : Colors.grey.shade600,
                        ),
                      ),
              ),
              if (idx < _totalSteps - 1)
                Container(
                  width: MediaQuery.of(context).size.width / (_totalSteps * 2.5),
                  height: 2,
                  color: idx < _currentStep ? Colors.green : Colors.grey.shade300,
                ),
            ],
          );
        }),
      ),
    );
  }

  Widget _buildStepContent() {
    switch (_currentStep) {
      case 0:
        return _buildStep1Customer();
      case 1:
        return _buildStep2NhuCau();
      case 2:
        return _buildStep3FindDates();
      case 3:
        return _buildStep4Finalize();
      case 4:
        return _buildStep5Recommendation();
      default:
        return const SizedBox();
    }
  }

  Widget _buildStep1Customer() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Bước 1: Chọn hoặc thêm gia chủ làm lễ',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _searchCtrl,
                decoration: const InputDecoration(
                  labelText: 'Tìm gia chủ theo tên hoặc SĐT...',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(),
                ),
                onChanged: _filterCustomers,
              ),
            ),
            const SizedBox(width: 8),
            ElevatedButton.icon(
              onPressed: _showAddCustomerDialog,
              icon: const Icon(Icons.add),
              label: const Text('Thêm'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Expanded(
          child: _isLoadingCustomers
              ? const Center(child: CircularProgressIndicator())
              : _filteredCustomers.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.people_outline, size: 64, color: Colors.grey.shade400),
                          const SizedBox(height: 12),
                          const Text('Chưa có gia chủ nào phù hợp.'),
                        ],
                      ),
                    )
                  : ListView.builder(
                      itemCount: _filteredCustomers.length,
                      itemBuilder: (context, index) {
                        final kh = _filteredCustomers[index];
                        final isSelected = _selectedCustomer?.id == kh.id;
                        return Card(
                          elevation: isSelected ? 4 : 1,
                          margin: const EdgeInsets.only(bottom: 8),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                            side: BorderSide(
                              color: isSelected ? AppColors.getPrimary(context) : Colors.transparent,
                              width: 2,
                            ),
                          ),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: isSelected ? AppColors.getPrimary(context) : Colors.grey.shade200,
                              foregroundColor: isSelected ? Colors.white : Colors.grey.shade700,
                              child: const Icon(Icons.person),
                            ),
                            title: Text(kh.hoTenChu, style: const TextStyle(fontWeight: FontWeight.bold)),
                            subtitle: Text('${kh.diaChi}\nSĐT: ${kh.soDienThoai ?? "Chưa có"} • Tuổi: ${kh.tuoi ?? "Chưa có"}'),
                            trailing: isSelected ? const Icon(Icons.check_circle, color: Colors.green) : null,
                            onTap: () {
                              HapticService.light();
                              SoundService.playClick();
                              setState(() {
                                _selectedCustomer = kh;
                                _updateZodiacAnimal(kh);
                              });
                            },
                          ),
                        );
                      },
                    ),
        ),
      ],
    );
  }

  Widget _buildStep2NhuCau() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Bước 2: Chọn công việc cần xem ngày tốt',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        Expanded(
          child: GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 1.1,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemCount: LunarCalendarUtil.nhuCauViecList.length,
            itemBuilder: (context, index) {
              final nhuCau = LunarCalendarUtil.nhuCauViecList[index];
              final isSelected = _selectedNhuCau?.key == nhuCau.key;
              return InkWell(
                onTap: () {
                  HapticService.light();
                  SoundService.playClick();
                  setState(() {
                    _selectedNhuCau = nhuCau;
                  });
                },
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.getPrimary(context).withOpacity(0.08) : AppColors.getSurface(context),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isSelected ? AppColors.getPrimary(context) : AppColors.getSecondary(context).withOpacity(0.3),
                      width: isSelected ? 2 : 1,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(nhuCau.icon, style: const TextStyle(fontSize: 40)),
                      const SizedBox(height: 12),
                      Text(
                        nhuCau.ten,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildStep3FindDates() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Bước 3: Chọn ngày lành tốt nhất',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            // Nút chuyển tháng
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.chevron_left),
                  onPressed: () {
                    setState(() {
                      _currentMonth = DateTime(_currentMonth.year, _currentMonth.month - 1);
                      _generateMonthDays();
                    });
                  },
                ),
                Text(
                  DateFormat('MM/yyyy').format(_currentMonth),
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                IconButton(
                  icon: const Icon(Icons.chevron_right),
                  onPressed: () {
                    setState(() {
                      _currentMonth = DateTime(_currentMonth.year, _currentMonth.month + 1);
                      _generateMonthDays();
                    });
                  },
                ),
              ],
            ),
          ],
        ),
        if (_zodiacAnimal != null)
          Container(
            padding: const EdgeInsets.all(10),
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: AppColors.getSecondary(context).withOpacity(0.15),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                const Icon(Icons.favorite, color: Colors.red, size: 20),
                const SizedBox(width: 8),
                Text(
                  'Đang tự động lọc ngày hợp tuổi ${_zodiacAnimal} của chủ nhà',
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                ),
              ],
            ),
          ),
        Expanded(
          child: ListView.builder(
            itemCount: _monthDays.length,
            itemBuilder: (context, index) {
              final date = _monthDays[index];
              final info = LunarCalendarUtil.getLunarInfo(date);
              final isSelected = _selectedDate?.day == date.day && 
                                 _selectedDate?.month == date.month &&
                                 _selectedDate?.year == date.year;

              final ratingText = _evaluateDayText(date);
              final badgeColor = _evaluateDayColor(date);
              final dateStr = DateFormat('dd/MM').format(date);
              final dayOfWeek = DateFormat('EEEE', 'vi').format(date);

              return Card(
                margin: const EdgeInsets.only(bottom: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(
                    color: isSelected ? AppColors.getPrimary(context) : Colors.transparent,
                    width: 2,
                  ),
                ),
                child: ListTile(
                  leading: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(dateStr, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      Text(dayOfWeek.substring(0, 3), style: TextStyle(fontSize: 11, color: Colors.grey.shade600)),
                    ],
                  ),
                  title: Text(
                    'Âm lịch: ${info.lunarDay}/${info.lunarMonth} (${info.canChiNgay})',
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                  subtitle: Text(
                    '${info.tietKhi.isNotEmpty ? "Tiết khí: ${info.tietKhi} • " : ""}${LunarCalendarUtil.getTrachCatReason(date, _selectedNhuCau!.key)}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 12),
                  ),
                  trailing: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: badgeColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: badgeColor, width: 1.5),
                    ),
                    child: Text(
                      ratingText,
                      style: TextStyle(color: badgeColor, fontWeight: FontWeight.bold, fontSize: 11),
                    ),
                  ),
                  onTap: () {
                    HapticService.light();
                    SoundService.playClick();
                    setState(() {
                      _selectedDate = date;
                    });
                  },
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildStep4Finalize() {
    final dateFormat = DateFormat('EEEE, dd/MM/yyyy', 'vi');
    final lunar = LunarCalendarUtil.getLunarInfo(_selectedDate!);

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Bước 4: Xác nhận và Đặt Lịch Cúng',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          Card(
            color: AppColors.getSurface(context),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(color: AppColors.getSecondary(context).withOpacity(0.3)),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _confirmRow(Icons.person, 'Gia chủ', _selectedCustomer!.hoTenChu),
                  const Divider(),
                  _confirmRow(Icons.work, 'Công việc', _selectedNhuCau!.ten),
                  const Divider(),
                  _confirmRow(
                    Icons.event,
                    'Ngày đã chọn',
                    '${dateFormat.format(_selectedDate!)}\n(Âm lịch: ${lunar.lunarDay}/${lunar.lunarMonth} - ${lunar.canChiNgay})',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Chọn giờ hành lễ cúng kính:',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
          const SizedBox(height: 8),
          InkWell(
            onTap: () async {
              final tod = await showTimePicker(
                context: context,
                initialTime: _selectedTime,
              );
              if (tod != null) {
                setState(() => _selectedTime = tod);
              }
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade400),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.access_time, color: Colors.blue),
                      const SizedBox(width: 12),
                      Text(
                        'Thời gian cúng: ${_selectedTime.format(context)}',
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const Text('Thay đổi', style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Ghi chú bổ sung:',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _noteCtrl,
            maxLines: 3,
            decoration: const InputDecoration(
              hintText: 'Nhập dâng cúng, lễ vật đặc biệt hoặc điều kiêng kỵ...',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _isSaving ? null : _scheduleCeremony,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                backgroundColor: Colors.green.shade700,
                foregroundColor: Colors.white,
              ),
              child: _isSaving
                  ? const CircularProgressIndicator(color: Colors.white)
                  : const Text('Chốt ngày & Đăng ký Lịch Cúng', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _confirmRow(IconData icon, String title, String val) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: AppColors.getPrimary(context), size: 24),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
              const SizedBox(height: 2),
              Text(val, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStep5Recommendation() {
    final nhuCau = _selectedNhuCau!;
    final firstTemplateId = nhuCau.soTemplateIds.isNotEmpty ? nhuCau.soTemplateIds.first : null;
    final firstVanKhanId = nhuCau.vanKhanIds.isNotEmpty ? nhuCau.vanKhanIds.first : null;

    // Tìm sớ mẫu thực tế và văn khấn thực tế
    final template = firstTemplateId != null 
        ? SoTemplatesData.all.firstWhere((t) => t.id == firstTemplateId, orElse: () => SoTemplatesData.all.first)
        : null;
    
    final vanKhan = firstVanKhanId != null
        ? VanKhanData.all.firstWhere((vk) => vk.id == firstVanKhanId, orElse: () => VanKhanData.all.first)
        : null;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.check_circle, color: Colors.green, size: 80),
            const SizedBox(height: 16),
            const Text(
              'Lập Lịch Cúng Thành Công!',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'Lịch cúng đã tự động thêm vào lịch trình của gia chủ ${_selectedCustomer!.hoTenChu}',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey.shade600),
            ),
            const SizedBox(height: 32),
            const Text(
              'Các pháp bảo khuyên dùng tiếp theo:',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 12),
            if (template != null)
              _buildRecommendationCard(
                icon: '📜',
                title: 'Viết sớ ngay',
                desc: 'Soạn và in sớ: ${template.tenSo}',
                onTap: () {
                  context.read<LichAmProvider>().prefillSoWithCustomer(
                    template.id, 
                    _selectedDate!, 
                    _selectedCustomer!.id!,
                  );
                  context.go('/main');
                },
              ),
            const SizedBox(height: 12),
            if (vanKhan != null)
              _buildRecommendationCard(
                icon: '📿',
                title: 'Đọc văn khấn dâng lễ',
                desc: 'Đọc văn khấn: ${vanKhan.tenBai}',
                onTap: () {
                  context.push('/van-khan-detail', extra: vanKhan);
                },
              ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () => context.go('/main'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
              ),
              child: const Text('Về Trang Chủ'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecommendationCard({
    required String icon,
    required String title,
    required String desc,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 2,
      child: ListTile(
        leading: Text(icon, style: const TextStyle(fontSize: 28)),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(desc, maxLines: 1, overflow: TextOverflow.ellipsis),
        trailing: const Icon(Icons.arrow_forward),
        onTap: onTap,
      ),
    );
  }

  Widget _buildNavigationButtons() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.getSurface(context),
        border: Border(top: BorderSide(color: AppColors.getSecondary(context).withOpacity(0.2))),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Nút quay lại
          TextButton(
            onPressed: _currentStep == 0
                ? () => Navigator.pop(context)
                : () {
                    HapticService.light();
                    SoundService.playClick();
                    setState(() => _currentStep--);
                  },
            child: Text(_currentStep == 0 ? 'Hủy' : 'Quay lại'),
          ),
          
          // Nút tiếp tục
          ElevatedButton(
            onPressed: _isNextDisabled()
                ? null
                : () {
                    HapticService.light();
                    SoundService.playClick();
                    setState(() => _currentStep++);
                  },
            child: const Text('Tiếp tục'),
          ),
        ],
      ),
    );
  }

  bool _isNextDisabled() {
    if (_currentStep == 0) return _selectedCustomer == null;
    if (_currentStep == 1) return _selectedNhuCau == null;
    if (_currentStep == 2) return _selectedDate == null;
    return false; // Step 4 has a custom button, Step 5 doesn't need next
  }
}
