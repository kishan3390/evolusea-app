import 'package:d_notes/data/models/create_note_request_dto.dart';
import 'package:d_notes/data/models/note_dto.dart';
import 'package:d_notes/data/models/note_paginated_list_dto.dart';
import 'package:d_notes/data/models/note_quota_wrapper_dto.dart';
import 'package:d_notes/data/note_api_routes.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'notes_api_data_source.g.dart';

@injectable
@RestApi()
abstract class NotesApiDataSource {
  @factoryMethod
  factory NotesApiDataSource(Dio dio) = _NotesApiDataSource;

  @POST(NotesApiRoutes.notes)
  Future<NoteDto> createNote(@Body() CreateNoteRequestDto request);

  @PUT(NotesApiRoutes.note)
  Future<NoteDto> updateNote(@Body() CreateNoteRequestDto request, @Path('noteId') String noteId);

  @GET(NotesApiRoutes.notes)
  Future<NotePaginatedListDto> getNotes({
    @Query('page') required int page,
    @Query('perPage') required int perPage,
    @Query('createdFrom') DateTime? createdFrom,
    @Query('createdTo') DateTime? createdTo,
  });

  @GET(NotesApiRoutes.note)
  Future<NoteDto> getNote(@Path('noteId') String noteId);

  @DELETE(NotesApiRoutes.note)
  Future<void> deleteNote(@Path('noteId') String noteId);

  @GET(NotesApiRoutes.getNoteQuota)
  Future<NoteQuotaWrapperDto> getNoteQuota();
}
