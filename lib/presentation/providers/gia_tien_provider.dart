import 'package:flutter/foundation.dart';

import '../../core/error/app_error_handler.dart';
import '../../data/local/database_helper.dart';
import '../../data/models/gia_tien.dart';

class GiaTienProvider extends ChangeNotifier {
  final DatabaseHelper _db;

  GiaTienProvider({DatabaseHelper? db}) : _db = db ?? DatabaseHelper.instance;

  List<GiaTien> _list = [];
  String? _errorMessage;

  List<GiaTien> get list => _list;
  String? get errorMessage => _errorMessage;

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  Future<void> loadAll() async {
    try {
      _errorMessage = null;
      _list = await _db.getAllGiaTien();
      notifyListeners();
    } catch (e, stack) {
      _errorMessage = 'Không thể tải danh sách gia tiên';
      notifyListeners();
      AppErrorHandler.instance.reportError(
        e, stackTrace: stack, source: 'GiaTienProvider.loadAll',
      );
    }
  }

  Future<bool> add(GiaTien gt) async {
    try {
      final id = await _db.insertGiaTien(gt);
      _list.add(gt.copyWith(id: id));
      notifyListeners();
      return true;
    } catch (e, stack) {
      AppErrorHandler.instance.reportError(
        e, stackTrace: stack, source: 'GiaTienProvider.add',
        userMessage: 'Không thể thêm gia tiên',
      );
      return false;
    }
  }

  Future<bool> update(GiaTien gt) async {
    try {
      await _db.updateGiaTien(gt);
      final idx = _list.indexWhere((e) => e.id == gt.id);
      if (idx >= 0) _list[idx] = gt;
      notifyListeners();
      return true;
    } catch (e, stack) {
      AppErrorHandler.instance.reportError(
        e, stackTrace: stack, source: 'GiaTienProvider.update',
        userMessage: 'Không thể cập nhật gia tiên',
      );
      return false;
    }
  }

  Future<bool> delete(int id) async {
    try {
      await _db.deleteGiaTien(id);
      _list.removeWhere((e) => e.id == id);
      notifyListeners();
      return true;
    } catch (e, stack) {
      AppErrorHandler.instance.reportError(
        e, stackTrace: stack, source: 'GiaTienProvider.delete',
        userMessage: 'Không thể xóa gia tiên',
      );
      return false;
    }
  }
}
