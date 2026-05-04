import 'package:core/domain/pagination/model/dor_paginated_list.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/http_errors.dart';
import 'package:d_notes/domain/models/create_note_request.dart';
import 'package:d_notes/domain/models/note.dart';
import 'package:d_notes/domain/models/note_quota_wrapper.dart';

enum NoteEvent { refresh }

abstract class NoteService {

  Future<Either<HttpError, NoteQuotaWrapper>> getNoteQuota();

  Future<Either<HttpError, void>> deleteNote(String noteId);

  Future<Either<HttpError, Note>> getNote(String noteId);

  Future<Either<HttpError, Note>> createNote(CreateNoteRequest request);

  Future<Either<HttpError, Note>> updateNote(CreateNoteRequest request, String noteId);

  Future<Either<HttpError, DorPaginatedList<Note>>> getNotes({required int page, required int perPage});

  Future<Either<HttpError, List<Note>>> getHomeNotes();

  Stream<NoteEvent> getRefreshStream();

  void notifyRefreshStream(NoteEvent event);
}
