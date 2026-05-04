import 'package:core/presentation/formz/fields/formz_fields.dart';
import 'package:design_system/presentation/widgets/components/dor_picker_field.dart';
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
/// FormzPickerField<LoginCubit, LoginState>(
///   selector: (state) => state.profileField,
///   onChanged: (value) => profileCubit.profileChanged(value),
///   validationMessages: ProfileFieldValidationMessages(),
///   label: 'Profile',
///   onTap: () => context.showBottomSheet(builder: (BuildContext context) => const ProfileBottomSheet()),
///   value: profileCubit.profile,
/// )
/// ```
class FormzPickerField<B extends BlocBase<S>, S, T> extends StatefulWidget {
  /// Optional label text to display above the text field.
  final String label;

  /// Callback that is called when the text in the field changes.
  final ValueChanged<T> onChanged;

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

  /// Called when the user taps the picker field.
  final Future<T?> Function() onTap;

  /// The currently selected value.
  final T? value;

  /// The icon to display at the start of the picker field.
  final String? prefixIcon;

  const FormzPickerField({
    required this.selector,
    required this.onChanged,
    required this.validationMessages,
    required this.label,
    required this.onTap,
    required this.value,
    super.key,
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
    this.prefixIcon,
  });

  @override
  State<FormzPickerField<B, S, T>> createState() => _FormzPickerFieldState<B, S, T>();
}

class _FormzPickerFieldState<B extends BlocBase<S>, S, T> extends State<FormzPickerField<B, S, T>> {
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
          return DorPickerField<T>(
            label: widget.label,
            controller: _textEditingController,
            error: !field.isPure && field.error != null && validationErrorMessage == null ? '' : validationErrorMessage,
            hideErrorMessage: field.error != null && validationErrorMessage == null,
            enabled: widget.enabled,
            onChanged: widget.onChanged,
            hintText: widget.hintText,
            helperText: widget.helperText,
            value: widget.selector(context.read<B>().state).value as T?,
            prefixIcon: widget.prefixIcon,
            onTap: () async {
              final T? selectedValue = await widget.onTap();
              if (selectedValue != null) {
                widget.onChanged(selectedValue);
              }
            },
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
