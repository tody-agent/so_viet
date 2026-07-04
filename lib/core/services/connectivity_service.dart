import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';

enum ConnectivityStatus { online, offline, unknown }

class ConnectivityService {
  ConnectivityService._privateConstructor() {
    _init();
  }

  static final ConnectivityService instance = ConnectivityService._privateConstructor();

  final Connectivity _connectivity = Connectivity();
  final ValueNotifier<ConnectivityStatus> statusNotifier =
      ValueNotifier<ConnectivityStatus>(ConnectivityStatus.unknown);

  StreamSubscription<List<ConnectivityResult>>? _subscription;

  bool get isOffline => statusNotifier.value == ConnectivityStatus.offline;
  bool get isOnline => statusNotifier.value == ConnectivityStatus.online;

  Future<void> _init() async {
    try {
      final results = await _connectivity.checkConnectivity();
      _updateStatus(results);
    } catch (e) {
      debugPrint('Error checking connectivity: $e');
      statusNotifier.value = ConnectivityStatus.unknown;
    }

    _subscription = _connectivity.onConnectivityChanged.listen((results) {
      _updateStatus(results);
    });
  }

  void _updateStatus(List<ConnectivityResult> results) {
    if (results.isEmpty || results.contains(ConnectivityResult.none)) {
      statusNotifier.value = ConnectivityStatus.offline;
    } else {
      statusNotifier.value = ConnectivityStatus.online;
    }
  }

  Future<bool> checkCurrentConnection() async {
    try {
      final results = await _connectivity.checkConnectivity();
      _updateStatus(results);
      return isOnline;
    } catch (_) {
      return false;
    }
  }

  void dispose() {
    _subscription?.cancel();
  }
}
