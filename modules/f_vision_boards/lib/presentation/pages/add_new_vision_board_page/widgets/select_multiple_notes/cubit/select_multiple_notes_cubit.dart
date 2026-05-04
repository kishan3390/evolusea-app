import 'dart:async';

import 'package:core/domain/pagination/service/dor_paginated_list_loader.dart';
import 'package:d_firebase_analytics/domain/model/analytics_event.dart';
import 'package:d_firebase_analytics/domain/service/analytics_service.dart';
import 'package:design_system/presentation/widgets/pagination/bloc/dor_paginated_page_bloc.dart';
import 'package:design_system/presentation/widgets/pagination/bloc/dor_paginated_page_event.dart';
import 'package:injectable/injectable.dart';
import 'package:d_notes/domain/models/note.dart';
import 'package:d_notes/data/service/notes_pagination/notes_pagination_service.dart';

@injectable
class SelectMultipleNotesCubit extends DorPaginatedPageBloc<Note> {
  final NotesPaginationService _paginationService;
  final AnalyticsService _analyticsService;

  SelectMultipleNotesCubit(this._paginationService, this._analyticsService) : super() {
    _logNotesViewed();
  }

  void _logNotesViewed() {
    unawaited(
      _analyticsService.logEvent(
        event: AnalyticsEventTypes.visionBoardNotesViewed,
      ),
    );
  }

  @override
  DorPaginatedListLoader<Note> get listLoader => _paginationService;

  void refresh() {
    add(DorPaginatedPageRefreshEvent());
  }
}

