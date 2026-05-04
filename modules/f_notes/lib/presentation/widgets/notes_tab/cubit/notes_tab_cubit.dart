import 'dart:async';

import 'package:d_firebase_analytics/domain/model/analytics_event.dart';
import 'package:d_firebase_analytics/domain/service/analytics_service.dart';
import 'package:d_notes/domain/models/note.dart';
import 'package:d_notes/domain/service/note_service.dart';
import 'package:design_system/presentation/widgets/pagination/bloc/dor_paginated_page_event.dart';
import 'package:injectable/injectable.dart';
import 'package:design_system/presentation/widgets/pagination/bloc/dor_paginated_page_bloc.dart';
import 'package:d_notes/data/service/notes_pagination/notes_pagination_service.dart';
import 'package:core/domain/pagination/service/dor_paginated_list_loader.dart';

@injectable
class NotesTabCubit extends DorPaginatedPageBloc<Note> {
  final NotesPaginationService _paginationService;
  final NoteService _noteService;
  final AnalyticsService _analyticsService;

  NotesTabCubit(
    this._paginationService,
    this._noteService,
    this._analyticsService,
  ) : super() {
    init();
  }

  Future<void> init() async {
    unawaited(_analyticsService.logEvent(event: AnalyticsEventTypes.noteListViewed));
    await _noteService.getRefreshStream().listen((NoteEvent event) {
      if (event == NoteEvent.refresh) {
        refresh();
      }
    });
  }

  @override
  DorPaginatedListLoader<Note> get listLoader => _paginationService;

  void refresh() {
    add(DorPaginatedPageRefreshEvent());
  }
}
