import 'package:flutter/foundation.dart';

import '../../core/error/app_error_handler.dart';
import '../../data/datasources/van_khan_data.dart';
import '../../data/local/database_helper.dart';
import '../../data/models/van_khan.dart';

class VanKhanProvider extends ChangeNotifier {
  final DatabaseHelper _db;

  VanKhanProvider({DatabaseHelper? db}) : _db = db ?? DatabaseHelper.instance;

  String _searchKeyword = '';
  String? _selectedCategory;
  Set<String> _favorites = {};
  String? _errorMessage;

  String get searchKeyword => _searchKeyword;
  String? get selectedCategory => _selectedCategory;
  Set<String> get favorites => _favorites;
  String? get errorMessage => _errorMessage;

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  List<VanKhan> get filteredList {
    try {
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
    } catch (e, stack) {
      AppErrorHandler.instance.reportError(
        e, stackTrace: stack, source: 'VanKhanProvider.filteredList',
      );
      return [];
    }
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
    try {
      final ids = await _db.getFavoriteVanKhanIds();
      _favorites = ids.toSet();
      notifyListeners();
    } catch (e, stack) {
      _errorMessage = 'Không thể tải danh sách yêu thích';
      notifyListeners();
      AppErrorHandler.instance.reportError(
        e, stackTrace: stack, source: 'VanKhanProvider.loadFavorites',
      );
    }
  }

  Future<bool> toggleFavorite(String id) async {
    try {
      final isFav = await _db.toggleFavoriteVanKhan(id);
      if (isFav) {
        _favorites.add(id);
      } else {
        _favorites.remove(id);
      }
      notifyListeners();
      return true;
    } catch (e, stack) {
      AppErrorHandler.instance.reportError(
        e, stackTrace: stack, source: 'VanKhanProvider.toggleFavorite',
        userMessage: 'Không thể cập nhật yêu thích',
      );
      return false;
    }
  }

  bool isFavorite(String id) => _favorites.contains(id);
}
