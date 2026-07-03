import 'package:flutter/material.dart';
import 'package:flutter_contacts/flutter_contacts.dart' as fc;
import 'package:provider/provider.dart';

import '../../../core/services/contact_service.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/khach_hang.dart';
import '../../providers/khach_hang_provider.dart';
import '../../widgets/birth_date_picker_widget.dart';
import '../../providers/settings_provider.dart';

Future<ThanhVienGiaDinh?> showThanhVienBottomSheet(BuildContext context, {
  required int khachHangId, ThanhVienGiaDinh? existing,
}) {
  return showModalBottomSheet<ThanhVienGiaDinh>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (dctx) => _ThanhVienBottomSheet(khachHangId: khachHangId, existing: existing),
  );
}

class _ThanhVienBottomSheet extends StatefulWidget {
  final int khachHangId;
  final ThanhVienGiaDinh? existing;
  const _ThanhVienBottomSheet({required this.khachHangId, this.existing});
  @override
  State<_ThanhVienBottomSheet> createState() => _ThanhVienBottomSheetState();
}

class _ThanhVienBottomSheetState extends State<_ThanhVienBottomSheet> {
  TextEditingController? _autocompleteHoTenCtrl;
  TextEditingController get _hoTenCtrl => _autocompleteHoTenCtrl ?? _dummyHoTenCtrl;
  late final TextEditingController _dummyHoTenCtrl;

  final _namSinhCtrl = TextEditingController();
  final _tuoiCtrl = TextEditingController();
  late String _quanHe;
  bool _conSong = true;
  int? _ngayGio;
  int? _thangGio;

  String? _ngaySinhDuong;
  String? _ngaySinhAm;
  String? _gioSinhAm;

  // Thông tin tâm linh & bán khoán thành viên
  bool _dungTenTamLinh = false;
  final _hoTenTamLinhCtrl = TextEditingController();
  bool _isBanKhoan = false;
  String _loaiBanKhoan = 'Đức Ông';
  String _quanHeBanKhoan = 'Mại tử';
  final _noiBanKhoanCtrl = TextEditingController();
  final _phapDanhBanKhoanCtrl = TextEditingController();
  final _ghiChuBanKhoanCtrl = TextEditingController();

  bool _isSpiritualExpanded = false;

  @override
  void initState() {
    super.initState();
    _dummyHoTenCtrl = TextEditingController();

    final e = widget.existing;
    if (e != null) {
      _dummyHoTenCtrl.text = e.hoTen;
      _namSinhCtrl.text = e.namSinh ?? '';
      _tuoiCtrl.text = e.tuoi ?? '';
      _quanHe = e.quanHe;
      _conSong = e.conSong;
      _ngayGio = e.ngayGioAm;
      _thangGio = e.thangGioAm;
      _ngaySinhDuong = e.ngaySinhDuong;
      _ngaySinhAm = e.ngaySinhAm;
      _gioSinhAm = e.gioSinhAm;

      // Tâm linh
      _dungTenTamLinh = e.dungTenTamLinh;
      _hoTenTamLinhCtrl.text = e.hoTenTamLinh ?? '';
      _isBanKhoan = e.isBanKhoan;
      _loaiBanKhoan = e.loaiBanKhoan ?? 'Đức Ông';
      _quanHeBanKhoan = e.quanHeBanKhoan ?? 'Mại tử';
      _noiBanKhoanCtrl.text = e.noiBanKhoan ?? '';
      _phapDanhBanKhoanCtrl.text = e.phapDanhBanKhoan ?? '';
      _ghiChuBanKhoanCtrl.text = e.ghiChuBanKhoan ?? '';

      _isSpiritualExpanded = e.dungTenTamLinh || e.isBanKhoan;
    } else {
      _quanHe = QuanHeGiaDinh.conSong.first;
    }
  }

  void _onHoTenChanged() {
    setState(() {});
  }

  @override
  void dispose() {
    _autocompleteHoTenCtrl?.removeListener(_onHoTenChanged);
    _dummyHoTenCtrl.dispose();
    _namSinhCtrl.dispose();
    _tuoiCtrl.dispose();
    _hoTenTamLinhCtrl.dispose();
    _noiBanKhoanCtrl.dispose();
    _phapDanhBanKhoanCtrl.dispose();
    _ghiChuBanKhoanCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.9,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        children: [
          // Header cố định
          Container(
            decoration: const BoxDecoration(
              color: AppColors.primaryDark,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Text(
                      widget.existing == null ? '➕ ' : '✏️ ',
                      style: const TextStyle(fontSize: 18),
                    ),
                    Text(
                      widget.existing == null ? 'Thêm thành viên' : 'Sửa thành viên',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                IconButton(
                  icon: const Icon(Icons.close, color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
          ),
          
          // Body cuộn được
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Status toggle
                  Container(
                    decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(10)),
                    padding: const EdgeInsets.all(4),
                    child: Row(
                      children: [
                        Expanded(
                          child: InkWell(
                            onTap: () => setState(() {
                              _conSong = true;
                              _quanHe = QuanHeGiaDinh.conSong.first;
                            }),
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              decoration: BoxDecoration(
                                color: _conSong ? Colors.green.shade500 : Colors.transparent,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Center(
                                child: Text(
                                  '👤 Còn sống',
                                  style: TextStyle(
                                    color: _conSong ? Colors.white : Colors.black87,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: InkWell(
                            onTap: () => setState(() {
                              _conSong = false;
                              _quanHe = QuanHeGiaDinh.daKhuat.first;
                            }),
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              decoration: BoxDecoration(
                                color: !_conSong ? Colors.brown.shade400 : Colors.transparent,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Center(
                                child: Text(
                                  '🕊️ Đã khuất',
                                  style: TextStyle(
                                    color: !_conSong ? Colors.white : Colors.black87,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  // Họ tên
                  Autocomplete<fc.Contact>(
                    initialValue: TextEditingValue(text: widget.existing?.hoTen ?? ''),
                    optionsBuilder: (TextEditingValue textEditingValue) async {
                      return await ContactService.searchContacts(textEditingValue.text);
                    },
                    displayStringForOption: (fc.Contact option) => option.displayName,
                    onSelected: (fc.Contact selection) {
                      setState(() {
                        _hoTenCtrl.text = selection.displayName;
                      });
                      _guessRelationAndStatus(selection.displayName);
                    },
                    fieldViewBuilder: (context, controller, focusNode, onFieldSubmitted) {
                      if (_autocompleteHoTenCtrl != controller) {
                        _autocompleteHoTenCtrl?.removeListener(_onHoTenChanged);
                        _autocompleteHoTenCtrl = controller;
                        _autocompleteHoTenCtrl!.addListener(_onHoTenChanged);
                      }
                      return TextFormField(
                        controller: controller,
                        focusNode: focusNode,
                        decoration: InputDecoration(
                          labelText: 'Họ tên *',
                          prefixIcon: const Icon(Icons.person),
                          suffixIcon: Tooltip(
                            message: 'Chọn từ danh bạ',
                            child: IconButton(
                              icon: const Icon(Icons.contact_phone_rounded, color: AppColors.primary),
                              onPressed: _pickContact,
                            ),
                          ),
                        ),
                      );
                    },
                    optionsViewBuilder: (context, onSelected, options) {
                      return _buildOptionsView(context, onSelected, options);
                    },
                  ),
                  const SizedBox(height: 12),
                  
                  // Quan hệ
                  DropdownButtonFormField<String>(
                    value: _quanHe,
                    isExpanded: true,
                    decoration: const InputDecoration(labelText: 'Quan hệ', prefixIcon: Icon(Icons.family_restroom)),
                    items: (_conSong ? QuanHeGiaDinh.conSong : QuanHeGiaDinh.daKhuat)
                        .map((q) => DropdownMenuItem(value: q, child: Text(q)))
                        .toList(),
                    onChanged: (v) => setState(() => _quanHe = v!),
                  ),
                  const SizedBox(height: 12),
                  
                  // Ngày sinh picker
                  BirthDatePickerWidget(
                    initialNgaySinhDuong: _ngaySinhDuong,
                    initialNgaySinhAm: _ngaySinhAm,
                    initialGioSinhAm: _gioSinhAm,
                    onChanged: (result) {
                      _ngaySinhDuong = result.ngaySinhDuong;
                      _ngaySinhAm = result.ngaySinhAm;
                      _gioSinhAm = result.gioSinhAm;
                      _namSinhCtrl.text = result.namSinh ?? '';
                      _tuoiCtrl.text = result.tuoiCanChi ?? '';
                    },
                  ),
                  
                  // Ngày giỗ nếu đã khuất, ngược lại hiển thị thông tin tâm linh dưới dạng ExpansionTile
                  if (!_conSong) ...[
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            decoration: const InputDecoration(labelText: 'Ngày giỗ (âm)'),
                            keyboardType: TextInputType.number,
                            controller: TextEditingController(text: _ngayGio?.toString() ?? ''),
                            onChanged: (v) => _ngayGio = int.tryParse(v),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextField(
                            decoration: const InputDecoration(labelText: 'Tháng giỗ (âm)'),
                            keyboardType: TextInputType.number,
                            controller: TextEditingController(text: _thangGio?.toString() ?? ''),
                            onChanged: (v) => _thangGio = int.tryParse(v),
                          ),
                        ),
                      ],
                    ),
                  ] else ...[
                    const SizedBox(height: 16),
                    Theme(
                      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                      child: ExpansionTile(
                        title: const Text(
                          'Thông tin tâm linh & Bán khoán',
                          style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.primaryDark),
                        ),
                        initiallyExpanded: _isSpiritualExpanded,
                        childrenPadding: const EdgeInsets.only(top: 8),
                        children: [
                          // Sử dụng họ tên tâm linh
                          CheckboxListTile(
                            title: const Text('Dùng tên tâm linh trong sớ'),
                            value: _dungTenTamLinh,
                            activeColor: AppColors.primary,
                            onChanged: (v) => setState(() => _dungTenTamLinh = v ?? false),
                            contentPadding: EdgeInsets.zero,
                          ),
                          if (_dungTenTamLinh) ...[
                            TextField(
                              controller: _hoTenTamLinhCtrl,
                              decoration: const InputDecoration(labelText: 'Họ tên trong sớ', prefixIcon: Icon(Icons.edit_note)),
                            ),
                            const SizedBox(height: 12),
                          ],
                          
                          // Bán khoán
                          CheckboxListTile(
                            title: const Text('Đã bán khoán làm con nuôi thần thánh'),
                            value: _isBanKhoan,
                            activeColor: AppColors.primary,
                            onChanged: (v) => setState(() => _isBanKhoan = v ?? false),
                            contentPadding: EdgeInsets.zero,
                          ),
                          if (_isBanKhoan) ...[
                            DropdownButtonFormField<String>(
                              value: _loaiBanKhoan,
                              decoration: const InputDecoration(labelText: 'Loại cửa gửi bán'),
                              items: const [
                                DropdownMenuItem(value: 'Đức Ông', child: Text('Đức Ông đền/chùa')),
                                DropdownMenuItem(value: 'Đức Thánh Trần', child: Text('Đức Thánh Trần')),
                                DropdownMenuItem(value: 'Chùa cửa Phật', child: Text('Chùa cửa Phật')),
                                DropdownMenuItem(value: 'Khác', child: Text('Cửa thần linh khác')),
                              ],
                              onChanged: (v) => setState(() => _loaiBanKhoan = v ?? 'Đức Ông'),
                            ),
                            const SizedBox(height: 10),
                            DropdownButtonFormField<String>(
                              value: _quanHeBanKhoan,
                              decoration: const InputDecoration(labelText: 'Danh xưng sớ'),
                              items: const [
                                DropdownMenuItem(value: 'Mại tử', child: Text('Mại tử (Mặc định)')),
                                DropdownMenuItem(value: 'Mại nam', child: Text('Mại nam (Bé trai)')),
                                DropdownMenuItem(value: 'Mại nữ', child: Text('Mại nữ (Bé gái)')),
                                DropdownMenuItem(value: 'Kí đồng', child: Text('Kí đồng')),
                                DropdownMenuItem(value: 'Kí sắc', child: Text('Kí sắc')),
                              ],
                              onChanged: (v) => setState(() => _quanHeBanKhoan = v ?? 'Mại tử'),
                            ),
                            const SizedBox(height: 10),
                            TextField(
                              controller: _noiBanKhoanCtrl,
                              decoration: const InputDecoration(labelText: 'Chùa/đền bán khoán', prefixIcon: Icon(Icons.church)),
                            ),
                            const SizedBox(height: 10),
                            TextField(
                              controller: _phapDanhBanKhoanCtrl,
                              decoration: const InputDecoration(labelText: 'Pháp danh / Tên bán', prefixIcon: Icon(Icons.badge)),
                            ),
                            const SizedBox(height: 10),
                            TextField(
                              controller: _ghiChuBanKhoanCtrl,
                              maxLines: 2,
                              decoration: const InputDecoration(labelText: 'Ghi chú bán khoán', prefixIcon: Icon(Icons.note)),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          
          // Footer cố định
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: Colors.grey.shade200)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  offset: const Offset(0, -2),
                  blurRadius: 4,
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      side: BorderSide(color: Colors.grey.shade400),
                    ),
                    child: const Text(
                      'Hủy',
                      style: TextStyle(color: Colors.black87, fontSize: 16),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _hoTenCtrl.text.trim().isNotEmpty ? _save : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: Text(
                      widget.existing == null ? 'Thêm' : 'Lưu',
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _save() async {
    if (_hoTenCtrl.text.trim().isEmpty) return;
    final tv = ThanhVienGiaDinh(
      id: widget.existing?.id,
      khachHangId: widget.khachHangId,
      hoTen: _hoTenCtrl.text.trim(),
      quanHe: _quanHe,
      namSinh: _namSinhCtrl.text.trim().isEmpty ? null : _namSinhCtrl.text.trim(),
      tuoi: _tuoiCtrl.text.trim().isEmpty ? null : _tuoiCtrl.text.trim(),
      conSong: _conSong,
      ngayGioAm: _conSong ? null : _ngayGio,
      thangGioAm: _conSong ? null : _thangGio,
      ngaySinhDuong: _ngaySinhDuong,
      ngaySinhAm: _ngaySinhAm,
      gioSinhAm: _gioSinhAm,
      // Tâm linh
      hoTenTamLinh: _hoTenTamLinhCtrl.text.trim().isEmpty ? null : _hoTenTamLinhCtrl.text.trim(),
      dungTenTamLinh: _dungTenTamLinh,
      isBanKhoan: _isBanKhoan,
      noiBanKhoan: _noiBanKhoanCtrl.text.trim().isEmpty ? null : _noiBanKhoanCtrl.text.trim(),
      phapDanhBanKhoan: _phapDanhBanKhoanCtrl.text.trim().isEmpty ? null : _phapDanhBanKhoanCtrl.text.trim(),
      loaiBanKhoan: _loaiBanKhoan,
      quanHeBanKhoan: _quanHeBanKhoan,
      ghiChuBanKhoan: _ghiChuBanKhoanCtrl.text.trim().isEmpty ? null : _ghiChuBanKhoanCtrl.text.trim(),
    );
    final provider = context.read<KhachHangProvider>();
    if (widget.existing == null) {
      await provider.addThanhVien(tv);
    } else {
      await provider.updateThanhVien(tv);
    }
    if (mounted) Navigator.pop(context, tv);
  }

  Future<void> _pickContact() async {
    final contact = await ContactService.pickContact(context);
    if (contact != null) {
      setState(() {
        _hoTenCtrl.text = contact.displayName;
      });
      _guessRelationAndStatus(contact.displayName);
    }
  }

  void _guessRelationAndStatus(String name) {
    final nameLower = name.toLowerCase();
    final deceasedKeywords = ['cụ', 'kỵ', 'hương linh', 'vong', 'đã mất', 'quá cố', 'khuất', 'cố'];
    bool isDeceased = false;
    for (final kw in deceasedKeywords) {
      if (nameLower.contains(kw)) {
        isDeceased = true;
        break;
      }
    }

    bool conSong = true;
    String quanHe = 'Khác';

    // Đã khuất
    if (nameLower.contains('ông nội')) {
      conSong = false;
      quanHe = 'Ông nội';
    } else if (nameLower.contains('bà nội')) {
      conSong = false;
      quanHe = 'Bà nội';
    } else if (nameLower.contains('ông ngoại')) {
      conSong = false;
      quanHe = 'Ông ngoại';
    } else if (nameLower.contains('bà ngoại')) {
      conSong = false;
      quanHe = 'Bà ngoại';
    } else if (nameLower.contains('cụ ông') || (nameLower.contains('cụ') && nameLower.contains('ông'))) {
      conSong = false;
      quanHe = 'Cụ ông';
    } else if (nameLower.contains('cụ bà') || (nameLower.contains('cụ') && nameLower.contains('bà'))) {
      conSong = false;
      quanHe = 'Cụ bà';
    } else if (nameLower.contains('cụ')) {
      conSong = false;
      quanHe = 'Cụ ông';
    } else if (nameLower.contains('cha') && isDeceased) {
      conSong = false;
      quanHe = 'Cha (đã mất)';
    } else if (nameLower.contains('mẹ') && isDeceased) {
      conSong = false;
      quanHe = 'Mẹ (đã mất)';
    } else if (nameLower.contains('tổ tiên') || nameLower.contains('gia tiên')) {
      conSong = false;
      quanHe = 'Tổ tiên';
    } else if (isDeceased) {
      conSong = false;
      quanHe = 'Khác';
    }
    // Còn sống
    else if (nameLower.contains('chồng')) {
      conSong = true;
      quanHe = 'Chồng';
    } else if (nameLower.contains('vợ')) {
      conSong = true;
      quanHe = 'Vợ';
    } else if (nameLower.contains('con trai') || nameLower.contains('con nam')) {
      conSong = true;
      quanHe = 'Con trai';
    } else if (nameLower.contains('con gái') || nameLower.contains('con nữ')) {
      conSong = true;
      quanHe = 'Con gái';
    } else if (nameLower.contains('cha') || nameLower.contains('bố') || nameLower.contains('ba')) {
      conSong = true;
      quanHe = 'Cha';
    } else if (nameLower.contains('mẹ') || nameLower.contains('má')) {
      conSong = true;
      quanHe = 'Mẹ';
    } else if (nameLower.contains('anh')) {
      conSong = true;
      quanHe = 'Anh trai';
    } else if (nameLower.contains('chị')) {
      conSong = true;
      quanHe = 'Chị gái';
    } else if (nameLower.contains('em trai')) {
      conSong = true;
      quanHe = 'Em trai';
    } else if (nameLower.contains('em gái')) {
      conSong = true;
      quanHe = 'Em gái';
    } else if (nameLower.contains('em')) {
      conSong = true;
      quanHe = 'Em trai';
    } else if (nameLower.contains('cháu nội')) {
      conSong = true;
      quanHe = 'Cháu nội';
    } else if (nameLower.contains('cháu ngoại')) {
      conSong = true;
      quanHe = 'Cháu ngoại';
    } else if (nameLower.contains('bác')) {
      conSong = true;
      quanHe = 'Bác';
    } else if (nameLower.contains('chú')) {
      conSong = true;
      quanHe = 'Chú';
    } else if (nameLower.contains('cô')) {
      conSong = true;
      quanHe = 'Cô';
    }

    setState(() {
      _conSong = conSong;
      final allowedRelations = conSong ? QuanHeGiaDinh.conSong : QuanHeGiaDinh.daKhuat;
      if (allowedRelations.contains(quanHe)) {
        _quanHe = quanHe;
      } else {
        _quanHe = allowedRelations.first;
      }
    });
  }

  Widget _buildOptionsView(
    BuildContext context,
    AutocompleteOnSelected<fc.Contact> onSelected,
    Iterable<fc.Contact> options,
  ) {
    final settings = context.read<SettingsProvider>();
    return Align(
      alignment: Alignment.topLeft,
      child: Material(
        elevation: 4.0,
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
        child: Container(
          width: MediaQuery.of(context).size.width - 32, // Đảm bảo không tràn viền bottom sheet
          constraints: const BoxConstraints(maxHeight: 200),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(12),
          ),
          child: ListView.builder(
            padding: EdgeInsets.zero,
            shrinkWrap: true,
            itemCount: options.length,
            itemBuilder: (BuildContext context, int index) {
              final fc.Contact option = options.elementAt(index);
              final phone = option.phones.isNotEmpty ? option.phones.first.number : '';
              return InkWell(
                onTap: () => onSelected(option),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                  child: Row(
                    children: [
                      const CircleAvatar(
                        backgroundColor: AppColors.primary,
                        radius: 18,
                        child: Icon(Icons.person, color: Colors.white, size: 18),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              option.displayName,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),
                            if (phone.isNotEmpty) ...[
                              const SizedBox(height: 2),
                              Text(
                                phone,
                                style: TextStyle(
                                  color: Colors.grey.shade600,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
