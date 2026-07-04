import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/ritual_session_provider.dart';

/// Panel chuỗi hạt trong Phòng Hành Lễ.
/// Hiển thị vòng tròn đếm hạt, nút lăn 1 hạt, số vòng hoàn thành.
class ChuoiHatPanel extends StatelessWidget {
  final bool compact;

  const ChuoiHatPanel({super.key, this.compact = false});

  static const Color _beadColor = Color(0xFF8B3A1A); // Màu gỗ trầm hương
  static const Color _accentColor = Color(0xFFD4AF37); // Vàng đồng

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<RitualSessionProvider>();
    final progress = provider.totalBeads > 0
        ? provider.currentBead / provider.totalBeads
        : 0.0;

    return Container(
      decoration: BoxDecoration(
        color: _beadColor.withOpacity(0.07),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _beadColor.withOpacity(0.3)),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Text('📿', style: TextStyle(fontSize: compact ? 18 : 22)),
                  const SizedBox(width: 8),
                  Text(
                    'Chuỗi Hạt',
                    style: TextStyle(
                      fontSize: compact ? 14 : 16,
                      fontWeight: FontWeight.bold,
                      color: _beadColor,
                    ),
                  ),
                ],
              ),
              // Số vòng hoàn thành
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: _accentColor.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '${provider.completedRounds} vòng',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: _accentColor,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Vòng tròn tiến trình hạt
          Expanded(
            child: Center(
              child: AspectRatio(
                aspectRatio: 1,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Vòng tròn nền
                    SizedBox.expand(
                      child: CircularProgressIndicator(
                        value: progress,
                        strokeWidth: 12,
                        backgroundColor: _beadColor.withOpacity(0.12),
                        valueColor:
                            const AlwaysStoppedAnimation<Color>(_beadColor),
                        strokeCap: StrokeCap.round,
                      ),
                    ),
                    // Trung tâm: số hạt hiện tại / tổng
                    GestureDetector(
                      onTap: () => provider.rollBead(),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 100),
                        width: compact ? 90 : 120,
                        height: compact ? 90 : 120,
                        decoration: BoxDecoration(
                          color: _beadColor,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: _beadColor.withOpacity(0.4),
                              blurRadius: 16,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              '${provider.currentBead}',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: compact ? 28 : 36,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Container(
                              height: 1,
                              width: 30,
                              color: Colors.white.withOpacity(0.5),
                            ),
                            Text(
                              '${provider.totalBeads}',
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.8),
                                fontSize: compact ? 14 : 18,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          const SizedBox(height: 12),

          // Label hướng dẫn
          Text(
            'Ấn vào vòng tròn để lăn 1 hạt',
            style: TextStyle(
              fontSize: 12,
              color: _beadColor.withOpacity(0.7),
            ),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 10),

          // Chọn số hạt
          _buildBeadSelector(provider),

          // Reset
          TextButton(
            onPressed: provider.resetBeads,
            child: const Text(
              'Đặt lại',
              style: TextStyle(color: _beadColor, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBeadSelector(RitualSessionProvider provider) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          'Chuỗi: ',
          style: TextStyle(fontSize: 12, color: _beadColor),
        ),
        ...RitualSessionProvider.beadCountOptions.map((n) {
          final isSelected = provider.totalBeads == n;
          return Padding(
            padding: const EdgeInsets.only(left: 6),
            child: GestureDetector(
              onTap: () => provider.setTotalBeads(n),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: isSelected ? _beadColor : _beadColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color:
                        isSelected ? _beadColor : _beadColor.withOpacity(0.3),
                  ),
                ),
                child: Text(
                  '$n',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: isSelected ? Colors.white : _beadColor,
                  ),
                ),
              ),
            ),
          );
        }),
      ],
    );
  }
}
