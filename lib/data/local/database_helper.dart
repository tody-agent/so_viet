import 'package:flutter/foundation.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

import '../models/gia_tien.dart';
import '../models/khach_hang.dart';
import '../models/lich_cung.dart';

class DatabaseHelper {
  static bool isTesting = false;
  DatabaseHelper._privateConstructor();
  static final DatabaseHelper instance = DatabaseHelper._privateConstructor();
  static Database? _database;

  Future<Database> get database async {
    _database ??= await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    if (isTesting) {
      return await openDatabase(inMemoryDatabasePath, version: 5, onCreate: _onCreate, onUpgrade: _onUpgrade);
    }
    try {
      final docsDir = await getApplicationDocumentsDirectory();
      final dbPath = join(docsDir.path, 'so_viet_v3.db');
      return await openDatabase(dbPath, version: 5, onCreate: _onCreate, onUpgrade: _onUpgrade);
    } catch (e, stack) {
      debugPrint('═══ DATABASE INIT ERROR ═══');
      debugPrint('Error: $e');
      debugPrint('Stack: $stack');
      // Re-throw — this is a critical error, but it will be caught by
      // runZonedGuarded in main.dart instead of crashing silently.
      rethrow;
    }
  }

  Future _onCreate(Database db, int version) async {
    try {
      await db.execute('''CREATE TABLE gia_tien (
        id INTEGER PRIMARY KEY AUTOINCREMENT, ho_ten TEXT NOT NULL, ten_huy TEXT,
        quan_he TEXT NOT NULL, ngay_sinh TEXT, ngay_mat TEXT,
        ngay_gio_am INTEGER, thang_gio_am INTEGER, noi_an_tang TEXT, ghi_chu TEXT)''');
      await db.execute('''CREATE TABLE so_lich_su (
        id INTEGER PRIMARY KEY AUTOINCREMENT, template_id TEXT NOT NULL,
        ten_so TEXT NOT NULL, khach_hang_id INTEGER, thong_tin_gia_chu TEXT NOT NULL,
        noi_dung_render TEXT NOT NULL, ngay_tao TEXT NOT NULL)''');
      await db.execute('''CREATE TABLE van_khan_yeu_thich (
        id INTEGER PRIMARY KEY AUTOINCREMENT, van_khan_id TEXT NOT NULL UNIQUE, ngay_them TEXT NOT NULL)''');
      await db.execute('''CREATE TABLE khach_hang (
        id INTEGER PRIMARY KEY AUTOINCREMENT, ho_ten_chu TEXT NOT NULL, dia_chi TEXT NOT NULL,
        so_dien_thoai TEXT, nam_sinh_chu TEXT, tuoi TEXT, ghi_chu TEXT,
        ngay_tao TEXT NOT NULL, ngay_lam_le_gan_nhat TEXT,
        ngay_sinh_duong TEXT, ngay_sinh_am TEXT, gio_sinh_am TEXT,
        quoc_gia TEXT DEFAULT 'Việt Nam quốc', tinh_thanh TEXT, quan_huyen TEXT, phuong_xa TEXT, thon_xom TEXT, so_nha TEXT,
        huong_gui TEXT DEFAULT 'đầu vu', dung_dia_chi_cau_truc INTEGER DEFAULT 0,
        ho_ten_tam_linh TEXT, dung_ten_tam_linh INTEGER DEFAULT 0,
        is_ban_khoan INTEGER DEFAULT 0, noi_ban_khoan TEXT, phap_danh_ban_khoan TEXT,
        loai_ban_khoan TEXT, quan_he_ban_khoan TEXT, ghi_chu_ban_khoan TEXT)''');
      await db.execute('''CREATE TABLE thanh_vien (
        id INTEGER PRIMARY KEY AUTOINCREMENT, khach_hang_id INTEGER NOT NULL,
        ho_ten TEXT NOT NULL, quan_he TEXT NOT NULL, nam_sinh TEXT, tuoi TEXT,
        con_song INTEGER DEFAULT 1, ngay_gio_am INTEGER, thang_gio_am INTEGER, ghi_chu TEXT,
        ngay_sinh_duong TEXT, ngay_sinh_am TEXT, gio_sinh_am TEXT,
        ho_ten_tam_linh TEXT, dung_ten_tam_linh INTEGER DEFAULT 0,
        is_ban_khoan INTEGER DEFAULT 0, noi_ban_khoan TEXT, phap_danh_ban_khoan TEXT,
        loai_ban_khoan TEXT, quan_he_ban_khoan TEXT, ghi_chu_ban_khoan TEXT)''');
      await db.execute('CREATE INDEX idx_thanh_vien_khach ON thanh_vien(khach_hang_id)');
      await db.execute('CREATE INDEX idx_khach_hang_ten ON khach_hang(ho_ten_chu)');
      await db.execute('''CREATE TABLE lich_cung (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        khach_hang_id INTEGER NOT NULL,
        ngay_cung TEXT NOT NULL,
        so_template_id TEXT,
        van_khan_id TEXT,
        ghi_chu TEXT)''');
      await db.execute('CREATE INDEX idx_lich_cung_khach ON lich_cung(khach_hang_id)');
      await db.execute('CREATE INDEX idx_lich_cung_ngay ON lich_cung(ngay_cung)');
    } catch (e, stack) {
      debugPrint('═══ DATABASE CREATE ERROR ═══');
      debugPrint('Error: $e');
      debugPrint('Stack: $stack');
      rethrow;
    }
  }

  Future _onUpgrade(Database db, int oldVersion, int newVersion) async {
    // Each migration step is wrapped individually so that one failing step
    // does not block subsequent migrations.
    if (oldVersion < 2) {
      try {
        await db.execute('''CREATE TABLE IF NOT EXISTS khach_hang (
          id INTEGER PRIMARY KEY AUTOINCREMENT, ho_ten_chu TEXT NOT NULL, dia_chi TEXT NOT NULL,
          so_dien_thoai TEXT, nam_sinh_chu TEXT, tuoi TEXT, ghi_chu TEXT,
          ngay_tao TEXT NOT NULL, ngay_lam_le_gan_nhat TEXT)''');
        await db.execute('''CREATE TABLE IF NOT EXISTS thanh_vien (
          id INTEGER PRIMARY KEY AUTOINCREMENT, khach_hang_id INTEGER NOT NULL,
          ho_ten TEXT NOT NULL, quan_he TEXT NOT NULL, nam_sinh TEXT, tuoi TEXT,
          con_song INTEGER DEFAULT 1, ngay_gio_am INTEGER, thang_gio_am INTEGER, ghi_chu TEXT)''');
      } catch (e) {
        debugPrint('Migration v2 error (non-fatal): $e');
      }
    }
    if (oldVersion < 3) {
      await _safeAlterTable(db, 'khach_hang', 'ngay_sinh_duong TEXT');
      await _safeAlterTable(db, 'khach_hang', 'ngay_sinh_am TEXT');
      await _safeAlterTable(db, 'khach_hang', 'gio_sinh_am TEXT');
      await _safeAlterTable(db, 'thanh_vien', 'ngay_sinh_duong TEXT');
      await _safeAlterTable(db, 'thanh_vien', 'ngay_sinh_am TEXT');
      await _safeAlterTable(db, 'thanh_vien', 'gio_sinh_am TEXT');
    }
    if (oldVersion < 4) {
      try {
        await db.execute('''CREATE TABLE IF NOT EXISTS lich_cung (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          khach_hang_id INTEGER NOT NULL,
          ngay_cung TEXT NOT NULL,
          so_template_id TEXT,
          van_khan_id TEXT,
          ghi_chu TEXT)''');
        await db.execute('CREATE INDEX IF NOT EXISTS idx_lich_cung_khach ON lich_cung(khach_hang_id)');
        await db.execute('CREATE INDEX IF NOT EXISTS idx_lich_cung_ngay ON lich_cung(ngay_cung)');
      } catch (e) {
        debugPrint('Migration v4 error (non-fatal): $e');
      }
    }
    if (oldVersion < 5) {
      // Add structured address columns to khach_hang
      await _safeAlterTable(db, 'khach_hang', "quoc_gia TEXT DEFAULT 'Việt Nam quốc'");
      await _safeAlterTable(db, 'khach_hang', 'tinh_thanh TEXT');
      await _safeAlterTable(db, 'khach_hang', 'quan_huyen TEXT');
      await _safeAlterTable(db, 'khach_hang', 'phuong_xa TEXT');
      await _safeAlterTable(db, 'khach_hang', 'thon_xom TEXT');
      await _safeAlterTable(db, 'khach_hang', 'so_nha TEXT');
      await _safeAlterTable(db, 'khach_hang', "huong_gui TEXT DEFAULT 'đầu vu'");
      await _safeAlterTable(db, 'khach_hang', 'dung_dia_chi_cau_truc INTEGER DEFAULT 0');
      
      // Add spiritual & ban khoan columns to khach_hang
      await _safeAlterTable(db, 'khach_hang', 'ho_ten_tam_linh TEXT');
      await _safeAlterTable(db, 'khach_hang', 'dung_ten_tam_linh INTEGER DEFAULT 0');
      await _safeAlterTable(db, 'khach_hang', 'is_ban_khoan INTEGER DEFAULT 0');
      await _safeAlterTable(db, 'khach_hang', 'noi_ban_khoan TEXT');
      await _safeAlterTable(db, 'khach_hang', 'phap_danh_ban_khoan TEXT');
      await _safeAlterTable(db, 'khach_hang', 'loai_ban_khoan TEXT');
      await _safeAlterTable(db, 'khach_hang', 'quan_he_ban_khoan TEXT');
      await _safeAlterTable(db, 'khach_hang', 'ghi_chu_ban_khoan TEXT');

      // Add spiritual & ban khoan columns to thanh_vien
      await _safeAlterTable(db, 'thanh_vien', 'ho_ten_tam_linh TEXT');
      await _safeAlterTable(db, 'thanh_vien', 'dung_ten_tam_linh INTEGER DEFAULT 0');
      await _safeAlterTable(db, 'thanh_vien', 'is_ban_khoan INTEGER DEFAULT 0');
      await _safeAlterTable(db, 'thanh_vien', 'noi_ban_khoan TEXT');
      await _safeAlterTable(db, 'thanh_vien', 'phap_danh_ban_khoan TEXT');
      await _safeAlterTable(db, 'thanh_vien', 'loai_ban_khoan TEXT');
      await _safeAlterTable(db, 'thanh_vien', 'quan_he_ban_khoan TEXT');
      await _safeAlterTable(db, 'thanh_vien', 'ghi_chu_ban_khoan TEXT');
    }
  }

  /// Safely add a column — silently ignores "duplicate column" errors
  /// that happen when migration runs on a DB that already has the column.
  Future<void> _safeAlterTable(Database db, String table, String columnDef) async {
    try {
      await db.execute('ALTER TABLE $table ADD COLUMN $columnDef');
    } catch (e) {
      // "duplicate column name" is expected when re-running migration
      final msg = e.toString().toLowerCase();
      if (!msg.contains('duplicate column')) {
        debugPrint('ALTER TABLE $table ADD $columnDef failed: $e');
      }
    }
  }

  // GIA TIEN
  Future<int> insertGiaTien(GiaTien gt) async => (await database).insert('gia_tien', gt.toMap());
  Future<List<GiaTien>> getAllGiaTien() async {
    final maps = await (await database).query('gia_tien', orderBy: 'thang_gio_am ASC, ngay_gio_am ASC');
    return maps.map((m) => GiaTien.fromMap(m)).toList();
  }
  Future<int> updateGiaTien(GiaTien gt) async =>
      (await database).update('gia_tien', gt.toMap(), where: 'id = ?', whereArgs: [gt.id]);
  Future<int> deleteGiaTien(int id) async =>
      (await database).delete('gia_tien', where: 'id = ?', whereArgs: [id]);

  // KHACH HANG
  Future<int> insertKhachHang(KhachHang kh) async =>
      (await database).insert('khach_hang', kh.toMap());

  Future<List<KhachHang>> getAllKhachHang({String? searchKeyword}) async {
    final db = await database;
    final maps = searchKeyword == null || searchKeyword.isEmpty
        ? await db.query('khach_hang', orderBy: 'ngay_tao DESC')
        : await db.query('khach_hang',
            where: 'ho_ten_chu LIKE ? OR dia_chi LIKE ? OR so_dien_thoai LIKE ?',
            whereArgs: ['%$searchKeyword%', '%$searchKeyword%', '%$searchKeyword%'],
            orderBy: 'ngay_tao DESC');
    return maps.map((m) => KhachHang.fromMap(m)).toList();
  }

  Future<KhachHang?> getKhachHangById(int id) async {
    final maps = await (await database).query('khach_hang', where: 'id = ?', whereArgs: [id]);
    if (maps.isEmpty) return null;
    return KhachHang.fromMap(maps.first);
  }

  Future<int> updateKhachHang(KhachHang kh) async =>
      (await database).update('khach_hang', kh.toMap(), where: 'id = ?', whereArgs: [kh.id]);

  Future<int> deleteKhachHang(int id) async {
    final db = await database;
    await db.delete('thanh_vien', where: 'khach_hang_id = ?', whereArgs: [id]);
    await db.delete('lich_cung', where: 'khach_hang_id = ?', whereArgs: [id]);
    return await db.delete('khach_hang', where: 'id = ?', whereArgs: [id]);
  }

  Future<int> countKhachHang() async {
    final result = await (await database).rawQuery('SELECT COUNT(*) as cnt FROM khach_hang');
    return (result.first['cnt'] as int?) ?? 0;
  }

  // THANH VIEN
  Future<int> insertThanhVien(ThanhVienGiaDinh tv) async =>
      (await database).insert('thanh_vien', tv.toMap());

  Future<List<ThanhVienGiaDinh>> getThanhVienByKhachHang(int khachHangId) async {
    final maps = await (await database).query('thanh_vien',
        where: 'khach_hang_id = ?', whereArgs: [khachHangId],
        orderBy: 'con_song DESC, id ASC');
    return maps.map((m) => ThanhVienGiaDinh.fromMap(m)).toList();
  }

  Future<int> updateThanhVien(ThanhVienGiaDinh tv) async =>
      (await database).update('thanh_vien', tv.toMap(), where: 'id = ?', whereArgs: [tv.id]);

  Future<int> deleteThanhVien(int id) async =>
      (await database).delete('thanh_vien', where: 'id = ?', whereArgs: [id]);

  // FAVORITES
  Future<bool> toggleFavoriteVanKhan(String vanKhanId) async {
    final db = await database;
    final exists = await db.query('van_khan_yeu_thich', where: 'van_khan_id = ?', whereArgs: [vanKhanId]);
    if (exists.isNotEmpty) {
      await db.delete('van_khan_yeu_thich', where: 'van_khan_id = ?', whereArgs: [vanKhanId]);
      return false;
    }
    await db.insert('van_khan_yeu_thich', {
      'van_khan_id': vanKhanId,
      'ngay_them': DateTime.now().toIso8601String(),
    });
    return true;
  }

  Future<List<String>> getFavoriteVanKhanIds() async {
    final rows = await (await database).query('van_khan_yeu_thich');
    return rows.map((r) => r['van_khan_id'] as String).toList();
  }

  // SO LICH SU
  Future<int> insertSoLichSu(Map<String, dynamic> data) async =>
      (await database).insert('so_lich_su', data);

  Future<List<Map<String, dynamic>>> getSoLichSu({int? khachHangId}) async {
    final db = await database;
    if (khachHangId != null) {
      return await db.query('so_lich_su',
          where: 'khach_hang_id = ?', whereArgs: [khachHangId], orderBy: 'ngay_tao DESC');
    }
    return await db.query('so_lich_su', orderBy: 'ngay_tao DESC');
  }

  // LICH CUNG
  Future<int> insertLichCung(LichCung lc) async =>
      (await database).insert('lich_cung', lc.toMap());

  Future<int> updateLichCung(LichCung lc) async =>
      (await database).update('lich_cung', lc.toMap(), where: 'id = ?', whereArgs: [lc.id]);

  Future<int> deleteLichCung(int id) async =>
      (await database).delete('lich_cung', where: 'id = ?', whereArgs: [id]);

  Future<List<LichCung>> getLichCungByKhachHang(int khachHangId) async {
    final db = await database;
    final maps = await db.rawQuery('''
      SELECT lc.*, kh.ho_ten_chu, kh.dia_chi
      FROM lich_cung lc
      INNER JOIN khach_hang kh ON lc.khach_hang_id = kh.id
      WHERE lc.khach_hang_id = ?
      ORDER BY lc.ngay_cung ASC
    ''', [khachHangId]);
    return maps.map((m) => LichCung.fromMap(m)).toList();
  }

  Future<List<LichCung>> getUpcomingLichCung(DateTime from, DateTime to) async {
    final db = await database;
    final maps = await db.rawQuery('''
      SELECT lc.*, kh.ho_ten_chu, kh.dia_chi
      FROM lich_cung lc
      INNER JOIN khach_hang kh ON lc.khach_hang_id = kh.id
      WHERE lc.ngay_cung >= ? AND lc.ngay_cung <= ?
      ORDER BY lc.ngay_cung ASC
    ''', [from.toIso8601String(), to.toIso8601String()]);
    return maps.map((m) => LichCung.fromMap(m)).toList();
  }
}
