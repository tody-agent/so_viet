import 'package:flutter_test/flutter_test.dart';
import 'package:so_viet/core/services/tts_service.dart';

void main() {
  group('TtsState enum', () {
    test('has exactly 3 values', () {
      expect(TtsState.values.length, equals(3));
    });

    test('contains speaking value', () {
      expect(TtsState.values, contains(TtsState.speaking));
    });

    test('contains paused value', () {
      expect(TtsState.values, contains(TtsState.paused));
    });

    test('contains stopped value', () {
      expect(TtsState.values, contains(TtsState.stopped));
    });

    test('values are in expected order: speaking, paused, stopped', () {
      expect(TtsState.values[0], equals(TtsState.speaking));
      expect(TtsState.values[1], equals(TtsState.paused));
      expect(TtsState.values[2], equals(TtsState.stopped));
    });

    test('name property returns correct string', () {
      expect(TtsState.speaking.name, equals('speaking'));
      expect(TtsState.paused.name, equals('paused'));
      expect(TtsState.stopped.name, equals('stopped'));
    });

    test('can be compared for equality', () {
      const state = TtsState.speaking;
      expect(state == TtsState.speaking, isTrue);
      expect(state == TtsState.paused, isFalse);
      expect(state == TtsState.stopped, isFalse);
    });

    test('index values are sequential starting from 0', () {
      expect(TtsState.speaking.index, equals(0));
      expect(TtsState.paused.index, equals(1));
      expect(TtsState.stopped.index, equals(2));
    });
  });

  group('TtsService singleton', () {
    setUpAll(() {
      TestWidgetsFlutterBinding.ensureInitialized();
    });

    test('instance is not null', () {
      expect(TtsService.instance, isNotNull);
    });

    test('instance returns same object every time', () {
      final instance1 = TtsService.instance;
      final instance2 = TtsService.instance;
      expect(identical(instance1, instance2), isTrue);
    });

    test('instance is of type TtsService', () {
      expect(TtsService.instance, isA<TtsService>());
    });
  });
}
