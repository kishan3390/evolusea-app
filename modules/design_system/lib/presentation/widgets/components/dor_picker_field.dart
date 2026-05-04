import 'package:core/utils/do_nothing.dart';
import 'package:design_system/generated/assets.gen.dart';
import 'package:design_system/presentation/widgets/components/dor_text_field.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

/// A custom date picker field widget that allows users to select a date.
///
/// This widget integrates with both Material and Cupertino date pickers
/// depending on the platform. It displays the selected date in a text field
/// and provides an error message if needed.
class DorPickerField<T> extends StatefulWidget {
  /// The label text to display above the date picker field.
  final String label;

  /// Called when the user taps the picker field.
  final VoidCallback onTap;

  /// The currently selected value.
  final T? value;

  /// Called when the user selects an item.
  final ValueChanged<T> onChanged;

  /// The error message to display below the date picker field.
  final String? error;

  /// Whether to hide the error message.
  final bool hideErrorMessage;

  /// Whether the date picker field is enabled.
  final bool enabled;

  /// Optional hint text to display in the picker field.
  final String? hintText;

  /// Optional helper text to display in the picker field.
  final String? helperText;

  /// The controller for the picker field.
  final TextEditingController controller;

  /// The icon to display at the start of the picker field.
  final String? prefixIcon;

  const DorPickerField({
    required this.controller,
    required this.value,
    required this.onChanged,
    required this.label,
    required this.onTap,
    this.hintText,
    this.helperText,
    this.error,
    this.hideErrorMessage = false,
    this.enabled = true,
    this.prefixIcon,
    super.key,
  });

  @override
  State<DorPickerField<T>> createState() => _DorPickerFieldState<T>();
}

class _DorPickerFieldState<T> extends State<DorPickerField<T>> {
  late FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _focusNode.addListener(_onFocusChange);
    WidgetsBinding.instance.addPostFrameCallback((_) {});
  }

  @override
  Widget build(BuildContext context) => DorTextField(
    focusNode: _focusNode,
    label: widget.label,
    enabled: widget.enabled,
    suffixIcon: Assets.images.svg.icons.navigateNext,
    prefixIcon: widget.prefixIcon,
    controller: widget.controller,
    error: widget.error,
    hideErrorMessage: widget.hideErrorMessage,
    hint: widget.hintText,
    helper: widget.helperText,
  );

  void _onFocusChange() {
    if (_focusNode.hasFocus && widget.enabled) {
      _onFocus();
    }
    setState(doNothing);
  }

  void _onFocus() {
    context.hideKeyboard();
    widget.onTap();
  }
}
