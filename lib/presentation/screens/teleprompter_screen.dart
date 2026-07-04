import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/services/tts_service.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/van_khan_parser.dart';
import '../../data/models/khach_hang.dart';
import '../../data/models/van_khan.dart';
import '../providers/khach_hang_provider.dart';
import '../providers/lich_am_provider.dart';
import 'khach_hang/khach_hang_edit_screen.dart';

class TeleprompterScreen extends StatefulWidget {
  final VanKhan? vanKhan;
  final KhachHang? initialSelectedGiaChu;
  final Set<int> initialSelectedMemberIds;
  final String? title;
  final List<String>? lines;

  const TeleprompterScreen({
    super.key,
    this.vanKhan,
    this.initialSelectedGiaChu,
    this.initialSelectedMemberIds = const {},
    this.title,
    this.lines,
  });

  @override
  State<TeleprompterScreen> createState() => _TeleprompterScreenState();
}

class _TeleprompterScreenState extends State<TeleprompterScreen> {
  final ScrollController _scrollController = ScrollController();
  List<GlobalKey> _lineKeys = [];
  double _fontSize = 24.0;
  double _speed = 0.38;

  KhachHang? _selectedGiaChu;
  final Set<int> _selectedMemberIds = {};
  List<String> _lines = [];

  @override
  void initState() {
    super.initState();
    _selectedGiaChu = widget.initialSelectedGiaChu;
    _selectedMemberIds.addAll(widget.initialSelectedMemberIds);
    _speed = TtsService.instance.rate;

    _updateLinesAndSpeak(init: true);

    // Lắng nghe dòng đọc để tự động cuộn trang
    TtsService.instance.lineIndexNotifier.addListener(_onLineChanged);
  }

  @override
  void dispose() {
    TtsService.instance.lineIndexNotifier.removeListener(_onLineChanged);
    TtsService.instance.stop();
    _scrollController.dispose();
    super.dispose();
  }

  void _updateLinesAndSpeak({bool init = false}) {
    if (widget.vanKhan == null) {
      setState(() {
        _lines = widget.lines ?? [];
        _lineKeys = List.generate(_lines.length, (_) => GlobalKey());
      });
      if (!init) {
        TtsService.instance.stop();
      }
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          TtsService.instance.speakLines(_lines);
        }
      });
      return;
    }

    final khachHangProvider = context.read<KhachHangProvider>();
    final lunarInfo = context.read<LichAmProvider>().currentLunarInfo;

    final parsedContent = VanKhanParser.parse(
      rawContent: widget.vanKhan!.noiDung,
      khachHang: _selectedGiaChu,
      selectedMembers: _selectedGiaChu == null
          ? []
          : khachHangProvider.thanhVienList
              .where((tv) => _selectedMemberIds.contains(tv.id))
              .toList(),
      lunarInfo: lunarInfo,
    );

    setState(() {
      _lines = parsedContent
          .split('\n')
          .map((l) => l.trim())
          .where((l) => l.isNotEmpty)
          .toList();
      _lineKeys = List.generate(_lines.length, (_) => GlobalKey());
    });

    if (!init) {
      TtsService.instance.stop();
    }

    // Tự động phát khi đổi hoặc mở màn hình
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        TtsService.instance.speakLines(_lines);
      }
    });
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
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        if (didPop) return;
        TtsService.instance.stop();
        Navigator.of(context).pop({
          'selectedGiaChu': _selectedGiaChu,
          'selectedMemberIds': _selectedMemberIds,
        });
      },
      child: Scaffold(
        backgroundColor: const Color(0xFF1E1E1E), // Nền tối tối tối giản kiểu sân khấu
        appBar: AppBar(
          backgroundColor: const Color(0xFF121212),
          foregroundColor: Colors.white,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              TtsService.instance.stop();
              Navigator.of(context).pop({
                'selectedGiaChu': _selectedGiaChu,
                'selectedMemberIds': _selectedMemberIds,
              });
            },
          ),
          title: Text(widget.vanKhan?.tenBai ?? widget.title ?? ''),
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
                    itemCount: _lines.length,
                    itemBuilder: (context, index) {
                      final isActive = index == activeIndex;
                      final lineText = _lines[index];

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
      ),
    );
  }

  /// Bảng điều khiển Play / Pause / Stop và Tốc độ
  Widget _buildControlPanel() {
    final isVi = Localizations.localeOf(context).languageCode == 'vi';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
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
          // Trạng thái đọc (Centered status label)
          ValueListenableBuilder<TtsState>(
            valueListenable: TtsService.instance.stateNotifier,
            builder: (context, state, _) {
              final label = switch (state) {
                TtsState.speaking => isVi ? 'Đang xướng' : 'Chanting...',
                TtsState.paused => isVi ? 'Tạm dừng' : 'Paused',
                TtsState.stopped => isVi ? 'Đã dừng' : 'Stopped',
              };
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      state == TtsState.speaking ? Icons.volume_up : Icons.volume_off,
                      color: state == TtsState.speaking ? AppColors.secondary : Colors.white54,
                      size: 14,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      label,
                      style: const TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              );
            },
          ),
          const SizedBox(height: 16),
          
          // Bộ nút điều khiển cân đối
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // Nút Stop
              IconButton.filledTonal(
                onPressed: () {
                  TtsService.instance.stop();
                  Navigator.of(context).pop({
                    'selectedGiaChu': _selectedGiaChu,
                    'selectedMemberIds': _selectedMemberIds,
                  });
                },
                icon: const Icon(Icons.stop, color: Colors.white, size: 24),
                style: IconButton.styleFrom(
                  backgroundColor: Colors.white.withOpacity(0.1),
                  padding: const EdgeInsets.all(12),
                ),
                tooltip: isVi ? 'Dừng lại & Đóng' : 'Stop & Close',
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
                        TtsService.instance.speakLines(_lines);
                      }
                    },
                    icon: Icon(
                      isSpeaking ? Icons.pause : Icons.play_arrow,
                      color: AppColors.textDark,
                      size: 32,
                    ),
                    style: IconButton.styleFrom(
                      backgroundColor: AppColors.secondary,
                      padding: const EdgeInsets.all(16),
                    ),
                    tooltip: isSpeaking ? (isVi ? 'Tạm dừng' : 'Pause') : (isVi ? 'Tiếp tục đọc' : 'Resume'),
                  );
                },
              ),
              
              // Nút chọn gia chủ trực tiếp khi đang đọc
              if (widget.vanKhan != null)
                IconButton.filledTonal(
                  onPressed: _showDevoteeSelectorBottomSheet,
                  icon: const Icon(Icons.people_alt, color: Colors.white, size: 24),
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.white.withOpacity(0.1),
                    padding: const EdgeInsets.all(12),
                  ),
                  tooltip: isVi ? 'Chọn gia chủ' : 'Select Devotee',
                )
              else
                const SizedBox(width: 48), // Spacer to keep layout balanced
            ],
          ),
          const SizedBox(height: 16),
          // Thanh trượt tốc độ xướng
          Row(
            children: [
              const Icon(Icons.speed, color: Colors.white60, size: 18),
              const SizedBox(width: 8),
              Text(isVi ? 'Tốc độ xướng' : 'Speech rate', style: const TextStyle(color: Colors.white70, fontSize: 13)),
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

  String _getLocalizedRelation(String rel, bool isVi) {
    switch (rel) {
      case 'Chủ hộ': return isVi ? 'Chủ hộ' : 'Head of Household';
      case 'Chồng': return isVi ? 'Chồng' : 'Husband';
      case 'Vợ': return isVi ? 'Vợ' : 'Wife';
      case 'Con trai': return isVi ? 'Con trai' : 'Son';
      case 'Con gái': return isVi ? 'Con gái' : 'Daughter';
      case 'Cha': return isVi ? 'Cha' : 'Father';
      case 'Mẹ': return isVi ? 'Mẹ' : 'Mother';
      case 'Cha vợ / Cha chồng': return isVi ? 'Cha vợ / Cha chồng' : 'Father-in-law';
      case 'Mẹ vợ / Mẹ chồng': return isVi ? 'Mẹ vợ / Mẹ chồng' : 'Mother-in-law';
      case 'Anh trai': return isVi ? 'Anh trai' : 'Older Brother';
      case 'Chị gái': return isVi ? 'Chị gái' : 'Older Sister';
      case 'Em trai': return isVi ? 'Em trai' : 'Younger Brother';
      case 'Em gái': return isVi ? 'Em gái' : 'Younger Sister';
      case 'Cháu nội': return isVi ? 'Cháu nội' : 'Paternal Grandchild';
      case 'Cháu ngoại': return isVi ? 'Cháu ngoại' : 'Maternal Grandchild';
      case 'Ông nội': return isVi ? 'Ông nội' : 'Paternal Grandfather';
      case 'Bà nội': return isVi ? 'Bà nội' : 'Paternal Grandmother';
      case 'Ông ngoại': return isVi ? 'Ông ngoại' : 'Maternal Grandfather';
      case 'Bà ngoại': return isVi ? 'Bà ngoại' : 'Maternal Grandmother';
      case 'Cụ ông': return isVi ? 'Cụ ông' : 'Great-grandfather';
      case 'Cụ bà': return isVi ? 'Cụ bà' : 'Great-grandmother';
      case 'Cha (đã mất)': return isVi ? 'Cha (đã mất)' : 'Father (deceased)';
      case 'Mẹ (đã mất)': return isVi ? 'Mẹ (đã mất)' : 'Mother (deceased)';
      case 'Anh chị (đã mất)': return isVi ? 'Anh chị (đã mất)' : 'Sibling (deceased)';
      case 'Tổ tiên': return isVi ? 'Tổ tiên' : 'Ancestors';
      default: return isVi ? 'Khác' : 'Other';
    }
  }

  void _showDevoteeSelectorBottomSheet() {
    final isVi = Localizations.localeOf(context).languageCode == 'vi';
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1E1E1E), // Nền tối cùng tone nhắc chữ
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
      ),
      isScrollControlled: true,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            final khachHangProvider = context.watch<KhachHangProvider>();
            
            return Padding(
              padding: EdgeInsets.only(
                left: 16,
                right: 16,
                top: 16,
                bottom: MediaQuery.of(context).viewInsets.bottom + 24,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        isVi ? 'Chọn gia chủ' : 'Select devotee',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.person_add_alt_1_rounded, color: AppColors.secondary),
                        tooltip: isVi ? 'Thêm gia chủ mới' : 'Add new devotee',
                        onPressed: () async {
                          final newKh = await Navigator.of(context).push<KhachHang?>(
                            MaterialPageRoute(
                              builder: (_) => const KhachHangEditScreen(),
                            ),
                          );
                          if (newKh != null && mounted) {
                            setModalState(() {
                              _selectedGiaChu = newKh;
                              _selectedMemberIds.clear();
                            });
                            await khachHangProvider.selectKhach(newKh);
                            setModalState(() {
                              for (final tv in khachHangProvider.thanhVienList) {
                                if (tv.conSong && tv.id != null) {
                                  _selectedMemberIds.add(tv.id!);
                                }
                              }
                            });
                            _updateLinesAndSpeak();
                          }
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  if (khachHangProvider.list.isEmpty) ...[
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.amber.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        children: [
                          Text(
                            isVi
                                ? 'Chưa có gia chủ trong danh sách. Vui lòng thêm gia chủ mới.'
                                : 'No devotees in list. Please add a new devotee.',
                            style: const TextStyle(color: Colors.white70, fontSize: 13, height: 1.4),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 8),
                          ElevatedButton.icon(
                            onPressed: () async {
                              final newKh = await Navigator.of(context).push<KhachHang?>(
                                MaterialPageRoute(
                                  builder: (_) => const KhachHangEditScreen(),
                                ),
                              );
                              if (newKh != null && mounted) {
                                setModalState(() {
                                  _selectedGiaChu = newKh;
                                  _selectedMemberIds.clear();
                                });
                                await khachHangProvider.selectKhach(newKh);
                                setModalState(() {
                                  for (final tv in khachHangProvider.thanhVienList) {
                                    if (tv.conSong && tv.id != null) {
                                      _selectedMemberIds.add(tv.id!);
                                    }
                                  }
                                });
                                _updateLinesAndSpeak();
                              }
                            },
                            icon: const Icon(Icons.add),
                            label: Text(isVi ? 'Thêm gia chủ' : 'Add devotee'),
                          ),
                        ],
                      ),
                    ),
                  ] else ...[
                    DropdownButtonFormField<KhachHang?>(
                      dropdownColor: const Color(0xFF1E1E1E),
                      value: _selectedGiaChu,
                      isExpanded: true,
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        labelText: isVi ? 'Gia chủ' : 'Devotee',
                        labelStyle: const TextStyle(color: Colors.white70),
                        prefixIcon: const Icon(Icons.people_alt_rounded, color: Colors.white70),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        enabledBorder: const OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.white24),
                        ),
                        focusedBorder: const OutlineInputBorder(
                          borderSide: BorderSide(color: AppColors.secondary),
                        ),
                      ),
                      items: [
                        DropdownMenuItem<KhachHang?>(
                          value: null,
                          child: Text(
                            isVi ? 'Khấn mẫu (chưa điền tên)' : 'Sample Liturgy (unfilled)',
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                        ...khachHangProvider.list.map(
                          (kh) => DropdownMenuItem<KhachHang?>(
                            value: kh,
                            child: Text(
                              '${kh.hoTenChu} (${kh.tuoi ?? kh.namSinhChu ?? ''}) - ${kh.diaChi}',
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(color: Colors.white),
                            ),
                          ),
                        ),
                      ],
                      onChanged: (kh) async {
                        setModalState(() {
                          _selectedGiaChu = kh;
                          _selectedMemberIds.clear();
                        });
                        if (kh != null) {
                          await khachHangProvider.selectKhach(kh);
                          setModalState(() {
                            for (final tv in khachHangProvider.thanhVienList) {
                              if (tv.conSong && tv.id != null) {
                                _selectedMemberIds.add(tv.id!);
                              }
                            }
                          });
                        }
                        _updateLinesAndSpeak();
                      },
                    ),
                    if (_selectedGiaChu != null && khachHangProvider.thanhVienList.isNotEmpty) ...[
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            isVi ? '👨‍👩‍👧 Chọn thành viên cùng khấn:' : '👨‍👩‍👧 Select family members praying together:',
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: AppColors.secondary,
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              setModalState(() {
                                if (_selectedMemberIds.length == khachHangProvider.thanhVienList.length) {
                                  _selectedMemberIds.clear();
                                } else {
                                  for (final tv in khachHangProvider.thanhVienList) {
                                    if (tv.id != null) _selectedMemberIds.add(tv.id!);
                                  }
                                }
                              });
                              _updateLinesAndSpeak();
                            },
                            child: Text(
                              _selectedMemberIds.length == khachHangProvider.thanhVienList.length
                                  ? (isVi ? 'Bỏ chọn hết' : 'Deselect all')
                                  : (isVi ? 'Chọn hết' : 'Select all'),
                              style: const TextStyle(fontSize: 12, color: Colors.white70),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Wrap(
                        spacing: 8,
                        runSpacing: 6,
                        children: khachHangProvider.thanhVienList.map((tv) {
                          final isSelected = tv.id != null && _selectedMemberIds.contains(tv.id);
                          return FilterChip(
                            selected: isSelected,
                            label: Text(
                              '${tv.hoTen} (${_getLocalizedRelation(tv.quanHe, isVi)})',
                              style: const TextStyle(color: Colors.white),
                            ),
                            avatar: Icon(
                              tv.conSong ? Icons.person : Icons.spa,
                              size: 16,
                              color: tv.conSong ? AppColors.success : Colors.white60,
                            ),
                            backgroundColor: Colors.white.withOpacity(0.05),
                            selectedColor: AppColors.secondary.withOpacity(0.2),
                            checkmarkColor: AppColors.secondary,
                            onSelected: (selected) {
                              if (tv.id == null) return;
                              setModalState(() {
                                if (selected) {
                                  _selectedMemberIds.add(tv.id!);
                                } else {
                                  _selectedMemberIds.remove(tv.id!);
                                }
                              });
                              _updateLinesAndSpeak();
                            },
                          );
                        }).toList(),
                      ),
                    ],
                  ],
                  const SizedBox(height: 24),
                ],
              ),
            );
          },
        );
      },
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
