import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// Centralized error handler for Sớ Việt app.
///
/// Catches and logs all errors from:
/// - Flutter framework (FlutterError.onError)
/// - Dart async zone (runZonedGuarded)
/// - Provider operations
/// - Database operations
class AppErrorHandler {
  AppErrorHandler._();
  static final AppErrorHandler instance = AppErrorHandler._();

  /// In-memory log of recent errors (kept small — last 50).
  final List<ErrorRecord> _errorLog = [];
  List<ErrorRecord> get errorLog => List.unmodifiable(_errorLog);

  /// Global key for showing SnackBars without a BuildContext.
  static final GlobalKey<ScaffoldMessengerState> scaffoldMessengerKey =
      GlobalKey<ScaffoldMessengerState>();

  /// Initialize global error handlers and run [appRunner].
  ///
  /// Usage in main.dart:
  /// ```dart
  /// AppErrorHandler.instance.init(() => runApp(MyApp()));
  /// ```
  void init(VoidCallback appRunner) {
    // 1. Catch Flutter framework errors (build, layout, paint)
    FlutterError.onError = _handleFlutterError;

    // 2. Replace red screen with friendly error widget
    ErrorWidget.builder = _buildErrorWidget;

    // 3. Catch uncaught async errors via Zone
    runZonedGuarded(
      appRunner,
      _handleZoneError,
    );
  }

  // ---------------------------------------------------------------------------
  // Handlers
  // ---------------------------------------------------------------------------

  /// Handle errors reported by the Flutter framework.
  void _handleFlutterError(FlutterErrorDetails details) {
    _log(
      source: 'FlutterError',
      error: details.exception,
      stackTrace: details.stack,
      context: details.context?.toString(),
    );

    // In debug mode, also dump to console for developer visibility.
    if (kDebugMode) {
      FlutterError.dumpErrorToConsole(details, forceReport: true);
    }
  }

  /// Handle errors caught by [runZonedGuarded].
  void _handleZoneError(Object error, StackTrace stackTrace) {
    _log(
      source: 'ZoneError',
      error: error,
      stackTrace: stackTrace,
    );

    if (kDebugMode) {
      debugPrint('═══ UNCAUGHT ZONE ERROR ═══');
      debugPrint('Error: $error');
      debugPrint('Stack: $stackTrace');
    }
  }

  /// Public method for providers / services to report non-fatal errors.
  void reportError(
    Object error, {
    StackTrace? stackTrace,
    String? source,
    String? userMessage,
    BuildContext? context,
  }) {
    _log(
      source: source ?? 'App',
      error: error,
      stackTrace: stackTrace,
    );

    if (kDebugMode) {
      debugPrint('[$source] Error: $error');
      if (stackTrace != null) {
        debugPrint('Stack: $stackTrace');
      }
    }

    // Show user-facing message if context or scaffold key is available.
    final message = userMessage ?? _friendlyMessage(error);
    if (context != null && context.mounted) {
      _showErrorSnackBar(context, message, error);
    } else {
      _showErrorSnackBarGlobal(message, error);
    }
  }

  // ---------------------------------------------------------------------------
  // Error widget (replaces red screen of death)
  // ---------------------------------------------------------------------------

  Widget _buildErrorWidget(FlutterErrorDetails details) {
    return _ErrorFallbackWidget(details: details);
  }

  // ---------------------------------------------------------------------------
  // SnackBar helpers
  // ---------------------------------------------------------------------------

  static void _showErrorSnackBar(
    BuildContext context,
    String message,
    Object error,
  ) {
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      _buildSnackBar(message, error),
    );
  }

  static void _showErrorSnackBarGlobal(String message, Object error) {
    try {
      scaffoldMessengerKey.currentState?.showSnackBar(
        _buildSnackBar(message, error),
      );
    } catch (e) {
      // Catch WidgetsBinding not initialized error during unit tests,
      // or other issues with accessing GlobalKey.currentState.
      debugPrint('Global error SnackBar could not be shown: $message (Error: $error)');
    }
  }

  static SnackBar _buildSnackBar(String message, Object error) {
    return SnackBar(
      content: Row(
        children: [
          const Icon(Icons.error_outline, color: Colors.white, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(color: Colors.white),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
      backgroundColor: Colors.red.shade700,
      behavior: SnackBarBehavior.floating,
      duration: const Duration(seconds: 4),
      action: kDebugMode
          ? SnackBarAction(
              label: 'Chi tiết',
              textColor: Colors.white,
              onPressed: () {
                debugPrint('Error detail: $error');
              },
            )
          : null,
    );
  }

  // ---------------------------------------------------------------------------
  // Logging
  // ---------------------------------------------------------------------------

  void _log({
    required String source,
    required Object error,
    StackTrace? stackTrace,
    String? context,
  }) {
    final record = ErrorRecord(
      timestamp: DateTime.now(),
      source: source,
      error: error.toString(),
      stackTrace: stackTrace?.toString(),
      context: context,
    );

    _errorLog.add(record);

    // Keep log bounded.
    if (_errorLog.length > 50) {
      _errorLog.removeAt(0);
    }
  }

  String _friendlyMessage(Object error) {
    final msg = error.toString().toLowerCase();
    if (msg.contains('database') || msg.contains('sqlite') || msg.contains('sql')) {
      return 'Lỗi cơ sở dữ liệu. Vui lòng thử lại.';
    }
    if (msg.contains('permission') || msg.contains('denied')) {
      return 'Không có quyền truy cập. Vui lòng kiểm tra cài đặt.';
    }
    if (msg.contains('network') || msg.contains('socket') || msg.contains('connection')) {
      return 'Lỗi kết nối mạng. Vui lòng kiểm tra internet.';
    }
    if (msg.contains('format') || msg.contains('parse')) {
      return 'Dữ liệu không đúng định dạng.';
    }
    return 'Đã có lỗi xảy ra. Vui lòng thử lại.';
  }

  /// Clear all error logs.
  void clearLog() => _errorLog.clear();
}

/// A single error record kept in memory for debugging.
class ErrorRecord {
  final DateTime timestamp;
  final String source;
  final String error;
  final String? stackTrace;
  final String? context;

  const ErrorRecord({
    required this.timestamp,
    required this.source,
    required this.error,
    this.stackTrace,
    this.context,
  });

  @override
  String toString() =>
      '[${timestamp.toIso8601String()}] $source: $error';
}

// -----------------------------------------------------------------------------
// Friendly error widget — replaces Flutter's red/grey screen of death
// -----------------------------------------------------------------------------

class _ErrorFallbackWidget extends StatelessWidget {
  final FlutterErrorDetails details;

  const _ErrorFallbackWidget({required this.details});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.warning_amber_rounded,
                size: 64,
                color: Colors.orange.shade600,
              ),
              const SizedBox(height: 16),
              const Text(
                'Đã có lỗi hiển thị',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                  decoration: TextDecoration.none,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              const Text(
                'Phần này gặp sự cố. Vui lòng quay lại\nhoặc khởi động lại ứng dụng.',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.black54,
                  decoration: TextDecoration.none,
                ),
                textAlign: TextAlign.center,
              ),
              if (kDebugMode) ...[
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.red.shade50,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.red.shade200),
                  ),
                  child: Text(
                    details.exception.toString(),
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.red.shade800,
                      fontFamily: 'monospace',
                      decoration: TextDecoration.none,
                    ),
                    maxLines: 5,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
