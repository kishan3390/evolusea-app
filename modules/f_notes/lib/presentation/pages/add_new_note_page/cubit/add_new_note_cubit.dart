import 'dart:async';

import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:core/utils/bloc/dor_cubit.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/http_errors.dart';
import 'package:d_firebase_analytics/domain/model/analytics_event.dart';
import 'package:d_notes/domain/models/create_note_request.dart';
import 'package:d_notes/domain/models/note.dart';
import 'package:f_notes/presentation/pages/add_new_note_page/cubit/add_new_note_presentation_event.dart';
import 'package:f_notes/presentation/pages/add_new_note_page/cubit/add_new_note_state.dart';
import 'package:d_firebase_analytics/domain/service/analytics_service.dart';
import 'package:d_notes/domain/service/note_service.dart';

import 'package:injectable/injectable.dart';

@injectable
class AddNewNoteCubit extends DorCubit<AddNewNoteState>
    with BlocPresentationMixin<AddNewNoteState, AddNewNotePresentationEvent> {
  final AnalyticsService _analyticsService;
  final NoteService _noteService;

  AddNewNoteCubit(this._analyticsService, this._noteService) : super(const AddNewNoteStateInitial()) {}

  bool _isEditMode = false;

  Future<void> init({required bool isEditMode}) async {
    _isEditMode = isEditMode;

    if (_isEditMode) {
      logNoteEditViewed();
    } else {
      logNoteCreateViewed();
    }
  }

  Future<void> createNote(CreateNoteRequest request) async {
    emit(const AddNewNoteStateLoading());
    final Either<HttpError, Note> result = await _noteService.createNote(request);
    result.fold(
      (HttpError error) => emitPresentation(const AddNewNoteFailure()),
      (Note note) {
        unawaited(
          _analyticsService.logEvent(
            event: AnalyticsEventTypes.noteCreated,
            parameters: <String, Object>{
              AnalyticsEventParameterKeys.mood: note.mood.value,
            },
          ),
        );
        emitPresentation(const AddNewNoteSuccess());
      },
    );
    if (!isClosed) {
      emit(const AddNewNoteStateInitial());
    }
  }

  Future<void> updateNote(CreateNoteRequest request, String noteId) async {
    emit(const AddNewNoteStateLoading());
    final Either<HttpError, Note> result = await _noteService.updateNote(request, noteId);
    result.fold(
      (HttpError error) => emitPresentation(const AddNewNoteFailure()),
      (Note note) {
        unawaited(
          _analyticsService.logEvent(
            event: AnalyticsEventTypes.noteEdited,
          ),
        );
        emitPresentation(const NoteUpdated());
      },
    );
    if (!isClosed) {
      emit(const AddNewNoteStateInitial());
    }
  }

  void logNoteDiscarded() {
    unawaited(_analyticsService.logEvent(event: AnalyticsEventTypes.noteDiscarded));
  }

  void logNoteCreateViewed() {
    unawaited(_analyticsService.logEvent(event: AnalyticsEventTypes.noteCreateViewed));
  }

  void logNoteEditViewed() {
    unawaited(_analyticsService.logEvent(event: AnalyticsEventTypes.noteEditViewed));
  }
}
