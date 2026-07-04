import 'package:flutter/foundation.dart';

import '../../core/error/app_error_handler.dart';
import '../../data/local/database_helper.dart';
import '../../data/models/khach_hang.dart';

class KhachHangProvider extends ChangeNotifier {
  final DatabaseHelper _db;

  KhachHangProvider({DatabaseHelper? db}) : _db = db ?? DatabaseHelper.instance;

  List<KhachHang> _list = [];
  String _searchKeyword = '';
  KhachHang? _selectedKhach;
  List<ThanhVienGiaDinh> _thanhVienList = [];
  String? _errorMessage;

  List<KhachHang> get list => _list;
  String get searchKeyword => _searchKeyword;
  KhachHang? get selectedKhach => _selectedKhach;
  List<ThanhVienGiaDinh> get thanhVienList => _thanhVienList;
  String? get errorMessage => _errorMessage;

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  Future<void> loadAll() async {
    try {
      _errorMessage = null;
      _list = await _db.getAllKhachHang(searchKeyword: _searchKeyword);
      notifyListeners();
    } catch (e, stack) {
      _errorMessage = 'Không thể tải danh sách gia chủ';
      notifyListeners();
      AppErrorHandler.instance.reportError(
        e, stackTrace: stack, source: 'KhachHangProvider.loadAll',
      );
    }
  }

  Future<void> setSearchKeyword(String k) async {
    _searchKeyword = k;
    await loadAll();
  }

  Future<KhachHang?> add(KhachHang kh) async {
    try {
      final id = await _db.insertKhachHang(kh);
      final newKh = kh.copyWith(id: id);
      _list.insert(0, newKh);
      notifyListeners();
      return newKh;
    } catch (e, stack) {
      AppErrorHandler.instance.reportError(
        e, stackTrace: stack, source: 'KhachHangProvider.add',
        userMessage: 'Không thể thêm gia chủ',
      );
      return null;
    }
  }

  Future<bool> addMultiple(List<KhachHang> khList) async {
    try {
      for (var kh in khList) {
        await _db.insertKhachHang(kh);
      }
      await loadAll();
      return true;
    } catch (e, stack) {
      AppErrorHandler.instance.reportError(
        e, stackTrace: stack, source: 'KhachHangProvider.addMultiple',
        userMessage: 'Không thể nhập danh sách gia chủ',
      );
      return false;
    }
  }

  Future<bool> update(KhachHang kh) async {
    try {
      await _db.updateKhachHang(kh);
      final idx = _list.indexWhere((e) => e.id == kh.id);
      if (idx >= 0) _list[idx] = kh;
      if (_selectedKhach?.id == kh.id) _selectedKhach = kh;
      notifyListeners();
      return true;
    } catch (e, stack) {
      AppErrorHandler.instance.reportError(
        e, stackTrace: stack, source: 'KhachHangProvider.update',
        userMessage: 'Không thể cập nhật gia chủ',
      );
      return false;
    }
  }

  Future<bool> delete(int id) async {
    try {
      await _db.deleteKhachHang(id);
      _list.removeWhere((e) => e.id == id);
      if (_selectedKhach?.id == id) {
        _selectedKhach = null;
        _thanhVienList = [];
      }
      notifyListeners();
      return true;
    } catch (e, stack) {
      AppErrorHandler.instance.reportError(
        e, stackTrace: stack, source: 'KhachHangProvider.delete',
        userMessage: 'Không thể xóa gia chủ',
      );
      return false;
    }
  }

  Future<void> selectKhach(KhachHang? kh) async {
    try {
      _selectedKhach = kh;
      if (kh != null && kh.id != null) {
        _thanhVienList = await _db.getThanhVienByKhachHang(kh.id!);
      } else {
        _thanhVienList = [];
      }
      notifyListeners();
    } catch (e, stack) {
      _thanhVienList = [];
      notifyListeners();
      AppErrorHandler.instance.reportError(
        e, stackTrace: stack, source: 'KhachHangProvider.selectKhach',
      );
    }
  }

  Future<bool> addThanhVien(ThanhVienGiaDinh tv) async {
    try {
      final id = await _db.insertThanhVien(tv);
      _thanhVienList.add(tv.copyWith(id: id));
      notifyListeners();
      return true;
    } catch (e, stack) {
      AppErrorHandler.instance.reportError(
        e, stackTrace: stack, source: 'KhachHangProvider.addThanhVien',
        userMessage: 'Không thể thêm thành viên',
      );
      return false;
    }
  }

  Future<bool> updateThanhVien(ThanhVienGiaDinh tv) async {
    try {
      await _db.updateThanhVien(tv);
      final idx = _thanhVienList.indexWhere((e) => e.id == tv.id);
      if (idx >= 0) _thanhVienList[idx] = tv;
      notifyListeners();
      return true;
    } catch (e, stack) {
      AppErrorHandler.instance.reportError(
        e, stackTrace: stack, source: 'KhachHangProvider.updateThanhVien',
        userMessage: 'Không thể cập nhật thành viên',
      );
      return false;
    }
  }

  Future<bool> deleteThanhVien(int id) async {
    try {
      await _db.deleteThanhVien(id);
      _thanhVienList.removeWhere((e) => e.id == id);
      notifyListeners();
      return true;
    } catch (e, stack) {
      AppErrorHandler.instance.reportError(
        e, stackTrace: stack, source: 'KhachHangProvider.deleteThanhVien',
        userMessage: 'Không thể xóa thành viên',
      );
      return false;
    }
  }
}
