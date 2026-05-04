import 'package:core/dependency_injection/dependency_injection.dart';
import 'package:core/domain/general/service/generic_error_handler.dart';
import 'package:core/domain/pagination/model/dor_paginated_list.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/http_errors.dart';
import 'package:core/utils/error_handling/extension/dio_error_extension.dart';
import 'package:core/utils/extensions/date_time_extension.dart';
import 'package:core/utils/extensions/refresh_stream_mixin.dart';
import 'package:d_notes/data/data_source/notes_api_data_source.dart';
import 'package:d_notes/data/models/create_note_request_dto.dart';
import 'package:d_notes/data/models/note_dto.dart';
import 'package:d_notes/data/models/note_paginated_list_dto.dart';
import 'package:d_notes/data/models/note_quota_wrapper_dto.dart';
import 'package:d_notes/domain/models/create_note_request.dart';
import 'package:d_notes/domain/models/note.dart';
import 'package:d_notes/domain/models/note_quota_wrapper.dart';
import 'package:d_notes/domain/service/note_service.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: NoteService)
class NoteServiceImpl with RefreshStreamMixin<NoteEvent> implements NoteService {
  final NotesApiDataSource _notesApiDataSource;
  NoteServiceImpl(this._notesApiDataSource);

  @override
  Future<Either<HttpError, Note>> createNote(CreateNoteRequest request) async {
    try {
      final NoteDto noteDto = await _notesApiDataSource.createNote(request.toDto());
      notifyRefreshStream(NoteEvent.refresh);
      return Success<HttpError, Note>(noteDto.toDomain());
    } on DioException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st);
      return Failure<HttpError, Note>(e.handleException);
    }
  }

  @override
  Future<Either<HttpError, Note>> updateNote(CreateNoteRequest request, String noteId) async {
    try {
      final NoteDto noteDto = await _notesApiDataSource.updateNote(request.toDto(), noteId);
      notifyRefreshStream(NoteEvent.refresh);
      return Success<HttpError, Note>(noteDto.toDomain());
    } on DioException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st);
      return Failure<HttpError, Note>(e.handleException);
    }
  }

  @override
  Future<Either<HttpError, Note>> getNote(String noteId) async {
    try {
      final NoteDto noteDto = await _notesApiDataSource.getNote(noteId);
      return Success<HttpError, Note>(noteDto.toDomain());
    } on DioException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st);
      return Failure<HttpError, Note>(e.handleException);
    }
  }

  @override
  Future<Either<HttpError, DorPaginatedList<Note>>> getNotes({
    required int page,
    required int perPage,
    DateTime? createdFrom,
    DateTime? createdTo,
  }) async {
    try {
      final NotePaginatedListDto notePaginatedListDto = await _notesApiDataSource.getNotes(
        page: page,
        perPage: perPage,
        createdFrom: createdFrom,
        createdTo: createdTo,
      );
      return Success<HttpError, DorPaginatedList<Note>>(notePaginatedListDto.toDomain());
    } on DioException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st);
      return Failure<HttpError, DorPaginatedList<Note>>(e.handleException);
    }
  }

  @override
  Future<Either<HttpError, List<Note>>> getHomeNotes() async {
    try {
      final NotePaginatedListDto notePaginatedListDto = await _notesApiDataSource.getNotes(
        page: 1,
        perPage: 30,
        createdFrom: DateTime.now().startOfDay,
        createdTo: DateTime.now().endOfDay,
      );
      final List<Note> notes = notePaginatedListDto.items.map((NoteDto dto) => dto.toDomain()).toList();
      return Success<HttpError, List<Note>>(notes);
    } on DioException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st);
      return Failure<HttpError, List<Note>>(e.handleException);
    }
  }

  @override
  Future<Either<HttpError, void>> deleteNote(String noteId) async {
    try {
      await _notesApiDataSource.deleteNote(noteId);
      notifyRefreshStream(NoteEvent.refresh);
      return const Success<HttpError, void>(null);
    } on DioException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st);
      return Failure<HttpError, void>(e.handleException);
    }
  }

  @override
  Future<Either<HttpError, NoteQuotaWrapper>> getNoteQuota() async {
    try {
      final NoteQuotaWrapperDto noteQuotaWrapperDto = await _notesApiDataSource.getNoteQuota();
      return Success<HttpError, NoteQuotaWrapper>(noteQuotaWrapperDto.toDomain());
    } on DioException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st);
      return Failure<HttpError, NoteQuotaWrapper>(e.handleException);
    }
  }
}
