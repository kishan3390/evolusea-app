import 'dart:io';

import 'package:core/utils/extensions/date_time_extension.dart';
import 'package:d_paths/domain/models/user_path.dart';
import 'package:design_system/presentation/widgets/components/dor_button.dart';
import 'package:design_system/presentation/widgets/components/dor_text_field.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_paths/generated/l10n.dart';
import 'package:f_paths/presentation/pages/add_new_note_page/cubit/add_new_path_form_cubit.dart';
import 'package:f_paths/presentation/pages/add_new_note_page/cubit/add_new_path_form_state.dart';
import 'package:f_paths/presentation/pages/add_new_note_page/cubit/add_new_path_state.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooked_bloc/hooked_bloc.dart';
import 'package:design_system/presentation/widgets/formz_text_field.dart';
import 'package:design_system/presentation/widgets/formz_date_picker_field.dart';
import 'package:core/presentation/formz/fields/length_restricted_field.dart';
import 'package:core/presentation/formz/fields/formz_fields.dart';

class NewPathForm extends HookWidget {
  const NewPathForm({
    required this.addNewPathFormCubit,
    required this.state,
    required this.onSubmit,
    required this.path,
  });

  final AddNewPathFormCubit addNewPathFormCubit;
  final AddNewPathState state;
  final VoidCallback onSubmit;
  final UserPath? path;

  @override
  Widget build(BuildContext context) {
    final AddNewPathFormState formState = useBlocBuilder(addNewPathFormCubit);
    return BlocProvider<AddNewPathFormCubit>.value(
      value: addNewPathFormCubit,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: <Widget>[
                  SizedBox(height: context.spacing.m),
                  FormzTextField<AddNewPathFormCubit, AddNewPathFormState>(
                    label: FPathsStrings.of(context).new_path_form_title_field_label,
                    selector: (AddNewPathFormState state) => state.titleField,
                    onChanged: addNewPathFormCubit.changeTitle,
                    enabled: state is! AddNewPathStateLoading,
                    validationMessages: const GenericRequiredLengthRestrictedFieldErrorMessages(),
                    keyboardType: TextInputType.text,
                    hintText: FPathsStrings.of(context).new_path_form_title_field_hint,
                    helperText: FPathsStrings.of(
                      context,
                    ).new_path_form_title_field_helper(formState.titleField.maxLength),
                    errorDisplayMode: DorTextFieldErrorDisplayMode.always,
                  ),
                  SizedBox(height: context.spacing.sm),
                  FormzTextField<AddNewPathFormCubit, AddNewPathFormState>(
                    label: FPathsStrings.of(context).new_path_form_description_field_label,
                    selector: (AddNewPathFormState state) => state.descriptionField,
                    onChanged: addNewPathFormCubit.changeDescription,
                    enabled: state is! AddNewPathStateLoading,
                    validationMessages: const GenericOptionalLengthRestrictedFieldErrorMessages(),
                    hintText: FPathsStrings.of(context).new_path_form_description_field_hint,
                    helperText: FPathsStrings.of(
                      context,
                    ).new_path_form_description_field_helper(formState.descriptionField.maxLength),

                    minLines: 3,
                    errorDisplayMode: DorTextFieldErrorDisplayMode.always,
                  ),
                  SizedBox(height: context.spacing.sm),
                  FormzDatePickerField<AddNewPathFormCubit, AddNewPathFormState>(
                    selector: (AddNewPathFormState state) => state.dateField,
                    onChanged: addNewPathFormCubit.changeDate,
                    enabled: state is! AddNewPathStateLoading,
                    validationMessages: const GenericDorFormzFieldErrorMessages(),
                    label: FPathsStrings.of(context).new_path_form_date_field_label,
                    firstDate: path?.date.startOfDay ?? DateTime.now().startOfDay,
                    lastDate: DateTime.now().add(const Duration(days: 365)),
                    initialDate: formState.dateField.value ?? DateTime.now(),
                    hintText: FPathsStrings.of(context).new_path_form_date_field_hint,
                  ),
                  SizedBox(height: context.spacing.m),
                ],
              ),
            ),
          ),
          SizedBox(height: context.spacing.s),
          DorButton.filled(
            isLoading: state is AddNewPathStateLoading,
            enabled: _hasChanges(formState, path),
            onPressed: () {
              addNewPathFormCubit.submitForm();
              if (formState.isValid) {
                onSubmit();
              }
            },
            text: path != null
                ? FPathsStrings.of(context).new_path_page_edit_button_label
                : FPathsStrings.of(context).new_path_form_submit_button_label,
          ),
          if (Platform.isAndroid) SizedBox(height: context.spacing.sm) else SizedBox(height: context.spacing.s),
        ],
      ),
    );
  }

  bool _hasChanges(AddNewPathFormState formState, UserPath? path) {
    if (path != null) {
      final bool descriptionChanged = (path.description == null || path.description!.isEmpty)
          ? (formState.descriptionField.value != null && formState.descriptionField.value!.isNotEmpty)
          : formState.descriptionField.value != path.description;
      return formState.titleField.value != path.title || descriptionChanged || formState.dateField.value != path.date;
    }
    return true;
  }
}
