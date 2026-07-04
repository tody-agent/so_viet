import 'package:flutter/material.dart';
import '../../core/services/connectivity_service.dart';

class ConnectivityBanner extends StatefulWidget {
  final Widget child;

  const ConnectivityBanner({super.key, required this.child});

  @override
  State<ConnectivityBanner> createState() => _ConnectivityBannerState();
}

class _ConnectivityBannerState extends State<ConnectivityBanner> {
  ConnectivityStatus _previousStatus = ConnectivityStatus.unknown;
  bool _showOnlineNotification = false;

  @override
  void initState() {
    super.initState();
    ConnectivityService.instance.statusNotifier.addListener(_onStatusChanged);
    _previousStatus = ConnectivityService.instance.statusNotifier.value;
  }

  @override
  void dispose() {
    ConnectivityService.instance.statusNotifier.removeListener(_onStatusChanged);
    super.dispose();
  }

  void _onStatusChanged() {
    final currentStatus = ConnectivityService.instance.statusNotifier.value;
    if (_previousStatus == ConnectivityStatus.offline &&
        currentStatus == ConnectivityStatus.online) {
      // Reconnected! Show positive notification briefly.
      setState(() {
        _showOnlineNotification = true;
      });
      Future.delayed(const Duration(seconds: 3), () {
        if (mounted) {
          setState(() {
            _showOnlineNotification = false;
          });
        }
      });
    }
    _previousStatus = currentStatus;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ValueListenableBuilder<ConnectivityStatus>(
        valueListenable: ConnectivityService.instance.statusNotifier,
        builder: (context, status, child) {
          final isOffline = status == ConnectivityStatus.offline;
          
          return Stack(
            children: [
              // Main content
              widget.child,

              // Offline banner
              if (isOffline)
                Positioned(
                  top: MediaQuery.of(context).padding.top,
                  left: 0,
                  right: 0,
                  child: Material(
                    color: Colors.transparent,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      margin: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.amber.shade900,
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 4,
                            offset: Offset(0, 2),
                          )
                        ],
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.wifi_off_rounded, color: Colors.white, size: 20),
                          SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              'Ngoại tuyến: Không có kết nối mạng. App vẫn soạn sớ và tra văn khấn offline bình thường.',
                              style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w500),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

              // Reconnected notification
              if (_showOnlineNotification)
                Positioned(
                  top: MediaQuery.of(context).padding.top,
                  left: 0,
                  right: 0,
                  child: Material(
                    color: Colors.transparent,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      margin: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.green.shade700,
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 4,
                            offset: Offset(0, 2),
                          )
                        ],
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.wifi_rounded, color: Colors.white, size: 20),
                          SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              'Đã kết nối lại mạng thành công!',
                              style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w500),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
