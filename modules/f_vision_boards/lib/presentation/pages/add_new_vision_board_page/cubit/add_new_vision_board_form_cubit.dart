import 'dart:async';

import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:core/presentation/formz/fields/length_restricted_field.dart';
import 'package:core/utils/bloc/dor_cubit.dart';
import 'package:d_firebase_analytics/domain/model/analytics_event.dart';
import 'package:d_firebase_analytics/domain/service/analytics_service.dart';
import 'package:d_notes/domain/models/note.dart';
import 'package:d_paths/domain/models/user_path.dart';
import 'package:d_vision_boards/domain/models/vision_board_details.dart';
import 'package:d_wisdom_stories/domain/model/wisdom_story.dart';
import 'package:f_vision_boards/presentation/pages/add_new_vision_board_page/cubit/add_new_vision_board_form_presentation_event.dart';
import 'package:f_vision_boards/presentation/pages/add_new_vision_board_page/cubit/add_new_vision_board_form_state.dart';
import 'package:injectable/injectable.dart';

const int _titleFieldMaxLength = 150;
const int _descriptionFieldMaxLength = 3000;

@injectable
class AddNewVisionBoardFormCubit extends DorCubit<AddNewVisionBoardFormState>
    with BlocPresentationMixin<AddNewVisionBoardFormState, AddNewVisionBoardFormPresentationEvent> {
  AddNewVisionBoardFormCubit(this._analyticsService)
    : super(
        const AddNewVisionBoardFormState(
          titleField: RequiredLengthRestrictedField.pure(maxLength: _titleFieldMaxLength),
          descriptionField: OptionalLengthRestrictedField.pure(maxLength: _descriptionFieldMaxLength),
        ),
      );

  final AnalyticsService _analyticsService;

  bool isInitialized = false;

  void init({required VisionBoardDetails? visionBoard}) {
    if (visionBoard != null) {
      changeTitle(visionBoard.title);
      changeDescription(visionBoard.description ?? '');
      emit(
        state.copyWith(
          selectedPaths: visionBoard.validPaths,
          selectedNotes: visionBoard.validNotes,
          selectedWisdomStories: visionBoard.validWisdomStories,
        ),
      );
    }
    isInitialized = true;
  }

  void submitForm() {
    final RequiredLengthRestrictedField titleField = RequiredLengthRestrictedField.dirty(
      value: state.titleField.value,
      maxLength: _titleFieldMaxLength,
    );
    final OptionalLengthRestrictedField descriptionField = OptionalLengthRestrictedField.dirty(
      value: state.descriptionField.value,
      maxLength: _descriptionFieldMaxLength,
    );
    emit(state.copyWith(titleField: titleField, descriptionField: descriptionField));
  }

  void changeTitle(String newTitle) {
    final RequiredLengthRestrictedField titleField = RequiredLengthRestrictedField.dirty(
      value: newTitle.trim(),
      maxLength: _titleFieldMaxLength,
    );
    emit(state.copyWith(titleField: titleField));
  }

  void changeDescription(String newDescription) {
    final OptionalLengthRestrictedField descriptionField = OptionalLengthRestrictedField.dirty(
      value: newDescription,
      maxLength: _descriptionFieldMaxLength,
    );
    emit(state.copyWith(descriptionField: descriptionField));
  }

  void setPaths(List<UserPath> paths) {
    emit(state.copyWith(selectedPaths: paths));
    if (isInitialized) {
      logVisionBoardStatus(AnalyticsEventParameterValues.pathsListEdited);
    }
    emitPresentation(const PathsModifiedPresentationEvent());
  }

  void setNotes(List<Note> notes) {
    emit(state.copyWith(selectedNotes: notes));
    if (isInitialized) {
      logVisionBoardStatus(AnalyticsEventParameterValues.notesListEdited);
    }
    emitPresentation(const NotesModifiedPresentationEvent());
  }

  void setWisdomStories(List<WisdomStory> wisdomStories) {
    emit(state.copyWith(selectedWisdomStories: wisdomStories));
    if (isInitialized) {
      logVisionBoardStatus(AnalyticsEventParameterValues.wisdomStoriesListEdited);
    }
    emitPresentation(const WisdomStoriesModifiedPresentationEvent());
  }

  void logVisionBoardStatus(String status) => unawaited(
    _analyticsService.logEvent(
      event: AnalyticsEventTypes.visionBoardEdited,
      parameters: <String, Object>{
        AnalyticsEventParameterKeys.status: status,
      },
    ),
  );
}
