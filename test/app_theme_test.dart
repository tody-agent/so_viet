import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:so_viet/core/theme/app_theme.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  
  setUpAll(() {
    // Disable runtime fetching so GoogleFonts attempts to load from assets
    GoogleFonts.config.allowRuntimeFetching = false;

    // Create a mock manifest containing the requested font assets.
    // In AssetManifest, each asset path is mapped to a list of details.
    final manifestData = <dynamic, dynamic>{
      'google_fonts/BeVietnamPro-Regular.ttf': <dynamic>[],
      'google_fonts/NotoSerif-Regular.ttf': <dynamic>[],
      'google_fonts/NotoSerif-Bold.ttf': <dynamic>[],
      'google_fonts/NotoSerif-SemiBold.ttf': <dynamic>[],
      'google_fonts/BeVietnamPro-Medium.ttf': <dynamic>[],
      'google_fonts/BeVietnamPro-Bold.ttf': <dynamic>[],
      'google_fonts/BeVietnamPro-SemiBold.ttf': <dynamic>[],
    };
    final ByteData mockManifest = const StandardMessageCodec().encodeMessage(manifestData)!;

    // Mock the asset channel
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMessageHandler(
      'flutter/assets',
      (ByteData? message) async {
        if (message == null) return null;
        try {
          final Uint8List list = message.buffer.asUint8List(message.offsetInBytes, message.lengthInBytes);
          final String assetPath = utf8.decode(list);
          
          if (assetPath.contains('AssetManifest.bin') || assetPath.contains('AssetManifest.json')) {
            return mockManifest;
          }
          if (assetPath.endsWith('.ttf') || assetPath.endsWith('.otf')) {
            return ByteData(0);
          }
        } catch (_) {}
        return null;
      },
    );
  });

  group('AppTheme Tests', () {
    test('lightTheme with textScale other than 1.0 does not throw assertion error', () {
      expect(() => AppTheme.lightTheme(textScale: 1.5), returnsNormally);
    });

    test('darkTheme with textScale other than 1.0 does not throw assertion error', () {
      expect(() => AppTheme.darkTheme(textScale: 1.5), returnsNormally);
    });
  });
}
