import 'package:audioplayers/audioplayers.dart';

/// Dịch vụ âm thanh cho Phòng Hành Lễ.
/// Quản lý phát âm thanh mõ, chuông, chuỗi hạt.
class RitualAudioService {
  RitualAudioService._();

  static final RitualAudioService _instance = RitualAudioService._();
  static RitualAudioService get instance => _instance;

  static bool enabled = true;

  // Dùng riêng từng player để có thể phát đồng thời
  final AudioPlayer _moPlayer = AudioPlayer();
  final AudioPlayer _chuongPlayer = AudioPlayer();
  final AudioPlayer _hatPlayer = AudioPlayer();

  bool _initialized = false;

  Future<void> init() async {
    if (_initialized) return;
    _initialized = true;
    await _moPlayer.setReleaseMode(ReleaseMode.stop);
    await _chuongPlayer.setReleaseMode(ReleaseMode.stop);
    await _hatPlayer.setReleaseMode(ReleaseMode.stop);
    // Preload sources
    await _moPlayer.setSource(AssetSource('sounds/mo.wav'));
    await _chuongPlayer.setSource(AssetSource('sounds/chuong.wav'));
    await _hatPlayer.setSource(AssetSource('sounds/hat_click.wav'));
  }

  /// Phát tiếng gõ mõ
  Future<void> playMo() async {
    if (!enabled) return;
    try {
      await _moPlayer.stop();
      await _moPlayer.seek(Duration.zero);
      await _moPlayer.resume();
    } catch (_) {}
  }

  /// Phát tiếng chuông
  Future<void> playChuong() async {
    if (!enabled) return;
    try {
      await _chuongPlayer.stop();
      await _chuongPlayer.seek(Duration.zero);
      await _chuongPlayer.resume();
    } catch (_) {}
  }

  /// Phát tiếng lăn hạt chuỗi
  Future<void> playHatClick() async {
    if (!enabled) return;
    try {
      await _hatPlayer.stop();
      await _hatPlayer.seek(Duration.zero);
      await _hatPlayer.resume();
    } catch (_) {}
  }

  Future<void> disposeAll() async {
    await _moPlayer.dispose();
    await _chuongPlayer.dispose();
    await _hatPlayer.dispose();
    _initialized = false;
  }
}
