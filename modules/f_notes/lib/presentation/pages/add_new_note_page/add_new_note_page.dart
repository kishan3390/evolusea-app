import 'package:core/utils/hooks/use_once.dart';
import 'package:d_notes/domain/models/create_note_request.dart';
import 'package:d_notes/domain/models/note.dart';
import 'package:design_system/generated/assets.gen.dart';
import 'package:design_system/presentation/widgets/components/dor_dialog.dart';
import 'package:design_system/presentation/widgets/components/dor_scaffold.dart';
import 'package:design_system/presentation/widgets/components/dor_top_app_bar.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_notes/generated/l10n.dart';
import 'package:f_notes/presentation/pages/add_new_note_page/cubit/add_new_note_cubit.dart';
import 'package:f_notes/presentation/pages/add_new_note_page/cubit/add_new_note_presentation_event.dart';
import 'package:f_notes/presentation/pages/add_new_note_page/widgets/new_note_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooked_bloc/hooked_bloc.dart';
import 'package:f_notes/presentation/pages/add_new_note_page/cubit/add_new_note_form_cubit.dart';
import 'package:f_notes/presentation/pages/add_new_note_page/cubit/add_new_note_form_state.dart';
import 'package:f_notes/presentation/pages/add_new_note_page/cubit/add_new_note_state.dart';

class AddNewNotePage extends HookWidget {
  const AddNewNotePage({required this.note, required this.popToRouteName, super.key});

  final Note? note;
  final String? popToRouteName;

  @override
  Widget build(BuildContext context) {
    final AddNewNoteFormCubit addNewNoteFormCubit = useBloc<AddNewNoteFormCubit>();
    final AddNewNoteCubit cubit = useBloc<AddNewNoteCubit>();
    final AddNewNoteState state = useBlocBuilder(cubit);
    final AddNewNoteFormState formState = useBlocBuilder(addNewNoteFormCubit);

    final bool isEditMode = note != null;

    useOnce(() {
      cubit.init(isEditMode: isEditMode);
      addNewNoteFormCubit.init(note: note);
    });

    useOnStreamChange(
      cubit.presentation,
      onData: (AddNewNotePresentationEvent event) => _listener(cubit, event, context),
    );

    final bool hasUnsavedChanges = _hasUnsavedChanges(formState, note);

    return PopScope(
      canPop: !hasUnsavedChanges,
      onPopInvokedWithResult: (bool didPop, dynamic result) {
        if (!didPop && hasUnsavedChanges) {
          isEditMode ? _showDiscardChangesDialog(context) : _showDiscardNoteDialog(context, cubit.logNoteDiscarded);
        }
      },
      child: DorScaffold(
        showAppBar: true,
        appBar: DorTopAppBar(
          title: FNotesStrings.of(context).new_note_page_title,
          trailingIcon: DorTopAppBarTrailingIcon(
            iconName: Assets.images.svg.icons.close,
            onTap: () {
              if (hasUnsavedChanges) {
                isEditMode
                    ? _showDiscardChangesDialog(context)
                    : _showDiscardNoteDialog(context, cubit.logNoteDiscarded);
              } else {
                Navigator.of(context).pop();
              }
            },
            semanticsLabel: FNotesStrings.of(context).new_note_page_trailing_icon_semantics_label,
          ),
        ),
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: context.spacing.sm),
            child: NewNoteForm(
              note: note,
              addNewNoteFormCubit: addNewNoteFormCubit,
              state: state,
              onSubmit: () => isEditMode
                  ? cubit.updateNote(
                      CreateNoteRequest(
                        title: addNewNoteFormCubit.state.titleField.value!,
                        description: addNewNoteFormCubit.state.descriptionField.value,
                        mood: addNewNoteFormCubit.state.moodField.value!,
                        anonymousSharingEnabled: true,
                      ),
                      note!.id,
                    )
                  : cubit.createNote(
                      CreateNoteRequest(
                        title: addNewNoteFormCubit.state.titleField.value!,
                        description: addNewNoteFormCubit.state.descriptionField.value,
                        mood: addNewNoteFormCubit.state.moodField.value!,
                        anonymousSharingEnabled: true,
                      ),
                    ),
            ),
          ),
        ),
      ),
    );
  }

  bool _hasUnsavedChanges(AddNewNoteFormState formState, Note? note) {
    if (note != null) {
      final bool descriptionChanged = (note.description == null || note.description!.isEmpty)
          ? (formState.descriptionField.value != null && formState.descriptionField.value!.isNotEmpty)
          : formState.descriptionField.value != note.description;
      return formState.titleField.value != note.title || descriptionChanged || formState.moodField.value != note.mood;
    }
    final bool hasTitle = formState.titleField.value != null && formState.titleField.value!.trim().isNotEmpty;
    final bool hasDescription =
        formState.descriptionField.value != null && formState.descriptionField.value!.trim().isNotEmpty;
    final bool hasMood = formState.moodField.value != null;
    return hasTitle || hasDescription || hasMood;
  }

  void _showDiscardNoteDialog(BuildContext context, VoidCallback onDiscard) {
    showAdaptiveDialog<void>(
      barrierDismissible: true,
      context: context,
      builder: (BuildContext context) => DorDialog(
        titleIcon: Assets.images.svg.icons.addNote,
        title: FNotesStrings.of(context).new_note_page_discard_changes_dialog_title,
        message: FNotesStrings.of(context).new_note_page_discard_changes_dialog_message,
        actions: <DorDialogAction>[
          DorDialogAction(
            onPressed: Navigator.of(context).pop,
            label: FNotesStrings.of(context).new_note_page_discard_changes_dialog_action_cancel,
          ),
          DorDialogAction(
            onPressed: () {
              onDiscard();
              Navigator.of(context).popUntil(
                (Route<dynamic> route) =>
                    popToRouteName != null ? route.settings.name == popToRouteName : route.isFirst,
              );
            },
            label: FNotesStrings.of(context).new_note_page_discard_changes_dialog_action_discard,
          ),
        ],
      ),
    );
  }

  void _showDiscardChangesDialog(BuildContext context) {
    showAdaptiveDialog<void>(
      barrierDismissible: true,
      context: context,
      builder: (BuildContext context) => DorDialog(
        titleIcon: Assets.images.svg.icons.noteEdit,
        title: FNotesStrings.of(context).new_note_page_discard_edit_dialog_title,
        message: FNotesStrings.of(context).new_note_page_discard_edit_dialog_message,
        actions: <DorDialogAction>[
          DorDialogAction(
            onPressed: Navigator.of(context).pop,
            label: FNotesStrings.of(context).new_note_page_discard_edit_dialog_action_cancel,
          ),
          DorDialogAction(
            onPressed: () {
              Navigator.of(context).pop();
              Navigator.of(context).pop();
            },
            label: FNotesStrings.of(context).new_note_page_discard_edit_dialog_action_discard,
          ),
        ],
      ),
    );
  }

  void _listener(AddNewNoteCubit cubit, AddNewNotePresentationEvent event, BuildContext context) {
    switch (event) {
      case NoteUpdated():
        Navigator.of(context).popUntil(
          (Route<dynamic> route) => popToRouteName != null ? route.settings.name == popToRouteName : route.isFirst,
        );
        context.showSnackBar(
          message: FNotesStrings.of(context).note_updated_snackbar_message,
        );
        break;
      case AddNewNoteSuccess():
        Navigator.of(context).popUntil(
          (Route<dynamic> route) => popToRouteName != null ? route.settings.name == popToRouteName : route.isFirst,
        );
        context.showSnackBar(
          message: FNotesStrings.of(context).note_added_snackbar_message,
        );
        break;

      case AddNewNoteFailure():
        context.showSnackBar(message: FNotesStrings.of(context).new_note_page_failure_snackbar_message);
        break;
    }
  }
}
