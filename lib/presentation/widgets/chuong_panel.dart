import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/ritual_session_provider.dart';

/// Panel gõ chuông trong Phòng Hành Lễ.
/// Tương tự gõ mõ nhưng tiếng chuông âm vang dài hơn.
class ChuongPanel extends StatelessWidget {
  final bool compact;

  const ChuongPanel({super.key, this.compact = false});

  static const Color _color = Color(0xFFB8860B); // DarkGoldenrod — màu đồng

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<RitualSessionProvider>();

    return Container(
      decoration: BoxDecoration(
        color: _color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _color.withOpacity(0.3)),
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
                  Text('🔔', style: TextStyle(fontSize: compact ? 18 : 22)),
                  const SizedBox(width: 8),
                  Text(
                    'Gõ Chuông',
                    style: TextStyle(
                      fontSize: compact ? 14 : 16,
                      fontWeight: FontWeight.bold,
                      color: _color,
                    ),
                  ),
                ],
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: _color.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '${provider.chuongTapCount} lần',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: _color,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Nút TAP lớn
          Expanded(
            child: GestureDetector(
              onTap: () => provider.tapChuong(),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 80),
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [_color, _color.withOpacity(0.75)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: _color.withOpacity(0.4),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '🔔',
                      style: TextStyle(fontSize: compact ? 40 : 64),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      compact ? 'Gõ' : 'Chạm để gõ chuông',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          const SizedBox(height: 12),

          // Auto-repeat
          _buildAutoControl(provider),

          TextButton(
            onPressed: provider.resetChuongCount,
            child: const Text(
              'Đặt lại bộ đếm',
              style: TextStyle(color: _color, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAutoControl(RitualSessionProvider provider) {
    return Row(
      children: [
        const Icon(Icons.timer_outlined, size: 16, color: _color),
        const SizedBox(width: 6),
        const Text(
          'Tự động:',
          style: TextStyle(fontSize: 12, color: _color),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: RitualSessionProvider.autoIntervalOptions.map((s) {
                final isSelected = provider.chuongAutoInterval == s;
                final label = s == 0
                    ? 'Tắt'
                    : s < 60
                        ? '${s}s'
                        : '1p';
                return Padding(
                  padding: const EdgeInsets.only(right: 6),
                  child: GestureDetector(
                    onTap: () => provider.setChuongAutoInterval(s),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 150),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color:
                            isSelected ? _color : _color.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isSelected
                              ? _color
                              : _color.withOpacity(0.3),
                        ),
                      ),
                      child: Text(
                        label,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: isSelected ? Colors.white : _color,
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }
}
