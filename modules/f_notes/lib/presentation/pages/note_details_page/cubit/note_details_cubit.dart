import 'dart:async';

import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:core/utils/bloc/dor_cubit.dart';
import 'package:core/utils/error_handling.dart';
import 'package:d_firebase_analytics/domain/model/analytics_event.dart';
import 'package:d_firebase_analytics/domain/service/analytics_service.dart';
import 'package:d_notes/domain/models/note.dart';
import 'package:d_notes/domain/service/note_service.dart';
import 'package:f_notes/presentation/pages/note_details_page/cubit/note_details_event.dart';
import 'package:f_notes/presentation/pages/note_details_page/cubit/note_details_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class NoteDetailsCubit extends DorCubit<NoteDetailsState>
    with BlocPresentationMixin<NoteDetailsState, NoteDetailsPresentationEvent> {
  final AnalyticsService _analyticsService;
  final NoteService _noteService;

  NoteDetailsCubit(this._analyticsService, this._noteService) : super(const NoteDetailsStateLoading());

  late Note _note;

  Future<void> init({required String noteId}) async {
    emit(const NoteDetailsStateLoading());
    final Either<HttpError, Note> result = await _noteService.getNote(noteId);
    result.fold(
      (HttpError error) => emit(const NoteDetailsStateError()),
      (Note note) {
        _note = note;
        unawaited(
          _analyticsService.logEvent(
            event: AnalyticsEventTypes.noteViewed,
            parameters: <String, Object>{
              AnalyticsEventParameterKeys.noteId: note.id,
            },
          ),
        );
        emit(NoteDetailsStateLoaded(note: _note));
      },
    );
  }

  Future<void> deleteNote() async {
    final Either<HttpError, void> result = await _noteService.deleteNote(_note.id);
    result.fold(
      (HttpError error) => emitPresentation(const NoteDeleteError()),
      (void _) {
        unawaited(
          _analyticsService.logEvent(
            event: AnalyticsEventTypes.noteDeleted,
          ),
        );
        emitPresentation(const NoteDeleted());
      },
    );
  }
}
