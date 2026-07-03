import 'package:flutter/foundation.dart';

import '../../data/local/database_helper.dart';
import '../../data/models/gia_tien.dart';

class GiaTienProvider extends ChangeNotifier {
  final DatabaseHelper _db;

  GiaTienProvider({DatabaseHelper? db}) : _db = db ?? DatabaseHelper.instance;

  List<GiaTien> _list = [];

  List<GiaTien> get list => _list;

  Future<void> loadAll() async {
    try {
      _list = await _db.getAllGiaTien();
      notifyListeners();
    } catch (e) {
      debugPrint('Error loading gia tien: $e');
    }
  }

  Future<void> add(GiaTien gt) async {
    final id = await _db.insertGiaTien(gt);
    _list.add(gt.copyWith(id: id));
    notifyListeners();
  }

  Future<void> update(GiaTien gt) async {
    await _db.updateGiaTien(gt);
    final idx = _list.indexWhere((e) => e.id == gt.id);
    if (idx >= 0) _list[idx] = gt;
    notifyListeners();
  }

  Future<void> delete(int id) async {
    await _db.deleteGiaTien(id);
    _list.removeWhere((e) => e.id == id);
    notifyListeners();
  }
}
