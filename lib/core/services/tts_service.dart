import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';

enum TtsState { speaking, paused, stopped }

/// Dịch vụ Text-to-Speech dùng TTS của hệ điều hành (miễn phí).
/// Hỗ trợ đọc từng dòng, ngắt nghỉ chậm rãi mô phỏng giọng thầy cúng xướng sớ.
class TtsService {
  TtsService._privateConstructor();
  static final TtsService instance = TtsService._privateConstructor();

  final FlutterTts _tts = FlutterTts();
  bool _initialized = false;
  bool _isSpeaking = false;
  bool _isPaused = false;
  
  // Tông giọng trầm và tốc độ chậm xướng sớ mặc định
  double _rate = 0.38;
  double _volume = 1.0;
  double _pitch = 0.85;

  int _currentLineIndex = 0;
  List<String> _speakLines = [];

  final ValueNotifier<TtsState> stateNotifier = ValueNotifier<TtsState>(TtsState.stopped);
  final ValueNotifier<int> lineIndexNotifier = ValueNotifier<int>(0);

  bool get isSpeaking => _isSpeaking;
  bool get isPaused => _isPaused;
  double get rate => _rate;
  double get volume => _volume;
  double get pitch => _pitch;
  int get currentLineIndex => _currentLineIndex;
  List<String> get activeLines => _speakLines;

  Future<void> init() async {
    if (_initialized) return;
    try {
      await _tts.setLanguage('vi-VN');
      await _tts.setSpeechRate(_rate);
      await _tts.setVolume(_volume);
      await _tts.setPitch(_pitch);

      _tts.setStartHandler(() {
        _isSpeaking = true;
        if (!_isPaused) {
          stateNotifier.value = TtsState.speaking;
        }
      });

      _tts.setCompletionHandler(() async {
        if (_isSpeaking && !_isPaused && _speakLines.isNotEmpty) {
          _currentLineIndex++;
          if (_currentLineIndex < _speakLines.length) {
            lineIndexNotifier.value = _currentLineIndex;
            // Độ trễ 1 giây giữa các dòng tạo nhịp xướng đọc trang trọng
            await Future.delayed(const Duration(milliseconds: 1000));
            _speakCurrentLine();
          } else {
            stop();
          }
        } else if (!_isSpeaking && !_isPaused) {
          stateNotifier.value = TtsState.stopped;
          lineIndexNotifier.value = 0;
        }
      });

      _tts.setCancelHandler(() {
        _isSpeaking = false;
        stateNotifier.value = TtsState.stopped;
        lineIndexNotifier.value = 0;
      });

      _tts.setErrorHandler((msg) {
        _isSpeaking = false;
        stateNotifier.value = TtsState.stopped;
        lineIndexNotifier.value = 0;
        debugPrint('TTS Error: $msg');
      });

      _initialized = true;
    } catch (e) {
      debugPrint('TTS init error: $e');
    }
  }

  /// Đọc chuỗi văn bản thường bằng cách tự tách thành các câu và xướng đọc
  Future<void> speak(String text) async {
    if (text.trim().isEmpty) return;
    final lines = text
        .split(RegExp(r'[\n\.\;\?\!]'))
        .map((l) => l.trim())
        .where((l) => l.isNotEmpty)
        .toList();
    await speakLines(lines);
  }

  /// Đọc danh sách các dòng văn bản (Offline-first & Line-by-Line)
  Future<void> speakLines(List<String> lines) async {
    await init();
    await stop();
    _speakLines = lines;
    _currentLineIndex = 0;
    _isPaused = false;
    _isSpeaking = true;
    stateNotifier.value = TtsState.speaking;
    lineIndexNotifier.value = 0;
    _speakCurrentLine();
  }

  Future<void> _speakCurrentLine() async {
    if (!_isSpeaking || _isPaused) return;
    if (_currentLineIndex >= _speakLines.length) {
      stop();
      return;
    }

    final line = _speakLines[_currentLineIndex];
    final clean = line
        .replaceAll(RegExp(r'[*_#`~]'), '')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();

    if (clean.isEmpty) {
      _currentLineIndex++;
      lineIndexNotifier.value = _currentLineIndex;
      _speakCurrentLine();
      return;
    }

    try {
      await _tts.speak(clean);
    } catch (e) {
      debugPrint('TTS speak line error: $e');
    }
  }

  /// Tạm dừng phát tiếng
  Future<void> pause() async {
    if (!_isSpeaking || _isPaused) return;
    try {
      _isPaused = true;
      await _tts.stop();
      stateNotifier.value = TtsState.paused;
    } catch (e) {
      debugPrint('TTS pause error: $e');
    }
  }

  /// Tiếp tục phát từ dòng đang dở
  Future<void> resume() async {
    if (!_isSpeaking || !_isPaused) return;
    try {
      _isPaused = false;
      stateNotifier.value = TtsState.speaking;
      _speakCurrentLine();
    } catch (e) {
      debugPrint('TTS resume error: $e');
    }
  }

  /// Dừng phát hoàn toàn
  Future<void> stop() async {
    try {
      _isSpeaking = false;
      _isPaused = false;
      _speakLines = [];
      _currentLineIndex = 0;
      await _tts.stop();
      stateNotifier.value = TtsState.stopped;
      lineIndexNotifier.value = 0;
    } catch (_) {}
  }

  Future<void> setRate(double rate) async {
    await init();
    _rate = rate.clamp(0.1, 1.0);
    await _tts.setSpeechRate(_rate);
  }

  Future<void> setVolume(double vol) async {
    await init();
    _volume = vol.clamp(0.0, 1.0);
    await _tts.setVolume(_volume);
  }

  Future<void> setPitch(double pitch) async {
    await init();
    _pitch = pitch.clamp(0.5, 2.0);
    await _tts.setPitch(_pitch);
  }

  Future<void> dispose() async {
    await stop();
  }
}
