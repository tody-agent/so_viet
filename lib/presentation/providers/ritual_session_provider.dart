import 'dart:async';
import 'package:flutter/foundation.dart';
import '../../core/services/haptic_service.dart';
import '../../core/services/ritual_audio_service.dart';

/// Loại dụng cụ nghi lễ
enum RitualTool { mo, chuoiHat, chuong }

/// Provider quản lý toàn bộ state của Phòng Hành Lễ:
/// - Bật/tắt từng dụng cụ
/// - Timer tự động cho mõ và chuông
/// - Bộ đếm chuỗi hạt
class RitualSessionProvider extends ChangeNotifier {
  // ── Trạng thái bật/tắt dụng cụ ──────────────────────────────────
  final Map<RitualTool, bool> _enabled = {
    RitualTool.mo: true,
    RitualTool.chuoiHat: true,
    RitualTool.chuong: false,
  };

  bool isEnabled(RitualTool tool) => _enabled[tool]!;

  List<RitualTool> get activeTools =>
      RitualTool.values.where((t) => _enabled[t]!).toList();

  void toggleTool(RitualTool tool) {
    _enabled[tool] = !_enabled[tool]!;
    // Nếu tắt, dừng timer tương ứng
    if (!_enabled[tool]!) {
      _stopTimer(tool);
    }
    notifyListeners();
  }

  // ── Mõ ───────────────────────────────────────────────────────────
  int _moTapCount = 0;
  int get moTapCount => _moTapCount;

  // Danh sách tùy chọn thời gian tự động (giây, 0 = tắt)
  static const List<int> autoIntervalOptions = [0, 2, 3, 5, 10, 15, 30, 60];
  int _moAutoInterval = 0; // giây, 0 = tắt auto
  int get moAutoInterval => _moAutoInterval;

  bool get moAutoEnabled => _moAutoInterval > 0;

  Timer? _moTimer;

  void setMoAutoInterval(int seconds) {
    _moAutoInterval = seconds;
    _stopTimer(RitualTool.mo);
    if (seconds > 0 && _enabled[RitualTool.mo]!) {
      _startMoTimer();
    }
    notifyListeners();
  }

  void _startMoTimer() {
    _moTimer = Timer.periodic(Duration(seconds: _moAutoInterval), (_) {
      tapMo();
    });
  }

  Future<void> tapMo() async {
    if (!_enabled[RitualTool.mo]!) return;
    _moTapCount++;
    await HapticService.heavy();
    await RitualAudioService.instance.playMo();
    notifyListeners();
  }

  void resetMoCount() {
    _moTapCount = 0;
    notifyListeners();
  }

  // ── Chuỗi Hạt ────────────────────────────────────────────────────
  static const List<int> beadCountOptions = [18, 27, 54, 108];
  int _totalBeads = 54;
  int get totalBeads => _totalBeads;

  int _currentBead = 0; // số hạt đã lăn trong vòng hiện tại
  int get currentBead => _currentBead;

  int _completedRounds = 0;
  int get completedRounds => _completedRounds;

  void setTotalBeads(int count) {
    _totalBeads = count;
    _currentBead = 0;
    _completedRounds = 0;
    notifyListeners();
  }

  Future<void> rollBead() async {
    if (!_enabled[RitualTool.chuoiHat]!) return;
    await HapticService.selection();
    await RitualAudioService.instance.playHatClick();
    _currentBead++;
    if (_currentBead >= _totalBeads) {
      _currentBead = 0;
      _completedRounds++;
      // Rung mạnh hơn khi hoàn thành 1 vòng
      await HapticService.medium();
    }
    notifyListeners();
  }

  void resetBeads() {
    _currentBead = 0;
    _completedRounds = 0;
    notifyListeners();
  }

  // ── Chuông ────────────────────────────────────────────────────────
  int _chuongTapCount = 0;
  int get chuongTapCount => _chuongTapCount;

  int _chuongAutoInterval = 0;
  int get chuongAutoInterval => _chuongAutoInterval;

  bool get chuongAutoEnabled => _chuongAutoInterval > 0;

  Timer? _chuongTimer;

  void setChuongAutoInterval(int seconds) {
    _chuongAutoInterval = seconds;
    _stopTimer(RitualTool.chuong);
    if (seconds > 0 && _enabled[RitualTool.chuong]!) {
      _startChuongTimer();
    }
    notifyListeners();
  }

  void _startChuongTimer() {
    _chuongTimer = Timer.periodic(Duration(seconds: _chuongAutoInterval), (_) {
      tapChuong();
    });
  }

  Future<void> tapChuong() async {
    if (!_enabled[RitualTool.chuong]!) return;
    _chuongTapCount++;
    await HapticService.medium();
    await RitualAudioService.instance.playChuong();
    notifyListeners();
  }

  void resetChuongCount() {
    _chuongTapCount = 0;
    notifyListeners();
  }

  // ── Tiện ích ──────────────────────────────────────────────────────
  void _stopTimer(RitualTool tool) {
    if (tool == RitualTool.mo) {
      _moTimer?.cancel();
      _moTimer = null;
    } else if (tool == RitualTool.chuong) {
      _chuongTimer?.cancel();
      _chuongTimer = null;
    }
  }

  /// Kết thúc phiên, dừng tất cả timer
  void endSession() {
    _moTimer?.cancel();
    _chuongTimer?.cancel();
    _moTimer = null;
    _chuongTimer = null;
    _moAutoInterval = 0;
    _chuongAutoInterval = 0;
    notifyListeners();
  }

  @override
  void dispose() {
    _moTimer?.cancel();
    _chuongTimer?.cancel();
    super.dispose();
  }
}
