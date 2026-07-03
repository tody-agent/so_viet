import 'package:flutter/foundation.dart';

import '../../data/local/database_helper.dart';
import '../../data/models/khach_hang.dart';

class KhachHangProvider extends ChangeNotifier {
  final DatabaseHelper _db;

  KhachHangProvider({DatabaseHelper? db}) : _db = db ?? DatabaseHelper.instance;

  List<KhachHang> _list = [];
  String _searchKeyword = '';
  KhachHang? _selectedKhach;
  List<ThanhVienGiaDinh> _thanhVienList = [];

  List<KhachHang> get list => _list;
  String get searchKeyword => _searchKeyword;
  KhachHang? get selectedKhach => _selectedKhach;
  List<ThanhVienGiaDinh> get thanhVienList => _thanhVienList;

  Future<void> loadAll() async {
    try {
      _list = await _db.getAllKhachHang(searchKeyword: _searchKeyword);
      notifyListeners();
    } catch (e) {
      debugPrint('Error loading khach hang: $e');
    }
  }

  Future<void> setSearchKeyword(String k) async {
    _searchKeyword = k;
    await loadAll();
  }

  Future<KhachHang> add(KhachHang kh) async {
    final id = await _db.insertKhachHang(kh);
    final newKh = kh.copyWith(id: id);
    _list.insert(0, newKh);
    notifyListeners();
    return newKh;
  }

  Future<void> update(KhachHang kh) async {
    await _db.updateKhachHang(kh);
    final idx = _list.indexWhere((e) => e.id == kh.id);
    if (idx >= 0) _list[idx] = kh;
    if (_selectedKhach?.id == kh.id) _selectedKhach = kh;
    notifyListeners();
  }

  Future<void> delete(int id) async {
    await _db.deleteKhachHang(id);
    _list.removeWhere((e) => e.id == id);
    if (_selectedKhach?.id == id) {
      _selectedKhach = null;
      _thanhVienList = [];
    }
    notifyListeners();
  }

  Future<void> selectKhach(KhachHang? kh) async {
    _selectedKhach = kh;
    if (kh != null && kh.id != null) {
      _thanhVienList = await _db.getThanhVienByKhachHang(kh.id!);
    } else {
      _thanhVienList = [];
    }
    notifyListeners();
  }

  Future<void> addThanhVien(ThanhVienGiaDinh tv) async {
    final id = await _db.insertThanhVien(tv);
    _thanhVienList.add(tv.copyWith(id: id));
    notifyListeners();
  }

  Future<void> updateThanhVien(ThanhVienGiaDinh tv) async {
    await _db.updateThanhVien(tv);
    final idx = _thanhVienList.indexWhere((e) => e.id == tv.id);
    if (idx >= 0) _thanhVienList[idx] = tv;
    notifyListeners();
  }

  Future<void> deleteThanhVien(int id) async {
    await _db.deleteThanhVien(id);
    _thanhVienList.removeWhere((e) => e.id == id);
    notifyListeners();
  }
}
