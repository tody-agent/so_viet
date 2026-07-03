import 'package:flutter/foundation.dart';

import '../../data/datasources/van_khan_data.dart';
import '../../data/local/database_helper.dart';
import '../../data/models/van_khan.dart';

class VanKhanProvider extends ChangeNotifier {
  final DatabaseHelper _db;

  VanKhanProvider({DatabaseHelper? db}) : _db = db ?? DatabaseHelper.instance;

  String _searchKeyword = '';
  String? _selectedCategory;
  Set<String> _favorites = {};

  String get searchKeyword => _searchKeyword;
  String? get selectedCategory => _selectedCategory;
  Set<String> get favorites => _favorites;

  List<VanKhan> get filteredList {
    Iterable<VanKhan> list = VanKhanData.all;
    if (_selectedCategory != null) {
      list = list.where((vk) => vk.phanLoai == _selectedCategory);
    }
    if (_searchKeyword.isNotEmpty) {
      final k = _searchKeyword.toLowerCase();
      list = list.where((vk) =>
          vk.tenBai.toLowerCase().contains(k) ||
          vk.noiDung.toLowerCase().contains(k));
    }
    return list.toList();
  }

  void setSearchKeyword(String k) {
    _searchKeyword = k;
    notifyListeners();
  }

  void setCategory(String? cat) {
    _selectedCategory = cat;
    notifyListeners();
  }

  Future<void> loadFavorites() async {
    final ids = await _db.getFavoriteVanKhanIds();
    _favorites = ids.toSet();
    notifyListeners();
  }

  Future<void> toggleFavorite(String id) async {
    final isFav = await _db.toggleFavoriteVanKhan(id);
    if (isFav) {
      _favorites.add(id);
    } else {
      _favorites.remove(id);
    }
    notifyListeners();
  }

  bool isFavorite(String id) => _favorites.contains(id);
}
