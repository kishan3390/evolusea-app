//@GeneratedMicroModule;DVisionBoardsPackageModule;package:d_vision_boards/dependency_injection/dependency_injection.module.dart
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _i687;

import 'package:d_vision_boards/data/data_source/vision_boards_api_data_source.dart'
    as _i422;
import 'package:d_vision_boards/data/service/vision_boards_pagination/vision_boards_pagination_service.dart'
    as _i249;
import 'package:d_vision_boards/data/service/vision_boards_service.dart'
    as _i108;
import 'package:d_vision_boards/domain/service/vision_boards_service.dart'
    as _i778;
import 'package:dio/dio.dart' as _i361;
import 'package:injectable/injectable.dart' as _i526;

class DVisionBoardsPackageModule extends _i526.MicroPackageModule {
// initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) {
    gh.factory<_i422.VisionBoardsApiDataSource>(
        () => _i422.VisionBoardsApiDataSource(gh<_i361.Dio>()));
    gh.lazySingleton<_i778.VisionBoardsService>(() =>
        _i108.VisionBoardsServiceImpl(gh<_i422.VisionBoardsApiDataSource>()));
    gh.singleton<_i249.VisionBoardsPaginationService>(() =>
        _i249.VisionBoardsPaginationService(gh<_i778.VisionBoardsService>()));
  }
}
