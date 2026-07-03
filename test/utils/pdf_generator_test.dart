import 'package:flutter_test/flutter_test.dart';
import 'package:so_viet/core/utils/pdf_generator.dart';

void main() {
  group('PdfGenerator - Unicode Text Splitting', () {
    test('should identify and split mixed Han and Latin texts correctly', () {
      const text = '越南國 - số 10 Láng Hạ - 居住信主';
      final segments = PdfGenerator.splitMixedText(text);

      expect(segments, hasLength(3));

      expect(segments[0]['text'], '越南國');
      expect(segments[0]['isHan'], isTrue);

      expect(segments[1]['text'], ' - số 10 Láng Hạ - ');
      expect(segments[1]['isHan'], isFalse);

      expect(segments[2]['text'], '居住信主');
      expect(segments[2]['isHan'], isTrue);
    });

    test('should handle pure Latin text', () {
      const text = 'Nguyen Van A';
      final segments = PdfGenerator.splitMixedText(text);

      expect(segments, hasLength(1));
      expect(segments[0]['text'], 'Nguyen Van A');
      expect(segments[0]['isHan'], isFalse);
    });

    test('should handle pure Han text', () {
      const text = '謹疏';
      final segments = PdfGenerator.splitMixedText(text);

      expect(segments, hasLength(1));
      expect(segments[0]['text'], '謹疏');
      expect(segments[0]['isHan'], isTrue);
    });
  });
}
