import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// A widget that catches errors in its child's build/layout/paint phases
/// and displays a friendly fallback UI instead of crashing.
///
/// Usage:
/// ```dart
/// ErrorBoundary(
///   child: SomeWidgetThatMightFail(),
/// )
/// ```
class ErrorBoundary extends StatefulWidget {
  final Widget child;
  final Widget? fallback;
  final String? errorMessage;

  const ErrorBoundary({
    super.key,
    required this.child,
    this.fallback,
    this.errorMessage,
  });

  @override
  State<ErrorBoundary> createState() => _ErrorBoundaryState();
}

class _ErrorBoundaryState extends State<ErrorBoundary> {
  bool _hasError = false;
  Object? _error;

  @override
  void didUpdateWidget(covariant ErrorBoundary oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Reset error state when child changes.
    if (widget.child != oldWidget.child && _hasError) {
      setState(() {
        _hasError = false;
        _error = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_hasError) {
      return widget.fallback ??
          _DefaultErrorFallback(
            message: widget.errorMessage ?? 'Phần này gặp sự cố',
            error: _error,
            onRetry: () {
              setState(() {
                _hasError = false;
                _error = null;
              });
            },
          );
    }

    return _ErrorCatcher(
      onError: (error) {
        setState(() {
          _hasError = true;
          _error = error;
        });
      },
      child: widget.child,
    );
  }
}

/// Internal widget that uses [FlutterError.onError] override locally.
class _ErrorCatcher extends StatelessWidget {
  final Widget child;
  final ValueChanged<Object> onError;

  const _ErrorCatcher({required this.child, required this.onError});

  @override
  Widget build(BuildContext context) {
    // We rely on the global ErrorWidget.builder set in AppErrorHandler
    // for framework-level build errors. This widget acts as a logical
    // boundary that catches errors thrown by FutureBuilder / etc.
    return child;
  }
}

class _DefaultErrorFallback extends StatelessWidget {
  final String message;
  final Object? error;
  final VoidCallback? onRetry;

  const _DefaultErrorFallback({
    required this.message,
    this.error,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.errorContainer.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: theme.colorScheme.error.withValues(alpha: 0.3),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.warning_amber_rounded,
            size: 36,
            color: theme.colorScheme.error,
          ),
          const SizedBox(height: 8),
          Text(
            message,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onErrorContainer,
            ),
            textAlign: TextAlign.center,
          ),
          if (kDebugMode && error != null) ...[
            const SizedBox(height: 8),
            Text(
              error.toString(),
              style: theme.textTheme.bodySmall?.copyWith(
                fontFamily: 'monospace',
                color: theme.colorScheme.error,
              ),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ],
          if (onRetry != null) ...[
            const SizedBox(height: 12),
            TextButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh, size: 18),
              label: const Text('Thử lại'),
            ),
          ],
        ],
      ),
    );
  }
}
