import 'package:flutter/material.dart';
import 'package:flutter_contacts/flutter_contacts.dart' as fc;
import 'package:provider/provider.dart';

import '../../../core/services/contact_service.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/khach_hang.dart';
import '../../../l10n/app_localizations.dart';
import '../../providers/khach_hang_provider.dart';
import '../../providers/settings_provider.dart';

class ContactImportScreen extends StatefulWidget {
  const ContactImportScreen({super.key});

  @override
  State<ContactImportScreen> createState() => _ContactImportScreenState();
}

class _ContactImportScreenState extends State<ContactImportScreen> {
  List<fc.Contact> _contacts = [];
  List<fc.Contact> _filteredContacts = [];
  final Set<String> _selectedContactIds = {};
  bool _isLoading = true;
  String _error = '';
  final TextEditingController _searchCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadContacts();
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  Future<void> _loadContacts() async {
    setState(() {
      _isLoading = true;
      _error = '';
    });
    try {
      final granted = await ContactService.requestPermission(context);
      if (!granted) {
        setState(() {
          _isLoading = false;
          _error = 'Quyền truy cập danh bạ bị từ chối';
        });
        return;
      }

      final contacts = await fc.FlutterContacts.getContacts(withProperties: true);
      // Sắp xếp danh bạ theo tên hiển thị
      contacts.sort((a, b) => a.displayName.compareTo(b.displayName));
      setState(() {
        _contacts = contacts;
        _filteredContacts = contacts;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
        _error = 'Lỗi khi tải danh bạ: $e';
      });
    }
  }

  void _filterContacts(String query) {
    final queryLower = query.toLowerCase().trim();
    setState(() {
      if (queryLower.isEmpty) {
        _filteredContacts = _contacts;
      } else {
        _filteredContacts = _contacts.where((c) {
          final nameMatches = c.displayName.toLowerCase().contains(queryLower);
          final phoneMatches = c.phones.any((p) => p.number.replaceAll(RegExp(r'\s+'), '').contains(queryLower));
          return nameMatches || phoneMatches;
        }).toList();
      }
    });
  }

  void _toggleSelectAll() {
    final filteredIds = _filteredContacts.map((c) => c.id).toSet();
    final allFilteredSelected = filteredIds.every((id) => _selectedContactIds.contains(id));

    setState(() {
      if (allFilteredSelected) {
        _selectedContactIds.removeAll(filteredIds);
      } else {
        _selectedContactIds.addAll(filteredIds);
      }
    });
  }

  Future<void> _importSelected() async {
    if (_selectedContactIds.isEmpty) return;

    final selectedContacts = _contacts.where((c) => _selectedContactIds.contains(c.id)).toList();
    final khList = selectedContacts.map((c) {
      final hoTen = c.displayName.trim().isNotEmpty ? c.displayName.trim() : 'Không tên';
      final phone = c.phones.isNotEmpty ? c.phones.first.number.replaceAll(RegExp(r'\s+'), '') : null;
      final diaChi = c.addresses.isNotEmpty ? c.addresses.first.address : '';

      return KhachHang(
        hoTenChu: hoTen,
        diaChi: diaChi,
        soDienThoai: phone,
        ngayTao: DateTime.now(),
      );
    }).toList();

    setState(() {
      _isLoading = true;
    });

    try {
      await context.read<KhachHangProvider>().addMultiple(khList);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('✅ Đã nhập thành công ${khList.length} gia chủ')),
      );
      Navigator.pop(context);
    } catch (e) {
      setState(() {
        _isLoading = false;
        _error = 'Lỗi khi nhập danh bạ: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();
    final l10n = AppLocalizations.of(context)!;
    final isVi = l10n.localeName == 'vi';

    final filteredIds = _filteredContacts.map((c) => c.id).toSet();
    final isAllSelected = _filteredContacts.isNotEmpty && filteredIds.every((id) => _selectedContactIds.contains(id));

    return Scaffold(
      appBar: AppBar(
        title: Text(isVi ? 'Nhập từ danh bạ' : 'Import from Contacts'),
        actions: [
          if (!_isLoading && _error.isEmpty && _filteredContacts.isNotEmpty)
            TextButton(
              onPressed: _toggleSelectAll,
              child: Text(
                isAllSelected 
                    ? (isVi ? 'Bỏ chọn hết' : 'Deselect all') 
                    : (isVi ? 'Chọn tất cả' : 'Select all'),
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _error.isNotEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(_error, style: const TextStyle(fontSize: 16, color: AppColors.error), textAlign: TextAlign.center),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: _loadContacts,
                          child: Text(isVi ? 'Thử lại' : 'Retry'),
                        ),
                      ],
                    ),
                  ),
                )
              : Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.all(settings.defaultPadding),
                      child: TextField(
                        controller: _searchCtrl,
                        decoration: InputDecoration(
                          hintText: isVi ? 'Tìm theo tên, SĐT...' : 'Search by name, phone...',
                          prefixIcon: Icon(Icons.search, size: settings.iconSize),
                          suffixIcon: _searchCtrl.text.isNotEmpty
                              ? IconButton(
                                  icon: const Icon(Icons.clear),
                                  onPressed: () {
                                    _searchCtrl.clear();
                                    _filterContacts('');
                                  },
                                )
                              : null,
                        ),
                        onChanged: _filterContacts,
                      ),
                    ),
                    Expanded(
                      child: _filteredContacts.isEmpty
                          ? Center(
                              child: Text(
                                isVi ? 'Không tìm thấy liên hệ nào' : 'No contacts found',
                                style: const TextStyle(fontSize: 16, color: AppColors.textMedium),
                              ),
                            )
                          : ListView.builder(
                              itemCount: _filteredContacts.length,
                              itemBuilder: (context, index) {
                                final contact = _filteredContacts[index];
                                final phone = contact.phones.isNotEmpty ? contact.phones.first.number : '';
                                final address = contact.addresses.isNotEmpty ? contact.addresses.first.address : '';
                                final isSelected = _selectedContactIds.contains(contact.id);

                                return CheckboxListTile(
                                  activeColor: AppColors.primary,
                                  title: Text(
                                    contact.displayName,
                                    style: TextStyle(
                                      fontSize: 16 * settings.effectiveTextScale,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  subtitle: phone.isNotEmpty || address.isNotEmpty
                                      ? Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            if (phone.isNotEmpty)
                                              Row(
                                                children: [
                                                  const Icon(Icons.phone, size: 14, color: AppColors.textMedium),
                                                  const SizedBox(width: 4),
                                                  Text(phone, style: TextStyle(fontSize: 13 * settings.effectiveTextScale)),
                                                ],
                                              ),
                                            if (address.isNotEmpty)
                                              Row(
                                                children: [
                                                  const Icon(Icons.home, size: 14, color: AppColors.textMedium),
                                                  const SizedBox(width: 4),
                                                  Expanded(
                                                    child: Text(
                                                      address,
                                                      style: TextStyle(fontSize: 13 * settings.effectiveTextScale),
                                                      maxLines: 1,
                                                      overflow: TextOverflow.ellipsis,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                          ],
                                        )
                                      : null,
                                  value: isSelected,
                                  onChanged: (val) {
                                    setState(() {
                                      if (val == true) {
                                        _selectedContactIds.add(contact.id);
                                      } else {
                                        _selectedContactIds.remove(contact.id);
                                      }
                                    });
                                  },
                                );
                              },
                            ),
                    ),
                  ],
                ),
      bottomNavigationBar: !_isLoading && _error.isEmpty && _contacts.isNotEmpty
          ? SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: settings.defaultPadding,
                  vertical: 8,
                ),
                child: SizedBox(
                  height: settings.minButtonHeight + 8,
                  child: ElevatedButton(
                    onPressed: _selectedContactIds.isEmpty ? null : _importSelected,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      disabledBackgroundColor: Colors.grey.shade300,
                    ),
                    child: Text(
                      isVi
                          ? 'NHẬP ${_selectedContactIds.length} LIÊN HỆ'
                          : 'IMPORT ${_selectedContactIds.length} CONTACTS',
                      style: TextStyle(
                        fontSize: 16 * settings.effectiveTextScale,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            )
          : null,
    );
  }
}
