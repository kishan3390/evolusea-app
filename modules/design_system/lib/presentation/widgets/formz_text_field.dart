import 'package:core/presentation/formz/fields/formz_fields.dart';
import 'package:design_system/presentation/widgets/components/dor_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// A form text field that automatically handles validation and updates based on a Formz field in a Bloc state.
///
/// This widget connects to a Bloc state containing a [DorFormzField] and displays validation errors
/// based on the field's state. It handles text controller updates and focus changes automatically.
///
/// Example usage:
/// ```dart
/// FormzTextField<LoginCubit, LoginState>(
///   selector: (state) => state.emailField,
///   onChanged: (value) => loginCubit.emailChanged(value),
///   validationMessages: EmailFieldValidationMessages(),
///   label: 'Email',
/// )
/// ```
class FormzTextField<B extends BlocBase<S>, S> extends StatefulWidget {
  /// Optional label text to display above the text field.
  final String? label;

  /// Callback that is called when the text in the field changes.
  final ValueChanged<String>? onChanged;

  /// Function that extracts a [DorFormzField] from the bloc state.
  final BlocWidgetSelector<S, DorFormzField<dynamic, DorFormzFieldErrorMessages>> selector;

  /// Optional custom width for the text field.
  final double? width;

  /// Object that provides error messages for the field's validation errors.
  final DorFormzFieldErrorMessages validationMessages;

  /// Optional autofill hints for the text field.
  final List<String>? autofillHints;

  /// The type of keyboard to use for editing the text.
  /// Defaults to [TextInputType.text].
  final TextInputType keyboardType;

  /// Optional input formatters to use for restricting the text input.
  final List<TextInputFormatter>? inputFormatters;

  /// Whether to obscure the text being edited (e.g. for passwords).
  /// Defaults to `false`.
  final bool isPassword;

  /// The action button to display on the keyboard.
  final TextInputAction? textInputAction;

  /// Optional callback that is called when the user submits the text field.
  final ValueChanged<String>? onSubmitted;

  /// Whether the text field is enabled.
  /// Defaults to `true`.
  final bool enabled;

  /// Optional capitalization behavior for the text field.
  final TextCapitalization? textCapitalization;

  /// Optional hint text to display in the text field.
  final String? hintText;

  /// Optional helper text to display in the text field.
  final String? helperText;

  /// The minimum number of lines for the text field.
  final int? minLines;

  /// The maximum number of lines for the text field.
  final int? maxLines;

  /// The mode for displaying the error message.
  ///
  /// Defaults to `DorTextFieldErrorDisplayMode.onlyWhenUnfocused`.
  final DorTextFieldErrorDisplayMode errorDisplayMode;

  /// Whether to hide the label visually while keeping it for accessibility.
  ///
  /// When true, the label will not be displayed on screen but will still be
  /// announced by screen readers. Defaults to `false`.
  final bool hideLabelVisually;

  const FormzTextField({
    required this.selector,
    required this.onChanged,
    required this.validationMessages,
    this.errorDisplayMode = DorTextFieldErrorDisplayMode.onlyWhenUnfocused,
    super.key,
    this.label,
    this.width,
    this.autofillHints,
    this.keyboardType = TextInputType.text,
    this.inputFormatters,
    this.isPassword = false,
    this.textInputAction,
    this.onSubmitted,
    this.enabled = true,
    this.textCapitalization,
    this.hintText,
    this.helperText,
    this.minLines,
    this.maxLines,
    this.hideLabelVisually = false,
  });

  @override
  State<FormzTextField<B, S>> createState() => _FormzTextFieldState<B, S>();
}

class _FormzTextFieldState<B extends BlocBase<S>, S> extends State<FormzTextField<B, S>> {
  final TextEditingController _textEditingController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _updateText(context.read<B>().state));
  }

  @override
  void dispose() {
    _textEditingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => SizedBox(
    width: widget.width,
    child: BlocListener<B, S>(
      listener: (BuildContext context, S state) => _updateText(state),
      child: BlocSelector<B, S, DorFormzField<dynamic, DorFormzFieldErrorMessages>>(
        selector: widget.selector,
        builder: (BuildContext context, DorFormzField<dynamic, DorFormzFieldErrorMessages> field) {
          final String? validationErrorMessage = field.getValidationErrorMessage(widget.validationMessages);
          return DorTextField(
            label: widget.label,
            controller: _textEditingController,
            textInputAction: widget.textInputAction ?? TextInputAction.next,
            error: !field.isPure && field.error != null && validationErrorMessage == null ? "" : validationErrorMessage,
            hideErrorMessage: field.error != null && validationErrorMessage == null,
            keyboardType: widget.keyboardType,
            autofillHints: widget.autofillHints,
            inputFormatters: widget.inputFormatters,
            isPassword: widget.isPassword,
            onSubmitted: widget.onSubmitted,
            enabled: widget.enabled,
            onFocusChange: (bool hasFocus) {
              if (!hasFocus && field.isPure) {
                widget.onChanged?.call(_textEditingController.text);
              }
            },
            onChanged: widget.onChanged,
            textCapitalization: widget.textCapitalization,
            hint: widget.hintText,
            helper: widget.helperText,
            minLines: widget.minLines,
            maxLines: widget.maxLines,
            errorDisplayMode: widget.errorDisplayMode,
            hideLabelVisually: widget.hideLabelVisually,
          );
        },
      ),
    ),
  );

  void _updateText(S state) => setState(() {
    final String newText = widget.selector(state).value?.toString() ?? '';
    if (newText.isEmpty) {
      return;
    }

    final int lengthDiff = _textEditingController.text.length - newText.length;
    final TextSelection newTextSelection = TextSelection.fromPosition(
      TextPosition(offset: _textEditingController.selection.baseOffset - lengthDiff),
    );
    _textEditingController
      ..text = newText
      ..selection = newTextSelection;
  });
}
