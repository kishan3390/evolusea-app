import 'dart:io';

import 'package:collection/collection.dart';
import 'package:core/presentation/formz/fields/length_restricted_field.dart';
import 'package:d_notes/domain/models/note.dart';
import 'package:d_paths/domain/models/user_path.dart';
import 'package:d_vision_boards/domain/models/vision_board_details.dart';
import 'package:d_wisdom_stories/domain/model/wisdom_story.dart';
import 'package:design_system/generated/assets.gen.dart';
import 'package:design_system/presentation/widgets/components/dor_button.dart';
import 'package:design_system/presentation/widgets/components/dor_text_field.dart';
import 'package:design_system/presentation/widgets/components/note_list_tile.dart';
import 'package:design_system/presentation/widgets/components/path_list_tile.dart';
import 'package:design_system/presentation/widgets/components/wisdom_story_item.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:design_system/utils/mood_extension.dart';
import 'package:f_vision_boards/generated/l10n.dart';
import 'package:f_vision_boards/presentation/pages/add_new_vision_board_page/cubit/add_new_vision_board_form_cubit.dart';
import 'package:f_vision_boards/presentation/pages/add_new_vision_board_page/cubit/add_new_vision_board_form_state.dart';
import 'package:f_vision_boards/presentation/pages/add_new_vision_board_page/cubit/add_new_vision_board_state.dart';
import 'package:f_vision_boards/presentation/pages/add_new_vision_board_page/widgets/select_multiple_notes/select_multiple_notes_bottom_sheet.dart';
import 'package:f_vision_boards/presentation/pages/add_new_vision_board_page/widgets/select_multiple_paths/select_multiple_paths_bottom_sheet.dart';
import 'package:f_vision_boards/presentation/pages/add_new_vision_board_page/widgets/select_multiple_wisdom_stories/select_multiple_wisdom_stories_bottom_sheet.dart';
import 'package:f_vision_boards/presentation/widgets/vision_board_item_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hooked_bloc/hooked_bloc.dart';
import 'package:design_system/presentation/widgets/formz_text_field.dart';
import 'package:design_system/utils/time_to_read_extension.dart';

class NewVisionBoardForm extends HookWidget {
  const NewVisionBoardForm({
    required this.addNewVisionBoardFormCubit,
    required this.state,
    required this.onSubmit,
    required this.visionBoard,
    required this.isEditMode,
  });

  final AddNewVisionBoardFormCubit addNewVisionBoardFormCubit;
  final AddNewVisionBoardState state;
  final VoidCallback onSubmit;
  final VisionBoardDetails? visionBoard;
  final bool isEditMode;

  @override
  Widget build(BuildContext context) {
    final AddNewVisionBoardFormState formState = useBlocBuilder(addNewVisionBoardFormCubit);
    return BlocProvider<AddNewVisionBoardFormCubit>.value(
      value: addNewVisionBoardFormCubit,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: context.spacing.sm),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        SizedBox(height: context.spacing.m),
                        Text(
                          FVisionBoardsStrings.of(context).new_vision_board_page_about_section_title,
                          style: context.typography.labelLarge,
                          textAlign: TextAlign.left,
                        ),
                        SizedBox(height: context.spacing.s),
                        FormzTextField<AddNewVisionBoardFormCubit, AddNewVisionBoardFormState>(
                          label: FVisionBoardsStrings.of(context).new_vision_board_form_title_field_label,
                          selector: (AddNewVisionBoardFormState state) => state.titleField,
                          onChanged: addNewVisionBoardFormCubit.changeTitle,
                          enabled: state is! AddNewVisionBoardStateLoading,
                          validationMessages: const GenericRequiredLengthRestrictedFieldErrorMessages(),
                          keyboardType: TextInputType.text,
                          hintText: FVisionBoardsStrings.of(context).new_vision_board_form_title_field_hint,
                          helperText: FVisionBoardsStrings.of(
                            context,
                          ).new_vision_board_form_title_field_helper(formState.titleField.maxLength),
                          errorDisplayMode: DorTextFieldErrorDisplayMode.always,
                        ),
                        SizedBox(height: context.spacing.sm),
                        FormzTextField<AddNewVisionBoardFormCubit, AddNewVisionBoardFormState>(
                          label: FVisionBoardsStrings.of(context).new_vision_board_form_description_field_label,
                          selector: (AddNewVisionBoardFormState state) => state.descriptionField,
                          onChanged: addNewVisionBoardFormCubit.changeDescription,
                          enabled: state is! AddNewVisionBoardStateLoading,
                          validationMessages: const GenericOptionalLengthRestrictedFieldErrorMessages(),
                          hintText: FVisionBoardsStrings.of(context).new_vision_board_form_description_field_hint,
                          helperText: FVisionBoardsStrings.of(
                            context,
                          ).new_vision_board_form_description_field_helper(formState.descriptionField.maxLength),
                          minLines: 5,
                          errorDisplayMode: DorTextFieldErrorDisplayMode.always,
                        ),
                        SizedBox(height: context.spacing.m),
                        _PathsSection(
                          formCubit: addNewVisionBoardFormCubit,
                          formState: formState,
                          enabled: state is! AddNewVisionBoardStateLoading,
                          isEditMode: isEditMode,
                        ),
                        SizedBox(height: context.spacing.m),
                      ],
                    ),
                  ),
                  _NotesSection(
                    formCubit: addNewVisionBoardFormCubit,
                    formState: formState,
                    enabled: state is! AddNewVisionBoardStateLoading,
                    isEditMode: isEditMode,
                  ),
                  SizedBox(height: context.spacing.m),
                  _WisdomStoriesSection(
                    formCubit: addNewVisionBoardFormCubit,
                    formState: formState,
                    enabled: state is! AddNewVisionBoardStateLoading,
                    isEditMode: isEditMode,
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: context.spacing.s),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: context.spacing.sm),
            child: DorButton.filled(
              isLoading: state is AddNewVisionBoardStateLoading,
              enabled: _hasChanges(formState, visionBoard),
              onPressed: () {
                addNewVisionBoardFormCubit.submitForm();
                if (formState.isValid) {
                  onSubmit();
                }
              },
              text: isEditMode
                  ? FVisionBoardsStrings.of(context).edit_vision_board_form_submit_button_label
                  : FVisionBoardsStrings.of(context).new_vision_board_form_submit_button_label,
            ),
          ),
          if (Platform.isAndroid) SizedBox(height: context.spacing.sm) else SizedBox(height: context.spacing.s),
        ],
      ),
    );
  }

  bool _hasChanges(AddNewVisionBoardFormState formState, VisionBoardDetails? visionBoard) {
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
    return true;
  }
}

class _PathsSection extends HookWidget {
  const _PathsSection({
    required this.formCubit,
    required this.formState,
    required this.enabled,
    required this.isEditMode,
  });

  final AddNewVisionBoardFormCubit formCubit;
  final AddNewVisionBoardFormState formState;
  final bool enabled;
  final bool isEditMode;

  @override
  Widget build(BuildContext context) {
    final FVisionBoardsStrings strings = FVisionBoardsStrings.of(context);

    Future<void> showSelectPathsBottomSheet() async {
      await context.showBottomSheet<void>(
        body: SelectMultiplePathsBottomSheet(
          onPathsSelected: formCubit.setPaths,
          previouslySelectedPaths: formState.selectedPaths,
        ),
      );
    }

    return VisionBoardItemSection(
      title: strings.new_vision_board_form_paths_section_title,
      description: strings.new_vision_board_form_paths_section_description,
      child: formState.selectedPaths.isEmpty
          ? null
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                ...formState.selectedPaths.map(
                  (UserPath path) => Padding(
                    padding: EdgeInsets.only(bottom: context.spacing.xs),
                    child: PathListTile(
                      title: path.title,
                      onTap: () {},
                      status: path.status,
                      enabled: enabled,
                      trailing: SvgPicture.asset(
                        Assets.images.svg.icons.navigateNext,
                        height: context.spacing.sm,
                        width: context.spacing.sm,
                        fit: BoxFit.contain,
                        colorFilter: ColorFilter.mode(
                          (!enabled) ? context.colors.secondary.shade40.withValues(alpha: 0.4) : context.colors.primary,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
      buttonLabel: strings.new_vision_board_form_paths_section_button_label,
      buttonEditLabel: isEditMode && formState.selectedPaths.isNotEmpty
          ? strings.new_vision_board_form_paths_section_edit_button
          : strings.new_vision_board_form_paths_section_include_more_button,
      onButtonPressed: enabled ? showSelectPathsBottomSheet : null,
    );
  }
}

class _NotesSection extends HookWidget {
  const _NotesSection({
    required this.formCubit,
    required this.formState,
    required this.enabled,
    required this.isEditMode,
  });

  final AddNewVisionBoardFormCubit formCubit;
  final AddNewVisionBoardFormState formState;
  final bool enabled;
  final bool isEditMode;

  @override
  Widget build(BuildContext context) {
    final FVisionBoardsStrings strings = FVisionBoardsStrings.of(context);

    Future<void> showSelectNotesBottomSheet() async {
      await context.showBottomSheet<void>(
        body: SelectMultipleNotesBottomSheet(
          onNotesSelected: formCubit.setNotes,
          previouslySelectedNotes: formState.selectedNotes,
        ),
      );
    }

    return VisionBoardItemSection(
      padding: EdgeInsets.symmetric(horizontal: context.spacing.sm),
      title: strings.new_vision_board_form_notes_section_title,
      description: strings.new_vision_board_form_notes_section_description,
      child: formState.selectedNotes.isEmpty
          ? null
          : SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: context.spacing.sm),
                child: IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: formState.selectedNotes
                        .mapIndexed(
                          (int index, Note note) => Padding(
                            padding: EdgeInsets.only(
                              right: index < formState.selectedNotes.length - 1 ? context.spacing.xs : 0,
                            ),
                            child: SizedBox(
                              width: MediaQuery.of(context).size.width - context.spacing.sm * 2,
                              child: NoteListTile(
                                onTap: () {},
                                icon: note.mood.icon,
                                title: note.mood.toString(),
                                secondaryTitle: note.title,
                                description: note.description,
                              ),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ),
              ),
            ),
      buttonLabel: strings.new_vision_board_form_notes_section_button_label,
      buttonEditLabel: isEditMode && formState.selectedNotes.isNotEmpty
          ? strings.new_vision_board_form_notes_section_edit_button
          : strings.new_vision_board_form_notes_section_include_more_button,
      onButtonPressed: enabled ? showSelectNotesBottomSheet : null,
    );
  }
}

class _WisdomStoriesSection extends HookWidget {
  const _WisdomStoriesSection({
    required this.formCubit,
    required this.formState,
    required this.enabled,
    required this.isEditMode,
  });

  final AddNewVisionBoardFormCubit formCubit;
  final AddNewVisionBoardFormState formState;
  final bool enabled;
  final bool isEditMode;

  @override
  Widget build(BuildContext context) {
    final FVisionBoardsStrings strings = FVisionBoardsStrings.of(context);

    Future<void> showSelectWisdomStoriesBottomSheet() async {
      await context.showBottomSheet<void>(
        body: SelectMultipleWisdomStoriesBottomSheet(
          onWisdomStoriesSelected: formCubit.setWisdomStories,
          previouslySelectedWisdomStories: formState.selectedWisdomStories,
        ),
      );
    }

    return VisionBoardItemSection(
      padding: EdgeInsets.symmetric(horizontal: context.spacing.sm),
      title: strings.new_vision_board_form_wisdom_stories_section_title,
      description: strings.new_vision_board_form_wisdom_stories_section_description,
      child: formState.selectedWisdomStories.isEmpty
          ? null
          : SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: context.spacing.sm),
                child: IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: formState.selectedWisdomStories
                        .mapIndexed(
                          (int index, WisdomStory story) => Padding(
                            padding: EdgeInsets.only(
                              right: index < formState.selectedWisdomStories.length - 1 ? context.spacing.xs : 0,
                            ),
                            child: SizedBox(
                              width: 160,
                              child: WisdomStoryItem(
                                title: story.title,
                                imageUrl: story.imageUrl,
                                timeToRead: story.timeToRead.toFormattedString(context),
                                onTap: () {},
                              ),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ),
              ),
            ),
      buttonLabel: strings.new_vision_board_form_wisdom_stories_section_button_label,
      buttonEditLabel: isEditMode && formState.selectedWisdomStories.isNotEmpty
          ? strings.new_vision_board_form_wisdom_stories_section_edit_button
          : strings.new_vision_board_form_wisdom_stories_section_include_more_button,
      onButtonPressed: enabled ? showSelectWisdomStoriesBottomSheet : null,
    );
  }
}
