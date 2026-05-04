import 'package:core/domain/pagination/service/dor_paginated_list_loader.dart';
import 'package:d_notes/data/service/notes_pagination/notes_pagination_service.dart';
import 'package:d_notes/domain/models/note.dart';
import 'package:design_system/presentation/widgets/pagination/bloc/dor_paginated_page_bloc.dart';
import 'package:design_system/presentation/widgets/pagination/bloc/dor_paginated_page_event.dart';
import 'package:injectable/injectable.dart';

@injectable
class SelectNotesCubit extends DorPaginatedPageBloc<Note> {
  final NotesPaginationService _paginationService;

  SelectNotesCubit(this._paginationService) : super();

  @override
  DorPaginatedListLoader<Note> get listLoader => _paginationService;

  void refresh() {
    add(DorPaginatedPageRefreshEvent());
  }
}