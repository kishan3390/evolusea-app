//@GeneratedMicroModule;DNotesPackageModule;package:d_notes/dependency_injection/dependency_injection.module.dart
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _i687;

import 'package:d_notes/data/data_source/notes_api_data_source.dart' as _i560;
import 'package:d_notes/data/service/note_service.dart' as _i638;
import 'package:d_notes/data/service/notes_pagination/notes_pagination_service.dart'
    as _i365;
import 'package:d_notes/domain/service/note_service.dart' as _i36;
import 'package:dio/dio.dart' as _i361;
import 'package:injectable/injectable.dart' as _i526;

class DNotesPackageModule extends _i526.MicroPackageModule {
// initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) {
    gh.factory<_i560.NotesApiDataSource>(
        () => _i560.NotesApiDataSource(gh<_i361.Dio>()));
    gh.lazySingleton<_i36.NoteService>(
        () => _i638.NoteServiceImpl(gh<_i560.NotesApiDataSource>()));
    gh.singleton<_i365.NotesPaginationService>(
        () => _i365.NotesPaginationService(gh<_i36.NoteService>()));
  }
}
