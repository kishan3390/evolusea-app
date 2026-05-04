import 'dart:io';

import 'package:core/domain/enums/mood.dart';
import 'package:core/presentation/formz/fields/formz_fields.dart';
import 'package:d_notes/domain/models/note.dart';
import 'package:design_system/presentation/widgets/components/dor_button.dart';
import 'package:design_system/presentation/widgets/components/dor_text_field.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:design_system/utils/mood_extension.dart';
import 'package:f_notes/generated/l10n.dart';
import 'package:f_notes/presentation/pages/add_new_note_page/cubit/add_new_note_form_cubit.dart';
import 'package:f_notes/presentation/pages/add_new_note_page/cubit/add_new_note_form_state.dart';
import 'package:f_notes/presentation/pages/add_new_note_page/cubit/add_new_note_state.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooked_bloc/hooked_bloc.dart';
import 'package:design_system/presentation/widgets/formz_text_field.dart';
import 'package:core/presentation/formz/fields/length_restricted_field.dart';
import 'package:design_system/presentation/widgets/formz_picker_field.dart';
import 'package:design_system/presentation/widgets/components/select_mood_bottom_sheet.dart';

class NewNoteForm extends HookWidget {
  const NewNoteForm({
    required this.addNewNoteFormCubit,
    required this.state,
    required this.onSubmit,
    required this.note,
  });

  final AddNewNoteFormCubit addNewNoteFormCubit;
  final AddNewNoteState state;
  final VoidCallback onSubmit;
  final Note? note;

  @override
  Widget build(BuildContext context) {
    final AddNewNoteFormState formState = useBlocBuilder(addNewNoteFormCubit);
    return BlocProvider<AddNewNoteFormCubit>.value(
      value: addNewNoteFormCubit,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: <Widget>[
                  SizedBox(height: context.spacing.m),
                  FormzTextField<AddNewNoteFormCubit, AddNewNoteFormState>(
                    label: FNotesStrings.of(context).new_note_form_title_field_label,
                    selector: (AddNewNoteFormState state) => state.titleField,
                    onChanged: addNewNoteFormCubit.changeTitle,
                    enabled: state is! AddNewNoteStateLoading,
                    validationMessages: const GenericRequiredLengthRestrictedFieldErrorMessages(),
                    keyboardType: TextInputType.text,
                    hintText: FNotesStrings.of(context).new_note_form_title_field_hint,
                    helperText: FNotesStrings.of(
                      context,
                    ).new_note_form_title_field_helper(formState.titleField.maxLength),
                    errorDisplayMode: DorTextFieldErrorDisplayMode.always,
                  ),
                  SizedBox(height: context.spacing.sm),
                  FormzTextField<AddNewNoteFormCubit, AddNewNoteFormState>(
                    label: FNotesStrings.of(context).new_note_form_description_field_label,
                    selector: (AddNewNoteFormState state) => state.descriptionField,
                    onChanged: addNewNoteFormCubit.changeDescription,
                    enabled: state is! AddNewNoteStateLoading,
                    validationMessages: const GenericOptionalLengthRestrictedFieldErrorMessages(),
                    hintText: FNotesStrings.of(context).new_note_form_description_field_hint,
                    helperText: FNotesStrings.of(
                      context,
                    ).new_note_form_description_field_helper(formState.descriptionField.maxLength),

                    minLines: 3,
                    errorDisplayMode: DorTextFieldErrorDisplayMode.always,
                  ),
                  SizedBox(height: context.spacing.sm),
                  FormzPickerField<AddNewNoteFormCubit, AddNewNoteFormState, Mood>(
                    selector: (AddNewNoteFormState state) => state.moodField,
                    onChanged: addNewNoteFormCubit.changeMood,
                    enabled: state is! AddNewNoteStateLoading && note == null,
                    validationMessages: const GenericDorFormzFieldErrorMessages(),
                    label: FNotesStrings.of(context).new_note_form_mood_field_label,
                    onTap: () async {
                      final Mood? selectedMood = await context.showBottomSheet<Mood>(
                        isScrollControlled: false,
                        useRootNavigator: true,
                        body: SelectMoodBottomSheet(formState.moodField.value),
                      );
                      if (selectedMood != null) {
                        addNewNoteFormCubit.changeMood(selectedMood);
                      }
                      return null;
                    },
                    value: formState.moodField.value,
                    hintText: FNotesStrings.of(context).new_note_form_mood_field_hint,
                    prefixIcon: formState.moodField.value?.icon,
                  ),
                  SizedBox(height: context.spacing.m),
                ],
              ),
            ),
          ),
          SizedBox(height: context.spacing.s),
          DorButton.filled(
            isLoading: state is AddNewNoteStateLoading,
            enabled: _hasChanges(formState, note),
            onPressed: () {
              addNewNoteFormCubit.submitForm();
              if (formState.isValid) {
                onSubmit();
              }
            },
            text: note != null
                ? FNotesStrings.of(context).new_note_page_edit_button_label
                : FNotesStrings.of(context).new_note_form_submit_button_label,
          ),
          if (Platform.isAndroid) SizedBox(height: context.spacing.sm) else SizedBox(height: context.spacing.s),
        ],
      ),
    );
  }

  bool _hasChanges(AddNewNoteFormState formState, Note? note) {
    if (note != null) {
      final bool descriptionChanged = (note.description == null || note.description!.isEmpty)
          ? (formState.descriptionField.value != null && formState.descriptionField.value!.isNotEmpty)
          : formState.descriptionField.value != note.description;
      return formState.titleField.value != note.title || descriptionChanged || formState.moodField.value != note.mood;
    }
    return true;
  }
}
