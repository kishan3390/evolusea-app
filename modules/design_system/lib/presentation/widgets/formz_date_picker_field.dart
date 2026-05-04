import 'package:core/presentation/formz/fields/formz_fields.dart';
import 'package:design_system/presentation/widgets/components/dor_date_picker_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// A form date picker field that automatically handles validation and updates based on a Formz field in a Bloc state.
///
/// This widget connects to a Bloc state containing a [DorFormzField] with a [DateTime] value and displays validation errors
/// based on the field's state. It handles date selection automatically.
///
/// Example usage:
/// ```dart
/// FormzDatePickerField<AddNewPathFormCubit, AddNewPathFormState>(
///   selector: (state) => state.dateField,
///   onChanged: (value) => addNewPathFormCubit.changeDate(value),
///   validationMessages: GenericDorFormzFieldErrorMessages(),
///   label: 'Date',
///   firstDate: DateTime(2000),
///   lastDate: DateTime(2100),
/// )
/// ```
class FormzDatePickerField<B extends BlocBase<S>, S> extends StatelessWidget {
  /// Optional label text to display above the date picker field.
  final String label;

  /// Callback that is called when the date in the field changes.
  final ValueChanged<DateTime> onChanged;

  /// Function that extracts a [DorFormzField] from the bloc state.
  final BlocWidgetSelector<S, DorFormzField<dynamic, DorFormzFieldErrorMessages>> selector;

  /// Optional custom width for the date picker field.
  final double? width;

  /// Object that provides error messages for the field's validation errors.
  final DorFormzFieldErrorMessages validationMessages;

  /// Whether the date picker field is enabled.
  /// Defaults to `true`.
  final bool enabled;

  /// The earliest date the user can select.
  final DateTime firstDate;

  /// The latest date the user can select.
  final DateTime lastDate;

  /// The initial date to display when the date picker is first shown.
  final DateTime? initialDate;

  /// Optional hint text to display in the date picker field.
  final String? hintText;

  const FormzDatePickerField({
    required this.selector,
    required this.onChanged,
    required this.validationMessages,
    required this.label,
    required this.firstDate,
    required this.lastDate,
    super.key,
    this.width,
    this.enabled = true,
    this.initialDate,
    this.hintText,
  });

  @override
  Widget build(BuildContext context) => SizedBox(
    width: width,
    child: BlocSelector<B, S, DorFormzField<dynamic, DorFormzFieldErrorMessages>>(
      selector: selector,
      builder: (BuildContext context, DorFormzField<dynamic, DorFormzFieldErrorMessages> field) {
        final String? validationErrorMessage = field.getValidationErrorMessage(validationMessages);
        return DorDatePickerField(
          label: label,
          value: field.value as DateTime?,
          onChanged: onChanged,
          firstDate: firstDate,
          lastDate: lastDate,
          initialDate: initialDate ?? field.value as DateTime?,
          error: !field.isPure && field.error != null && validationErrorMessage == null ? '' : validationErrorMessage,
          hideErrorMessage: field.error != null && validationErrorMessage == null,
          enabled: enabled,
          hintText: hintText,
        );
      },
    ),
  );
}
