import 'package:core/utils/hooks/use_once.dart';
import 'package:d_notes/domain/models/note.dart';
import 'package:d_vision_boards/domain/models/create_vision_board_request.dart';
import 'package:d_vision_boards/domain/models/vision_board_details.dart';
import 'package:d_wisdom_stories/domain/model/wisdom_story.dart';
import 'package:design_system/generated/assets.gen.dart';
import 'package:design_system/presentation/widgets/components/dor_dialog.dart';
import 'package:design_system/presentation/widgets/components/dor_error_box.dart';
import 'package:design_system/presentation/widgets/components/dor_loader.dart';
import 'package:design_system/presentation/widgets/components/dor_scaffold.dart';
import 'package:design_system/presentation/widgets/components/dor_top_app_bar.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_vision_boards/generated/l10n.dart';
import 'package:f_vision_boards/presentation/pages/add_new_vision_board_page/cubit/add_new_vision_board_cubit.dart';
import 'package:f_vision_boards/presentation/pages/add_new_vision_board_page/cubit/add_new_vision_board_form_presentation_event.dart';
import 'package:f_vision_boards/presentation/pages/add_new_vision_board_page/cubit/add_new_vision_board_presentation_event.dart';
import 'package:f_vision_boards/presentation/pages/add_new_vision_board_page/cubit/add_new_vision_board_form_cubit.dart';
import 'package:f_vision_boards/presentation/pages/add_new_vision_board_page/cubit/add_new_vision_board_form_state.dart';
import 'package:f_vision_boards/presentation/pages/add_new_vision_board_page/cubit/add_new_vision_board_state.dart';
import 'package:f_vision_boards/presentation/pages/add_new_vision_board_page/widgets/new_vision_board_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooked_bloc/hooked_bloc.dart';
import 'package:d_paths/domain/models/user_path.dart';

class AddNewVisionBoardPage extends HookWidget {
  const AddNewVisionBoardPage({required this.visionBoardId, super.key});

  final String? visionBoardId;

  @override
  Widget build(BuildContext context) {
    final AddNewVisionBoardFormCubit addNewVisionBoardFormCubit = useBloc<AddNewVisionBoardFormCubit>();
    final AddNewVisionBoardCubit cubit = useBloc<AddNewVisionBoardCubit>();
    final AddNewVisionBoardState state = useBlocBuilder(cubit);
    final AddNewVisionBoardFormState formState = useBlocBuilder(addNewVisionBoardFormCubit);

    final bool isEditMode = visionBoardId != null;

    useOnce(() async {
      await cubit.init(visionBoardId: visionBoardId);
      final VisionBoardDetails? visionBoardDetails = cubit.visionBoardDetails;
      addNewVisionBoardFormCubit.init(visionBoard: visionBoardDetails);
    });

    useOnStreamChange(
      cubit.presentation,
      onData: (AddNewVisionBoardPresentationEvent event) => _listener(cubit, event, context),
    );

    useOnStreamChange(
      addNewVisionBoardFormCubit.presentation,
      onData: (AddNewVisionBoardFormPresentationEvent event) =>
          _formListener(addNewVisionBoardFormCubit, event, context),
    );

    final VisionBoardDetails? visionBoardDetails = cubit.visionBoardDetails;
    final bool hasUnsavedChanges = _hasUnsavedChanges(formState, visionBoardDetails);

    return switch (state) {
      AddNewVisionBoardStateLoadingDetails() => DorScaffold(
        showAppBar: true,
        appBar: DorTopAppBar(
          title: isEditMode
              ? FVisionBoardsStrings.of(context).edit_vision_board_page_title
              : FVisionBoardsStrings.of(context).new_vision_board_page_title,
        ),
        body: const Center(child: DorLoader()),
      ),
      AddNewVisionBoardStateDetailsError() => DorScaffold(
        showAppBar: true,
        appBar: DorTopAppBar(
          title: isEditMode
              ? FVisionBoardsStrings.of(context).edit_vision_board_page_title
              : FVisionBoardsStrings.of(context).new_vision_board_page_title,
        ),
        body: DorErrorBox(
          onRetryPressed: () => cubit.init(visionBoardId: visionBoardId),
        ),
      ),
      _ => PopScope(
        canPop: !hasUnsavedChanges,
        onPopInvokedWithResult: (bool didPop, dynamic result) {
          if (!didPop && hasUnsavedChanges) {
            if (isEditMode) {
              _showDiscardChangesDialog(context, () => _logDiscard(cubit, formState));
            } else {
              _showDiscardBoardDialog(
                context,
                () => _logDiscard(cubit, formState),
              );
            }
          }
        },
        child: DorScaffold(
          showAppBar: true,
          appBar: DorTopAppBar(
            title: isEditMode
                ? FVisionBoardsStrings.of(context).edit_vision_board_page_title
                : FVisionBoardsStrings.of(context).new_vision_board_page_title,
            trailingIcon: DorTopAppBarTrailingIcon(
              iconName: Assets.images.svg.icons.close,
              onTap: () {
                if (hasUnsavedChanges) {
                  if (isEditMode) {
                    _showDiscardChangesDialog(context, () => _logDiscard(cubit, formState));
                  } else {
                    _showDiscardBoardDialog(
                      context,
                      () => _logDiscard(cubit, formState),
                    );
                  }
                } else {
                  Navigator.of(context).pop();
                }
              },
              semanticsLabel: FVisionBoardsStrings.of(context).new_vision_board_page_trailing_icon_semantics_label,
            ),
          ),
          body: SafeArea(
            child: NewVisionBoardForm(
              visionBoard: visionBoardDetails,
              isEditMode: isEditMode,
              addNewVisionBoardFormCubit: addNewVisionBoardFormCubit,
              state: state,
              onSubmit: () {
                final CreateVisionBoardRequest request = CreateVisionBoardRequest(
                  title: addNewVisionBoardFormCubit.state.titleField.value!,
                  description: addNewVisionBoardFormCubit.state.descriptionField.value,
                  pathsIds: addNewVisionBoardFormCubit.state.selectedPaths.map((UserPath path) => path.id).toList(),
                  notesIds: addNewVisionBoardFormCubit.state.selectedNotes.map((Note note) => note.id).toList(),
                  wisdomStoriesIds: addNewVisionBoardFormCubit.state.selectedWisdomStories
                      .map((WisdomStory story) => story.id)
                      .toList(),
                );
                if (isEditMode) {
                  cubit.updateVisionBoard(request, visionBoardId!);
                } else {
                  cubit.createVisionBoard(request);
                }
              },
            ),
          ),
        ),
      ),
    };
  }

  void _logDiscard(AddNewVisionBoardCubit cubit, AddNewVisionBoardFormState formState) => cubit.logVisionBoardDiscarded(
    hasTitleFilled: formState.titleField.value != null && formState.titleField.value!.trim().isNotEmpty,
    hasDescriptionFilled:
        formState.descriptionField.value != null && formState.descriptionField.value!.trim().isNotEmpty,
    hasSelectedPaths: formState.selectedPaths.isNotEmpty,
    hasSelectedNotes: formState.selectedNotes.isNotEmpty,
    hasSelectedWisdomStories: formState.selectedWisdomStories.isNotEmpty,
  );

  // Check if there are unsaved changes in the form when user tries to leave the page
  bool _hasUnsavedChanges(AddNewVisionBoardFormState formState, VisionBoardDetails? visionBoard) {
    if (visionBoard != null) {
      final bool descriptionChanged = (visionBoard.description == null || visionBoard.description!.isEmpty)
          ? (formState.descriptionField.value != null && formState.descriptionField.value!.isNotEmpty)
          : formState.descriptionField.value != visionBoard.description;
      final bool pathsChanged =
          formState.selectedPaths.length != visionBoard.validPaths.length ||
          !formState.selectedPaths.every((UserPath path) => visionBoard.pathsIds.contains(path.id));
      final bool notesChanged =
          formState.selectedNotes.length != visionBoard.validNotes.length ||
          !formState.selectedNotes.every((Note note) => visionBoard.notesIds.contains(note.id));
      final bool wisdomStoriesChanged =
          formState.selectedWisdomStories.length != visionBoard.validWisdomStories.length ||
          !formState.selectedWisdomStories.every(
            (WisdomStory story) => visionBoard.wisdomStoriesIds.contains(story.id),
          );
      return formState.titleField.value != visionBoard.title ||
          descriptionChanged ||
          pathsChanged ||
          notesChanged ||
          wisdomStoriesChanged;
    }
    final bool hasTitle = formState.titleField.value != null && formState.titleField.value!.trim().isNotEmpty;
    final bool hasDescription =
        formState.descriptionField.value != null && formState.descriptionField.value!.trim().isNotEmpty;
    return hasTitle || hasDescription;
  }

  // Check if user wants to discard changes when leaving the page
  void _showDiscardChangesDialog(BuildContext context, VoidCallback onDiscard) {
    showAdaptiveDialog<void>(
      barrierDismissible: true,
      context: context,
      builder: (BuildContext context) => DorDialog(
        titleIcon: Assets.images.svg.icons.edit,
        title: FVisionBoardsStrings.of(context).new_vision_board_page_discard_edit_dialog_title,
        message: FVisionBoardsStrings.of(context).new_vision_board_page_discard_edit_dialog_message,
        actions: <DorDialogAction>[
          DorDialogAction(
            onPressed: Navigator.of(context).pop,
            label: FVisionBoardsStrings.of(context).new_vision_board_page_discard_edit_dialog_action_cancel,
          ),
          DorDialogAction(
            onPressed: () {
              onDiscard();
              Navigator.of(context).pop();
              Navigator.of(context).pop();
            },
            label: FVisionBoardsStrings.of(context).new_vision_board_page_discard_edit_dialog_action_discard,
          ),
        ],
      ),
    );
  }

  // Show dialog to discard board when user enters data but doesn't save
  void _showDiscardBoardDialog(BuildContext context, VoidCallback onDiscard) {
    showAdaptiveDialog<void>(
      barrierDismissible: true,
      context: context,
      builder: (BuildContext context) => DorDialog(
        titleIcon: Assets.images.svg.icons.edit,
        title: FVisionBoardsStrings.of(context).new_vision_board_page_discard_changes_dialog_title,
        message: FVisionBoardsStrings.of(context).new_vision_board_page_discard_changes_dialog_message,
        actions: <DorDialogAction>[
          DorDialogAction(
            onPressed: Navigator.of(context).pop,
            label: FVisionBoardsStrings.of(context).new_vision_board_page_discard_changes_dialog_action_cancel,
          ),
          DorDialogAction(
            onPressed: () {
              onDiscard();
              Navigator.of(context).popUntil(
                (Route<dynamic> route) => route.isFirst,
              );
            },
            label: FVisionBoardsStrings.of(context).new_vision_board_page_discard_changes_dialog_action_discard,
          ),
        ],
      ),
    );
  }

  // React to maincubit events like vision board updated, added, or failed
  void _listener(AddNewVisionBoardCubit cubit, AddNewVisionBoardPresentationEvent event, BuildContext context) {
    switch (event) {
      case VisionBoardUpdated():
        Navigator.of(context).pop();
        context.showSnackBar(
          message: FVisionBoardsStrings.of(
            context,
          ).vision_board_updated_snackbar_message,
        );
        break;
      case AddNewVisionBoardSuccess():
        Navigator.of(context).popUntil(
          (Route<dynamic> route) => route.isFirst,
        );
        context.showSnackBar(
          message: FVisionBoardsStrings.of(context).vision_board_added_snackbar_message,
        );
        break;

      case AddNewVisionBoardFailure():
        context.showSnackBar(
          message: FVisionBoardsStrings.of(context).new_vision_board_page_failure_snackbar_message,
        );
        break;
    }
  }

  // React to form changes like adding/removing paths, notes, or wisdom stories
  void _formListener(
    AddNewVisionBoardFormCubit addNewVisionBoardFormCubit,
    AddNewVisionBoardFormPresentationEvent event,
    BuildContext context,
  ) {
    switch (event) {
      case PathsModifiedPresentationEvent():
        context.showSnackBar(
          message: FVisionBoardsStrings.of(context).vision_board_paths_modified_snackbar_message,
        );
        break;
      case NotesModifiedPresentationEvent():
        context.showSnackBar(
          message: FVisionBoardsStrings.of(context).vision_board_notes_modified_snackbar_message,
        );
        break;
      case WisdomStoriesModifiedPresentationEvent():
        context.showSnackBar(
          message: FVisionBoardsStrings.of(context).vision_board_wisdom_stories_modified_snackbar_message,
        );
        break;
    }
  }
}
