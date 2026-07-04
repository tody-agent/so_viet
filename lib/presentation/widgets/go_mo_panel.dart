import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/ritual_session_provider.dart';

/// Panel gõ mõ trong Phòng Hành Lễ.
/// Hiển thị nút TAP lớn, bộ đếm, và điều chỉnh tự động.
class GoMoPanel extends StatelessWidget {
  /// Nếu true thì hiển thị full-height compact (trong multi-tool layout)
  final bool compact;

  const GoMoPanel({super.key, this.compact = false});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<RitualSessionProvider>();
    final color = const Color(0xFF8B4513); // Saddle Brown — màu mõ gỗ

    return Container(
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.3)),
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
                  Text('🪘', style: TextStyle(fontSize: compact ? 18 : 22)),
                  const SizedBox(width: 8),
                  Text(
                    'Gõ Mõ',
                    style: TextStyle(
                      fontSize: compact ? 14 : 16,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                ],
              ),
              // Số lần gõ
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '${provider.moTapCount} lần',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: color,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Nút TAP lớn
          Expanded(
            child: GestureDetector(
              onTap: () => provider.tapMo(),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 80),
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [color, color.withOpacity(0.75)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: color.withOpacity(0.4),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '🪘',
                      style: TextStyle(fontSize: compact ? 40 : 64),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      compact ? 'Gõ' : 'Ấn để gõ mõ',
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

          // Auto-repeat controls
          _buildAutoControl(context, provider, color),

          // Reset
          TextButton(
            onPressed: provider.resetMoCount,
            child: Text(
              'Đặt lại bộ đếm',
              style: TextStyle(color: color, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAutoControl(
    BuildContext context,
    RitualSessionProvider provider,
    Color color,
  ) {
    return Row(
      children: [
        Icon(Icons.timer_outlined, size: 16, color: color.withOpacity(0.7)),
        const SizedBox(width: 6),
        Text(
          'Tự động:',
          style: TextStyle(fontSize: 12, color: color.withOpacity(0.8)),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: RitualSessionProvider.autoIntervalOptions.map((s) {
                final isSelected = provider.moAutoInterval == s;
                final label = s == 0
                    ? 'Tắt'
                    : s < 60
                        ? '${s}s'
                        : '1p';
                return Padding(
                  padding: const EdgeInsets.only(right: 6),
                  child: GestureDetector(
                    onTap: () => provider.setMoAutoInterval(s),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 150),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: isSelected ? color : color.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                            color: isSelected
                                ? color
                                : color.withOpacity(0.3)),
                      ),
                      child: Text(
                        label,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: isSelected ? Colors.white : color,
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
