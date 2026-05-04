import 'package:flutter/services.dart';
import 'package:characters/characters.dart';

class StrictTextLimitingTextInputFormatter extends TextInputFormatter {
  final int maxLength;

  StrictTextLimitingTextInputFormatter({required this.maxLength});

  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    // If maxLength <= 0, always return empty text.
    if (maxLength <= 0) {
      return const TextEditingValue(
        text: '',
        selection: TextSelection.collapsed(offset: 0),
        composing: TextRange.empty,
      );
    }

    final String input = newValue.text;

    // Fast path: if input already within limit, return as-is.
    if (input.length <= maxLength) {
      return newValue;
    }

    // Build result by appending whole grapheme clusters until adding the next
    // would exceed maxLength in terms of Dart string length (code units).
    final StringBuffer buffer = StringBuffer();
    int currentLength = 0;

    for (final String cluster in input.characters) {
      final int candidateLength = currentLength + cluster.length;
      if (candidateLength <= maxLength) {
        buffer.write(cluster);
        currentLength = candidateLength;
      } else {
        break;
      }
    }

    final String truncated = buffer.toString();

    // Clamp selection offsets to the truncated length.
    int clampOffset(int offset) => offset.clamp(0, truncated.length);

    final TextSelection selection = TextSelection(
      baseOffset: clampOffset(newValue.selection.baseOffset),
      extentOffset: clampOffset(newValue.selection.extentOffset),
      affinity: newValue.selection.affinity,
      isDirectional: newValue.selection.isDirectional,
    );

    // Adjust composing region: clamp to truncated bounds or clear if invalid.
    TextRange composing = newValue.composing;
    if (composing.isValid) {
      final int start = clampOffset(composing.start);
      final int end = clampOffset(composing.end);
      composing = (start < end) ? TextRange(start: start, end: end) : TextRange.empty;
    }

    return TextEditingValue(text: truncated, selection: selection, composing: composing);
  }
}
