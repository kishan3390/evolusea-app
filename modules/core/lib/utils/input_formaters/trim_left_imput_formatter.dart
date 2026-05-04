import 'package:flutter/services.dart';

class TrimLeftInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    final String trimmedValue = newValue.text.trimLeft();
    return newValue.copyWith(
      text: trimmedValue,
      selection: trimmedValue.isEmpty ? const TextSelection(baseOffset: 0, extentOffset: 0) : newValue.selection,
    );
  }
}
