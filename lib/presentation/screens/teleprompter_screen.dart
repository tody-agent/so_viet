import 'package:flutter/material.dart';
import '../../core/services/tts_service.dart';
import '../../core/theme/app_colors.dart';

class TeleprompterScreen extends StatefulWidget {
  final String title;
  final List<String> lines;

  const TeleprompterScreen({
    super.key,
    required this.title,
    required this.lines,
  });

  @override
  State<TeleprompterScreen> createState() => _TeleprompterScreenState();
}

class _TeleprompterScreenState extends State<TeleprompterScreen> {
  final ScrollController _scrollController = ScrollController();
  late List<GlobalKey> _lineKeys;
  double _fontSize = 24.0;
  double _speed = 0.38;

  @override
  void initState() {
    super.initState();
    _lineKeys = List.generate(widget.lines.length, (_) => GlobalKey());
    _speed = TtsService.instance.rate;

    // Lắng nghe dòng đọc để tự động cuộn trang
    TtsService.instance.lineIndexNotifier.addListener(_onLineChanged);
    
    // Tự động phát khi mở màn hình
    WidgetsBinding.instance.addPostFrameCallback((_) {
      TtsService.instance.speakLines(widget.lines);
    });
  }

  @override
  void dispose() {
    TtsService.instance.lineIndexNotifier.removeListener(_onLineChanged);
    TtsService.instance.stop();
    _scrollController.dispose();
    super.dispose();
  }

  void _onLineChanged() {
    final idx = TtsService.instance.lineIndexNotifier.value;
    if (idx >= 0 && idx < _lineKeys.length) {
      final context = _lineKeys[idx].currentContext;
      if (context != null) {
        Scrollable.ensureVisible(
          context,
          duration: const Duration(milliseconds: 600),
          curve: Curves.easeInOut,
          alignment: 0.4, // Căn giữa dòng đang đọc hơi lệch lên trên một chút để dễ nhìn
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E1E1E), // Nền tối tối tối giản kiểu sân khấu
      appBar: AppBar(
        backgroundColor: const Color(0xFF121212),
        foregroundColor: Colors.white,
        title: Text(widget.title),
        actions: [
          IconButton(
            icon: const Icon(Icons.text_fields),
            onPressed: _changeFontSize,
            tooltip: 'Thay đổi cỡ chữ',
          ),
        ],
      ),
      body: Column(
        children: [
          // Vùng hiển thị văn bản cuộn nhắc chữ
          Expanded(
            child: ValueListenableBuilder<int>(
              valueListenable: TtsService.instance.lineIndexNotifier,
              builder: (context, activeIndex, _) {
                return ListView.builder(
                  controller: _scrollController,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 120),
                  itemCount: widget.lines.length,
                  itemBuilder: (context, index) {
                    final isActive = index == activeIndex;
                    final lineText = widget.lines[index];

                    return Padding(
                      key: _lineKeys[index],
                      padding: const EdgeInsets.symmetric(vertical: 14.0),
                      child: Text(
                        lineText,
                        style: TextStyle(
                          fontSize: _fontSize,
                          height: 1.6,
                          fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
                          color: isActive
                              ? AppColors.secondary // Màu vàng kim nổi bật dòng đang đọc
                              : Colors.white.withOpacity(0.4), // Các dòng khác mờ đi
                        ),
                        textAlign: TextAlign.center,
                      ),
                    );
                  },
                );
              },
            ),
          ),
          // Bảng điều khiển TTS
          _buildControlPanel(),
        ],
      ),
    );
  }

  /// Bảng điều khiển Play / Pause / Stop và Tốc độ
  Widget _buildControlPanel() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: const BoxDecoration(
        color: Color(0xFF121212),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Điều khiển phát nhạc
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // Nút Stop
              IconButton.filledTonal(
                onPressed: () {
                  TtsService.instance.stop();
                  Navigator.of(context).pop();
                },
                icon: const Icon(Icons.stop, color: Colors.white, size: 28),
                style: IconButton.styleFrom(
                  backgroundColor: Colors.white.withOpacity(0.1),
                  padding: const EdgeInsets.all(12),
                ),
                tooltip: 'Dừng lại & Đóng',
              ),
              // Nút Play / Pause / Resume
              ValueListenableBuilder<TtsState>(
                valueListenable: TtsService.instance.stateNotifier,
                builder: (context, state, _) {
                  final isSpeaking = state == TtsState.speaking;
                  return IconButton.filled(
                    onPressed: () {
                      if (isSpeaking) {
                        TtsService.instance.pause();
                      } else if (state == TtsState.paused) {
                        TtsService.instance.resume();
                      } else {
                        TtsService.instance.speakLines(widget.lines);
                      }
                    },
                    icon: Icon(
                      isSpeaking ? Icons.pause : Icons.play_arrow,
                      color: AppColors.textDark,
                      size: 36,
                    ),
                    style: IconButton.styleFrom(
                      backgroundColor: AppColors.secondary,
                      padding: const EdgeInsets.all(16),
                    ),
                    tooltip: isSpeaking ? 'Tạm dừng' : 'Tiếp tục đọc',
                  );
                },
              ),
              // Indicator nhịp
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.music_note, color: AppColors.secondary, size: 16),
                    const SizedBox(width: 6),
                    ValueListenableBuilder<TtsState>(
                      valueListenable: TtsService.instance.stateNotifier,
                      builder: (context, state, _) {
                        final label = switch (state) {
                          TtsState.speaking => 'Đang xướng',
                          TtsState.paused => 'Tạm dừng',
                          TtsState.stopped => 'Đã dừng',
                        };
                        return Text(
                          label,
                          style: const TextStyle(color: Colors.white, fontSize: 13),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Thanh trượt tốc độ xướng
          Row(
            children: [
              const Icon(Icons.speed, color: Colors.white60, size: 18),
              const SizedBox(width: 8),
              const Text('Tốc độ xướng', style: TextStyle(color: Colors.white70, fontSize: 13)),
              Expanded(
                child: Slider(
                  value: _speed,
                  min: 0.1,
                  max: 0.8,
                  activeColor: AppColors.secondary,
                  inactiveColor: Colors.white24,
                  onChanged: (v) {
                    setState(() => _speed = v);
                    TtsService.instance.setRate(v);
                  },
                ),
              ),
              Text(
                '${(_speed * 100).toInt()}%',
                style: const TextStyle(color: Colors.white70, fontSize: 13),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// Dialog tùy chỉnh cỡ chữ nhắc chữ
  void _changeFontSize() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1E1E1E),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Cỡ chữ hiển thị',
                    style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const Icon(Icons.text_fields, color: Colors.white54, size: 18),
                      Expanded(
                        child: Slider(
                          value: _fontSize,
                          min: 16,
                          max: 38,
                          divisions: 11,
                          activeColor: AppColors.secondary,
                          inactiveColor: Colors.white24,
                          onChanged: (v) {
                            setModalState(() => _fontSize = v);
                            setState(() => _fontSize = v);
                          },
                        ),
                      ),
                      Text(
                        '${_fontSize.toInt()} px',
                        style: const TextStyle(color: Colors.white70),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
