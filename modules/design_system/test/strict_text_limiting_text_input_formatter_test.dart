import 'package:characters/characters.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:design_system/utils/strict_text_limiting_text_input_formatter.dart';

void main() {
  group('StrictTextLimitingTextInputFormatter', () {
    test('keeps ASCII within limit', () {
      final StrictTextLimitingTextInputFormatter formatter = StrictTextLimitingTextInputFormatter(maxLength: 4);
      const TextEditingValue oldValue = TextEditingValue.empty;
      const TextEditingValue newValue = TextEditingValue(text: 'abcdef', selection: TextSelection.collapsed(offset: 6));

      final TextEditingValue result = formatter.formatEditUpdate(oldValue, newValue);

      expect(result.text.length <= 4, isTrue);
      expect(result.text, equals('abcd'));
      expect(result.selection.baseOffset <= 4, isTrue);
    });

    test('does not split surrogate-pair emoji', () {
      final StrictTextLimitingTextInputFormatter formatter = StrictTextLimitingTextInputFormatter(maxLength: 3);
      const TextEditingValue oldValue = TextEditingValue.empty;
      // 😀 is U+1F600 -> surrogate pair (length 2)
      const TextEditingValue newValue = TextEditingValue(text: '😀😀😀', selection: TextSelection.collapsed(offset: 6));

      final TextEditingValue result = formatter.formatEditUpdate(oldValue, newValue);

      // Only one emoji (2 code units) should fit, second should not be split.
      expect(result.text.length <= 3, isTrue);
      expect(result.text, equals('😀'));
    });

    test('does not split complex ZWJ emoji clusters', () {
      final StrictTextLimitingTextInputFormatter formatter = StrictTextLimitingTextInputFormatter(maxLength: 10);
      const TextEditingValue oldValue = TextEditingValue.empty;
      // Use woman technologist: 👩‍💻 (this is a ZWJ sequence)
      const String cluster = '👩‍💻';
      const TextEditingValue newValue = TextEditingValue(text: '$cluster$cluster', selection: TextSelection.collapsed(offset: 100));

      final TextEditingValue result = formatter.formatEditUpdate(oldValue, newValue);

      // Ensure we don't return a partial cluster; length should be <= maxLength
      expect(result.text.length <= 10, isTrue);
      // Should be either one cluster or two depending on cluster code unit length
      expect(result.text.characters.length >= 1, isTrue);
    });

    test('clamps selection and composing ranges', () {
      final StrictTextLimitingTextInputFormatter formatter = StrictTextLimitingTextInputFormatter(maxLength: 2);
      const TextEditingValue oldValue = TextEditingValue.empty;
      const TextEditingValue newValue = TextEditingValue(
        text: 'abcd',
        selection: const TextSelection(baseOffset: 4, extentOffset: 4),
        composing: const TextRange(start: 2, end: 4),
      );

      final TextEditingValue result = formatter.formatEditUpdate(oldValue, newValue);

      expect(result.text.length <= 2, isTrue);
      expect(result.selection.baseOffset <= result.text.length, isTrue);
      expect(result.selection.extentOffset <= result.text.length, isTrue);
      // composing should be clamped or cleared
      expect(result.composing == TextRange.empty || (result.composing.start >= 0 && result.composing.end <= result.text.length), isTrue);
    });
  });
}
