import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../core/theme/app_colors.dart';
import '../../data/local/database_helper.dart';
import '../../core/services/haptic_service.dart';
import '../../core/services/sound_service.dart';

/// Màn hình lịch sử sớ đã tạo.
///
/// Hiển thị danh sách các sớ đã được tạo trước đó, cho phép xem lại
/// nội dung render đầy đủ khi chạm vào mỗi mục.
class SoHistoryScreen extends StatefulWidget {
  const SoHistoryScreen({super.key, this.khachHangId});

  /// Nếu truyền vào thì chỉ hiển thị lịch sử của khách hàng này.
  final int? khachHangId;

  @override
  State<SoHistoryScreen> createState() => _SoHistoryScreenState();
}

class _SoHistoryScreenState extends State<SoHistoryScreen> {
  List<Map<String, dynamic>> _historyItems = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadHistory();
  }

  Future<void> _loadHistory() async {
    setState(() => _isLoading = true);
    try {
      final items = await DatabaseHelper.instance.getSoLichSu(
        khachHangId: widget.khachHangId,
      );
      if (mounted) {
        setState(() {
          _historyItems = items;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  String _extractHoTen(String thongTinGiaChuJson) {
    try {
      final data = jsonDecode(thongTinGiaChuJson);
      return (data['ho_ten'] as String?) ?? 'Không rõ';
    } catch (_) {
      return 'Không rõ';
    }
  }

  String _formatDate(String ngayTao) {
    try {
      final dt = DateTime.parse(ngayTao);
      return DateFormat('dd/MM/yyyy HH:mm').format(dt);
    } catch (_) {
      return ngayTao;
    }
  }

  void _showContentDialog(Map<String, dynamic> item) {
    HapticService.light();
    SoundService.playClick();

    showDialog(
      context: context,
      builder: (ctx) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        backgroundColor: AppColors.getPaper(context),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              decoration: BoxDecoration(
                color: AppColors.getPrimary(context).withOpacity(0.08),
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(16)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item['ten_so'] as String? ?? 'Sớ',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.getPrimary(context),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _formatDate(item['ngay_tao'] as String? ?? ''),
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.getTextMedium(context),
                    ),
                  ),
                ],
              ),
            ),
            // Content
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: SelectableText(
                  item['noi_dung_render'] as String? ?? '',
                  style: TextStyle(
                    fontSize: 15,
                    height: 1.8,
                    color: AppColors.getTextDark(context),
                  ),
                ),
              ),
            ),
            // Close button
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
              child: SizedBox(
                width: double.infinity,
                child: TextButton(
                  onPressed: () => Navigator.of(ctx).pop(),
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.getPrimary(context),
                  ),
                  child: const Text('Đóng'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lịch sử sớ đã tạo'),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: _isLoading
              ? const Center(child: CircularProgressIndicator())
              : _historyItems.isEmpty
                  ? _buildEmptyState()
                  : _buildHistoryList(),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '🪷',
            style: TextStyle(
              fontSize: 64,
              color: AppColors.getTextLight(context),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Chưa có sớ nào được lưu',
            style: TextStyle(
              fontSize: 16,
              color: AppColors.getTextMedium(context),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHistoryList() {
    return RefreshIndicator(
      color: AppColors.getPrimary(context),
      onRefresh: _loadHistory,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        itemCount: _historyItems.length,
        itemBuilder: (context, index) {
          final item = _historyItems[index];
          return _buildHistoryCard(item);
        },
      ),
    );
  }

  Widget _buildHistoryCard(Map<String, dynamic> item) {
    final tenSo = item['ten_so'] as String? ?? 'Sớ';
    final hoTen = _extractHoTen(item['thong_tin_gia_chu'] as String? ?? '{}');
    final ngayTao = _formatDate(item['ngay_tao'] as String? ?? '');

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: AppColors.getSurface(context),
      elevation: 1,
      child: ListTile(
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: CircleAvatar(
          backgroundColor: AppColors.getPrimary(context).withOpacity(0.1),
          child: Icon(
            Icons.description_outlined,
            color: AppColors.getPrimary(context),
          ),
        ),
        title: Text(
          tenSo,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: AppColors.getTextDark(context),
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Gia chủ: $hoTen',
                style: TextStyle(
                  fontSize: 13,
                  color: AppColors.getTextMedium(context),
                ),
              ),
              const SizedBox(height: 2),
              Text(
                ngayTao,
                style: TextStyle(
                  fontSize: 12,
                  color: AppColors.getTextLight(context),
                ),
              ),
            ],
          ),
        ),
        trailing: Icon(
          Icons.chevron_right,
          color: AppColors.getTextLight(context),
        ),
        onTap: () => _showContentDialog(item),
      ),
    );
  }
}
