import 'package:flutter/material.dart';
import 'package:flutter_contacts/flutter_contacts.dart' as fc;
import 'package:provider/provider.dart';

import '../../../core/services/contact_service.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/khach_hang.dart';
import '../../../l10n/app_localizations.dart';
import '../../providers/khach_hang_provider.dart';
import '../../providers/settings_provider.dart';
import '../../widgets/birth_date_picker_widget.dart';

class KhachHangEditScreen extends StatefulWidget {
  final KhachHang? khachHang;
  const KhachHangEditScreen({super.key, this.khachHang});
  @override
  State<KhachHangEditScreen> createState() => _KhachHangEditScreenState();
}

class _KhachHangEditScreenState extends State<KhachHangEditScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _diaChiCtrl, _namSinhCtrl, _tuoiCtrl, _ghiChuCtrl;
  
  TextEditingController? _autocompleteHoTenCtrl;
  TextEditingController? _autocompleteSoDtCtrl;

  TextEditingController get _hoTenCtrl => _autocompleteHoTenCtrl ?? _dummyHoTenCtrl;
  TextEditingController get _soDtCtrl => _autocompleteSoDtCtrl ?? _dummySoDtCtrl;

  late final TextEditingController _dummyHoTenCtrl;
  late final TextEditingController _dummySoDtCtrl;
  bool get _isEdit => widget.khachHang != null;

  String? _ngaySinhDuong;
  String? _ngaySinhAm;
  String? _gioSinhAm;

  // Địa chỉ cấu trúc sớ
  bool _dungDiaChiCauTruc = false;
  late TextEditingController _quocGiaCtrl;
  late TextEditingController _tinhCtrl;
  late TextEditingController _huyenCtrl;
  late TextEditingController _xaCtrl;
  late TextEditingController _thonCtrl;
  late TextEditingController _soNhaCtrl;
  String _huongGui = 'đầu vu';

  // Thông tin tâm linh & bán khoán
  bool _dungTenTamLinh = false;
  late TextEditingController _hoTenTamLinhCtrl;
  bool _isBanKhoan = false;
  String _loaiBanKhoan = 'Đức Ông';
  String _quanHeBanKhoan = 'Mại tử';
  late TextEditingController _noiBanKhoanCtrl;
  late TextEditingController _phapDanhBanKhoanCtrl;
  late TextEditingController _ghiChuBanKhoanCtrl;

  @override
  void initState() {
    super.initState();
    final kh = widget.khachHang;
    _dummyHoTenCtrl = TextEditingController(text: kh?.hoTenChu ?? '');
    _dummySoDtCtrl = TextEditingController(text: kh?.soDienThoai ?? '');
    _diaChiCtrl = TextEditingController(text: kh?.diaChi ?? '');
    _namSinhCtrl = TextEditingController(text: kh?.namSinhChu ?? '');
    _tuoiCtrl = TextEditingController(text: kh?.tuoi ?? '');
    _ghiChuCtrl = TextEditingController(text: kh?.ghiChu ?? '');
    _ngaySinhDuong = kh?.ngaySinhDuong;
    _ngaySinhAm = kh?.ngaySinhAm;
    _gioSinhAm = kh?.gioSinhAm;

    // Khởi tạo các trường địa chỉ cấu trúc
    _dungDiaChiCauTruc = kh?.dungDiaChiCauTruc ?? false;
    _quocGiaCtrl = TextEditingController(text: kh?.quocGia ?? 'Việt Nam quốc');
    _tinhCtrl = TextEditingController(text: kh?.tinhThanh ?? '');
    _huyenCtrl = TextEditingController(text: kh?.quanHuyen ?? '');
    _xaCtrl = TextEditingController(text: kh?.phuongXa ?? '');
    _thonCtrl = TextEditingController(text: kh?.thonXom ?? '');
    _soNhaCtrl = TextEditingController(text: kh?.soNha ?? '');
    _huongGui = kh?.huongGui ?? 'đầu vu';

    // Khởi tạo các trường tâm linh
    _dungTenTamLinh = kh?.dungTenTamLinh ?? false;
    _hoTenTamLinhCtrl = TextEditingController(text: kh?.hoTenTamLinh ?? '');
    _isBanKhoan = kh?.isBanKhoan ?? false;
    _loaiBanKhoan = kh?.loaiBanKhoan ?? 'Đức Ông';
    _quanHeBanKhoan = kh?.quanHeBanKhoan ?? 'Mại tử';
    _noiBanKhoanCtrl = TextEditingController(text: kh?.noiBanKhoan ?? '');
    _phapDanhBanKhoanCtrl = TextEditingController(text: kh?.phapDanhBanKhoan ?? '');
    _ghiChuBanKhoanCtrl = TextEditingController(text: kh?.ghiChuBanKhoan ?? '');
  }

  @override
  void dispose() {
    _dummyHoTenCtrl.dispose();
    _dummySoDtCtrl.dispose();
    _diaChiCtrl.dispose();
    _namSinhCtrl.dispose();
    _tuoiCtrl.dispose();
    _ghiChuCtrl.dispose();
    _quocGiaCtrl.dispose();
    _tinhCtrl.dispose();
    _huyenCtrl.dispose();
    _xaCtrl.dispose();
    _thonCtrl.dispose();
    _soNhaCtrl.dispose();
    _hoTenTamLinhCtrl.dispose();
    _noiBanKhoanCtrl.dispose();
    _phapDanhBanKhoanCtrl.dispose();
    _ghiChuBanKhoanCtrl.dispose();
    super.dispose();
  }

  // Tự động xây dựng địa chỉ thường trú phẳng để lưu trữ tương thích ngược
  void _syncFlatAddress() {
    if (_dungDiaChiCauTruc) {
      final parts = <String>[];
      if (_soNhaCtrl.text.trim().isNotEmpty) parts.add(_soNhaCtrl.text.trim());
      if (_thonCtrl.text.trim().isNotEmpty) parts.add(_thonCtrl.text.trim());
      if (_xaCtrl.text.trim().isNotEmpty) parts.add(_xaCtrl.text.trim());
      if (_huyenCtrl.text.trim().isNotEmpty) parts.add(_huyenCtrl.text.trim());
      if (_tinhCtrl.text.trim().isNotEmpty) parts.add(_tinhCtrl.text.trim());
      
      if (parts.isNotEmpty) {
        _diaChiCtrl.text = parts.join(', ');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();
    final l10n = AppLocalizations.of(context)!;
    final isVi = l10n.localeName == 'vi';
    return Scaffold(
      appBar: AppBar(title: Text(_isEdit ? l10n.titleEditDevotee : l10n.titleAddDevotee)),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: EdgeInsets.all(settings.defaultPadding),
          children: [
            _sectionTitle(isVi ? 'I. THÔNG TIN CƠ BẢN' : 'I. BASIC INFORMATION'),
            const SizedBox(height: 10),
            _label(l10n.formHoTenChu, settings),
            Autocomplete<fc.Contact>(
              initialValue: TextEditingValue(text: widget.khachHang?.hoTenChu ?? ''),
              optionsBuilder: (TextEditingValue textEditingValue) async {
                return await ContactService.searchContacts(textEditingValue.text);
              },
              displayStringForOption: (fc.Contact option) => option.displayName,
              onSelected: (fc.Contact selection) {
                setState(() {
                  _hoTenCtrl.text = selection.displayName;
                  if (selection.phones.isNotEmpty) {
                    _soDtCtrl.text = selection.phones.first.number.replaceAll(RegExp(r'\s+'), '');
                  }
                });
              },
              fieldViewBuilder: (context, controller, focusNode, onFieldSubmitted) {
                _autocompleteHoTenCtrl = controller;
                return TextFormField(
                  controller: controller,
                  focusNode: focusNode,
                  style: TextStyle(fontSize: 17 * settings.effectiveTextScale),
                  decoration: InputDecoration(
                    hintText: isVi ? 'VD: Nguyễn Văn A' : 'e.g. Nguyen Van A',
                    prefixIcon: const Icon(Icons.person, size: 28),
                    suffixIcon: Tooltip(
                      message: l10n.contactQuickPickTooltip,
                      child: IconButton(
                        icon: const Icon(Icons.contact_phone_rounded, color: AppColors.primary),
                        onPressed: _pickContact,
                      ),
                    ),
                  ),
                  validator: (v) => (v == null || v.trim().isEmpty) ? l10n.errorEnterName : null,
                );
              },
              optionsViewBuilder: (context, onSelected, options) {
                return _buildOptionsView(context, onSelected, options);
              },
            ),
            const SizedBox(height: 18),
            _label(l10n.formPhone, settings),
            Autocomplete<fc.Contact>(
              initialValue: TextEditingValue(text: widget.khachHang?.soDienThoai ?? ''),
              optionsBuilder: (TextEditingValue textEditingValue) async {
                return await ContactService.searchContacts(textEditingValue.text);
              },
              displayStringForOption: (fc.Contact option) =>
                  option.phones.isNotEmpty ? option.phones.first.number : '',
              onSelected: (fc.Contact selection) {
                setState(() {
                  _hoTenCtrl.text = selection.displayName;
                  if (selection.phones.isNotEmpty) {
                    _soDtCtrl.text = selection.phones.first.number.replaceAll(RegExp(r'\s+'), '');
                  }
                });
              },
              fieldViewBuilder: (context, controller, focusNode, onFieldSubmitted) {
                _autocompleteSoDtCtrl = controller;
                return TextFormField(
                  controller: controller,
                  focusNode: focusNode,
                  keyboardType: TextInputType.phone,
                  style: TextStyle(fontSize: 17 * settings.effectiveTextScale),
                  decoration: InputDecoration(
                    hintText: isVi ? 'VD: 0987 654 321' : 'e.g. +84 987 654 321',
                    prefixIcon: const Icon(Icons.phone, size: 28),
                  ),
                );
              },
              optionsViewBuilder: (context, onSelected, options) {
                return _buildOptionsView(context, onSelected, options);
              },
            ),
            const SizedBox(height: 18),
            _label(isVi ? 'Ngày sinh' : 'Date of Birth', settings),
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
            
            const SizedBox(height: 28),
            _sectionTitle(isVi ? 'II. ĐỊA CHỈ & THỂ THỨC SỚ' : 'II. ADDRESS & PETITION FORMAT'),
            const SizedBox(height: 10),
            
            SwitchListTile(
              title: Text(
                  isVi ? 'Sử dụng địa chỉ cấu trúc ngược' : 'Use structured address (reversed)',
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(
                  isVi
                      ? 'Hệ thống tự động biên dịch địa chỉ ngược từ lớn tới nhỏ cho sớ cúng cổ truyền.'
                      : 'Automatically formats address from largest to smallest for traditional petitions.'),
              value: _dungDiaChiCauTruc,
              activeColor: AppColors.primary,
              onChanged: (val) {
                setState(() {
                  _dungDiaChiCauTruc = val;
                  _syncFlatAddress();
                });
              },
            ),
            const SizedBox(height: 12),

            if (!_dungDiaChiCauTruc) ...[
              _label(l10n.formDiaChi, settings),
              TextFormField(
                controller: _diaChiCtrl,
                maxLines: 2,
                style: TextStyle(fontSize: 17 * settings.effectiveTextScale),
                decoration: InputDecoration(
                  hintText: isVi ? 'VD: Thôn Cát, xã Bình, huyện Gia, tỉnh Bắc Ninh' : 'e.g. Cat Village, Binh Commune, Gia District, Bac Ninh Province',
                  prefixIcon: const Icon(Icons.home, size: 28),
                ),
                validator: (v) => (v == null || v.trim().isEmpty) ? l10n.errorEnterAddress : null,
              ),
            ] else ...[
              // Giao diện nhập địa chỉ cấu trúc ngược
              Card(
                color: Colors.amber.shade50.withOpacity(0.3),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: BorderSide(color: Colors.amber.shade200)),
                child: Padding(
                  padding: const EdgeInsets.all(14.0),
                  child: Column(
                    children: [
                      TextFormField(
                        controller: _quocGiaCtrl,
                        decoration: InputDecoration(
                            labelText: isVi ? 'Quốc gia (ghi trong sớ)' : 'Country (written in petition)',
                            prefixIcon: const Icon(Icons.flag)),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: _tinhCtrl,
                              decoration: InputDecoration(
                                  labelText: '${l10n.formTinhThanh} *',
                                  prefixIcon: const Icon(Icons.location_city)),
                              onChanged: (_) => _syncFlatAddress(),
                              validator: (v) => _dungDiaChiCauTruc && (v == null || v.isEmpty) ? (isVi ? 'Bắt buộc' : 'Required') : null,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: TextFormField(
                              controller: _huyenCtrl,
                              decoration: InputDecoration(labelText: '${l10n.formQuanHuyen} *'),
                              onChanged: (_) => _syncFlatAddress(),
                              validator: (v) => _dungDiaChiCauTruc && (v == null || v.isEmpty) ? (isVi ? 'Bắt buộc' : 'Required') : null,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: _xaCtrl,
                              decoration: InputDecoration(
                                  labelText: '${l10n.formPhuongXa} *',
                                  prefixIcon: const Icon(Icons.holiday_village)),
                              onChanged: (_) => _syncFlatAddress(),
                              validator: (v) => _dungDiaChiCauTruc && (v == null || v.isEmpty) ? (isVi ? 'Bắt buộc' : 'Required') : null,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: TextFormField(
                              controller: _thonCtrl,
                              decoration: InputDecoration(labelText: l10n.formThonXom),
                              onChanged: (_) => _syncFlatAddress(),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: _soNhaCtrl,
                              decoration: InputDecoration(labelText: l10n.formSoNha, prefixIcon: const Icon(Icons.tag)),
                              onChanged: (_) => _syncFlatAddress(),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: DropdownButtonFormField<String>(
                              value: _huongGui,
                              decoration: InputDecoration(labelText: isVi ? 'Thể thức gửi (Kết tự)' : 'Petition suffix format'),
                              items: [
                                DropdownMenuItem(value: 'đầu vu', child: Text(isVi ? 'đầu vu (Thường dùng)' : 'đầu vu (Common)')),
                                DropdownMenuItem(value: 'nghệ vu', child: Text(isVi ? 'nghệ vu (Từ xa đến)' : 'nghệ vu (From afar)')),
                                DropdownMenuItem(value: 'y vu', child: Text(isVi ? 'y vu (Tại chỗ)' : 'y vu (Local)')),
                              ],
                              onChanged: (v) => setState(() => _huongGui = v ?? 'đầu vu'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],

            const SizedBox(height: 28),
            _sectionTitle(isVi ? 'III. THÔNG TIN TÂM LINH & BÁN KHOÁN' : 'III. SPIRITUAL & DEDICATION INFO'),
            const SizedBox(height: 10),

            // Toggle sử dụng tên tâm linh
            CheckboxListTile(
              title: Text(
                  isVi ? 'Đổi họ tên / Dùng họ tên tâm linh tránh vận hạn' : 'Use spiritual name (bí danh) for petitions',
                  style: const TextStyle(fontWeight: FontWeight.w600)),
              subtitle: Text(
                  isVi
                      ? 'In tên tâm linh/bí danh thay cho tên thật trong sớ cúng giải hạn dâng sao.'
                      : 'Prints spiritual name instead of real name in petitions.'),
              value: _dungTenTamLinh,
              activeColor: AppColors.primary,
              controlAffinity: ListTileControlAffinity.leading,
              onChanged: (val) {
                setState(() => _dungTenTamLinh = val ?? false);
              },
            ),
            if (_dungTenTamLinh) ...[
              Padding(
                padding: const EdgeInsets.only(left: 12, right: 12, bottom: 12),
                child: TextFormField(
                  controller: _hoTenTamLinhCtrl,
                  decoration: InputDecoration(
                    labelText: l10n.formTenTamLinh,
                    prefixIcon: const Icon(Icons.edit_note),
                    hintText: isVi ? 'VD: Nguyễn Đại Bản' : 'e.g. Nguyen Dai Ban',
                  ),
                  validator: (v) => _dungTenTamLinh && (v == null || v.trim().isEmpty) ? (isVi ? 'Vui lòng điền tên tâm linh' : 'Spiritual name required') : null,
                ),
              ),
            ],

            const Divider(),
            // Bán khoán làm con nuôi các thánh
            CheckboxListTile(
              title: Text(
                  isVi ? 'Bán khoán làm con nuôi chùa/đền (Mại tử)' : 'Dedicated to Pagoda/Shrine (Mại tử)',
                  style: const TextStyle(fontWeight: FontWeight.w600)),
              subtitle: Text(
                  isVi
                      ? 'Con khó nuôi hoặc phạm giờ xấu cần gửi vào cửa Phật, cửa Thánh.'
                      : 'Dedicated under Buddha or Saints for protection.'),
              value: _isBanKhoan,
              activeColor: AppColors.primary,
              controlAffinity: ListTileControlAffinity.leading,
              onChanged: (val) {
                setState(() => _isBanKhoan = val ?? false);
              },
            ),
            if (_isBanKhoan) ...[
              Card(
                color: Colors.green.shade50.withOpacity(0.3),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: BorderSide(color: Colors.green.shade200)),
                child: Padding(
                  padding: const EdgeInsets.all(14.0),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: DropdownButtonFormField<String>(
                              value: _loaiBanKhoan,
                              decoration: InputDecoration(labelText: isVi ? 'Loại cửa gửi bán' : 'Sanctuary type'),
                              items: [
                                DropdownMenuItem(value: 'Đức Ông', child: Text(isVi ? 'Đức Ông đền/chùa' : 'Duc Ong')),
                                DropdownMenuItem(value: 'Đức Thánh Trần', child: Text(isVi ? 'Đức Thánh Trần' : 'Duc Thanh Tran')),
                                DropdownMenuItem(value: 'Chùa cửa Phật', child: Text(isVi ? 'Chùa cửa Phật' : 'Buddha Door')),
                                DropdownMenuItem(value: 'Khác', child: Text(isVi ? 'Cửa thần linh khác' : 'Other deity')),
                              ],
                              onChanged: (v) => setState(() => _loaiBanKhoan = v ?? 'Đức Ông'),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: DropdownButtonFormField<String>(
                              value: _quanHeBanKhoan,
                              decoration: InputDecoration(labelText: isVi ? 'Danh xưng sớ' : 'Dedication relation'),
                              items: const [
                                DropdownMenuItem(value: 'Mại tử', child: Text('Mại tử (Default)')),
                                DropdownMenuItem(value: 'Mại nam', child: Text('Mại nam (Boy)')),
                                DropdownMenuItem(value: 'Mại nữ', child: Text('Mại nữ (Girl)')),
                                DropdownMenuItem(value: 'Kí đồng', child: Text('Kí đồng')),
                                DropdownMenuItem(value: 'Kí sắc', child: Text('Kí sắc')),
                              ],
                              onChanged: (v) => setState(() => _quanHeBanKhoan = v ?? 'Mại tử'),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: _noiBanKhoanCtrl,
                              decoration: InputDecoration(
                                  labelText: isVi ? 'Tên chùa/đền bán khoán' : 'Pagoda/Shrine Name *',
                                  prefixIcon: const Icon(Icons.church)),
                              validator: (v) => _isBanKhoan && (v == null || v.isEmpty) ? (isVi ? 'Bắt buộc' : 'Required') : null,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: TextFormField(
                              controller: _phapDanhBanKhoanCtrl,
                              decoration: InputDecoration(
                                  labelText: isVi ? 'Pháp danh / Tên bán' : 'Spiritual/Dedicated Name *',
                                  prefixIcon: const Icon(Icons.badge)),
                              validator: (v) => _isBanKhoan && (v == null || v.isEmpty) ? (isVi ? 'Bắt buộc' : 'Required') : null,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _ghiChuBanKhoanCtrl,
                        maxLines: 2,
                        decoration: InputDecoration(
                            labelText: isVi ? 'Ghi chú bán khoán (tuổi chuộc, ngày bán...)' : 'Dedication notes',
                            prefixIcon: const Icon(Icons.sticky_note_2)),
                      ),
                    ],
                  ),
                ),
              ),
            ],

            const SizedBox(height: 24),
            _sectionTitle(isVi ? 'IV. GHI CHÚ RIÊNG' : 'IV. PRIVATE NOTES'),
            const SizedBox(height: 10),
            TextFormField(
              controller: _ghiChuCtrl,
              maxLines: 3,
              style: TextStyle(fontSize: 16 * settings.effectiveTextScale),
              decoration: InputDecoration(
                hintText: isVi ? 'Ghi chú riêng: lịch sử cúng bái, lưu ý khác...' : 'Private notes: cúng history, details...',
                prefixIcon: const Icon(Icons.note, size: 28),
              ),
            ),
            const SizedBox(height: 32),
            
            SizedBox(
              height: settings.minButtonHeight + 8,
              child: ElevatedButton.icon(
                onPressed: _save,
                icon: const Icon(Icons.save, size: 28),
                label: Text(
                    _isEdit
                        ? (isVi ? '💾 LƯU THAY ĐỔI' : '💾 SAVE CHANGES')
                        : (isVi ? '✅ LƯU TÍN CHỦ' : '✅ SAVE DEVOTEE'),
                    style: TextStyle(fontSize: 18 * settings.effectiveTextScale, fontWeight: FontWeight.bold)),
              ),
            ),
            if (_isEdit) ...[
              const SizedBox(height: 12),
              SizedBox(
                height: settings.minButtonHeight,
                child: OutlinedButton.icon(
                  onPressed: _confirmDelete,
                  icon: const Icon(Icons.delete, color: AppColors.error),
                  label: Text(isVi ? 'XÓA TÍN CHỦ' : 'DELETE DEVOTEE',
                      style: const TextStyle(color: AppColors.error, fontWeight: FontWeight.bold)),
                  style: OutlinedButton.styleFrom(side: const BorderSide(color: AppColors.error, width: 2)),
                ),
              ),
            ],
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _label(String text, SettingsProvider settings) => Padding(
    padding: const EdgeInsets.only(bottom: 6, left: 4),
    child: Text(text, style: TextStyle(
      fontSize: 15 * settings.effectiveTextScale, fontWeight: FontWeight.w600, color: AppColors.primary)),
  );

  Widget _sectionTitle(String text) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: Text(
      text,
      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.primaryDark),
    ),
  );

  Future<void> _save() async {
    _syncFlatAddress();
    if (!_formKey.currentState!.validate()) return;
    
    final provider = context.read<KhachHangProvider>();
    final kh = KhachHang(
      id: widget.khachHang?.id,
      hoTenChu: _hoTenCtrl.text.trim(),
      diaChi: _diaChiCtrl.text.trim(),
      soDienThoai: _soDtCtrl.text.trim().isEmpty ? null : _soDtCtrl.text.trim(),
      namSinhChu: _namSinhCtrl.text.trim().isEmpty ? null : _namSinhCtrl.text.trim(),
      tuoi: _tuoiCtrl.text.trim().isEmpty ? null : _tuoiCtrl.text.trim(),
      ghiChu: _ghiChuCtrl.text.trim().isEmpty ? null : _ghiChuCtrl.text.trim(),
      ngayTao: widget.khachHang?.ngayTao ?? DateTime.now(),
      ngaySinhDuong: _ngaySinhDuong,
      ngaySinhAm: _ngaySinhAm,
      gioSinhAm: _gioSinhAm,
      // Cột cấu trúc địa chỉ
      quocGia: _quocGiaCtrl.text.trim(),
      tinhThanh: _tinhCtrl.text.trim().isEmpty ? null : _tinhCtrl.text.trim(),
      quanHuyen: _huyenCtrl.text.trim().isEmpty ? null : _huyenCtrl.text.trim(),
      phuongXa: _xaCtrl.text.trim().isEmpty ? null : _xaCtrl.text.trim(),
      thonXom: _thonCtrl.text.trim().isEmpty ? null : _thonCtrl.text.trim(),
      soNha: _soNhaCtrl.text.trim().isEmpty ? null : _soNhaCtrl.text.trim(),
      huongGui: _huongGui,
      dungDiaChiCauTruc: _dungDiaChiCauTruc,
      // Cột tâm linh
      hoTenTamLinh: _hoTenTamLinhCtrl.text.trim().isEmpty ? null : _hoTenTamLinhCtrl.text.trim(),
      dungTenTamLinh: _dungTenTamLinh,
      isBanKhoan: _isBanKhoan,
      noiBanKhoan: _noiBanKhoanCtrl.text.trim().isEmpty ? null : _noiBanKhoanCtrl.text.trim(),
      phapDanhBanKhoan: _phapDanhBanKhoanCtrl.text.trim().isEmpty ? null : _phapDanhBanKhoanCtrl.text.trim(),
      loaiBanKhoan: _loaiBanKhoan,
      quanHeBanKhoan: _quanHeBanKhoan,
      ghiChuBanKhoan: _ghiChuBanKhoanCtrl.text.trim().isEmpty ? null : _ghiChuBanKhoanCtrl.text.trim(),
    );
    
    if (_isEdit) { await provider.update(kh); } else { await provider.add(kh); }
    if (!mounted) return;
    final isVi = Localizations.localeOf(context).languageCode == 'vi';
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(_isEdit
          ? (isVi ? '✅ Đã lưu thay đổi' : '✅ Changes saved')
          : (isVi ? '✅ Đã thêm tín chủ' : '✅ Devotee added'))),
    );
    Navigator.pop(context);
  }

  Future<void> _confirmDelete() async {
    final l10n = AppLocalizations.of(context)!;
    final isVi = l10n.localeName == 'vi';
    final confirm = await showDialog<bool>(
      context: context,
      builder: (dctx) => AlertDialog(
        title: Text(isVi ? 'Xóa tín chủ?' : 'Delete Devotee?'),
        content: Text(
            isVi
                ? 'Bạn có chắc muốn xóa "${widget.khachHang!.hoTenChu}"?'
                : 'Are you sure you want to delete "${widget.khachHang!.hoTenChu}"?',
            style: const TextStyle(fontSize: 16)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dctx, false), child: Text(l10n.btnCancel)),
          ElevatedButton(
            onPressed: () => Navigator.pop(dctx, true),
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.error),
            child: Text(isVi ? 'XÓA' : 'DELETE'),
          ),
        ],
      ),
    );
    if (confirm == true && widget.khachHang?.id != null) {
      await context.read<KhachHangProvider>().delete(widget.khachHang!.id!);
      if (mounted) Navigator.pop(context);
    }
  }

  Future<void> _pickContact() async {
    final contact = await ContactService.pickContact(context);
    if (contact != null) {
      setState(() {
        _hoTenCtrl.text = contact.displayName;
        if (contact.phones.isNotEmpty) {
          _soDtCtrl.text = contact.phones.first.number.replaceAll(RegExp(r'\s+'), '');
        }
      });
    }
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
          width: MediaQuery.of(context).size.width - (settings.defaultPadding * 2),
          constraints: const BoxConstraints(maxHeight: 250),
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
