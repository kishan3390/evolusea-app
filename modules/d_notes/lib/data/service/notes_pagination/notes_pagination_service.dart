import 'package:core/domain/pagination/model/dor_paginated_list.dart';
import 'package:core/domain/pagination/model/dor_paginated_list_page.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/http_errors.dart';
import 'package:d_notes/data/service/notes_pagination/notes_pagination_loader.dart';
import 'package:d_notes/domain/models/note.dart';
import 'package:d_notes/domain/service/note_service.dart';
import 'package:fimber_io/fimber_io.dart';
import 'package:injectable/injectable.dart';

const int _defaultPerPage = 10;

@singleton
class NotesPaginationService implements NotesPaginationLoader {
  final NoteService _noteService;

  NotesPaginationService(this._noteService);

  List<Note> _notes = <Note>[];
  int _maxPage = 0;

  @override
  String get initialPageId => 1.toString();

  @override
  Future<DorPaginatedListPage<Note>> loadNextPage(String pageId) async {
    try {
      final int index = int.parse(pageId);
      final Either<HttpError, DorPaginatedList<Note>> notesResponse = await _noteService.getNotes(
        page: index,
        perPage: _defaultPerPage,
      );

      notesResponse.fold(
        (HttpError error) => error,
        (DorPaginatedList<Note> notes) {
          _maxPage = notes.totalPages;
          _notes = List<Note>.from(notes.items, growable: false);
        },
      );

      return _generatePage(index);
    } catch (e) {
      Fimber.e('Error during loading wallet activities page', ex: e);
      rethrow;
    }
  }

  DorPaginatedListPage<Note> _generatePage(int page) => DorPaginatedListPage<Note>(
    pageId: page.toString(),
    items: _notes,
    nextPageId: page == _maxPage ? null : (page + 1).toString(),
  );
}
