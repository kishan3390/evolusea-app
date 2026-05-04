//@GeneratedMicroModule;DPathsPackageModule;package:d_paths/dependency_injection/dependency_injection.module.dart
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _i687;

import 'package:d_paths/data/data_source/paths_api_data_source.dart' as _i254;
import 'package:d_paths/data/service/path_service_impl.dart' as _i119;
import 'package:d_paths/domain/service/path_service.dart' as _i982;
import 'package:d_paths/domain/service/paths_pagination/paths_pagination_service.dart'
    as _i659;
import 'package:dio/dio.dart' as _i361;
import 'package:injectable/injectable.dart' as _i526;

class DPathsPackageModule extends _i526.MicroPackageModule {
// initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) {
    gh.factory<_i254.PathsApiDataSource>(
        () => _i254.PathsApiDataSource(gh<_i361.Dio>()));
    gh.lazySingleton<_i982.PathService>(
        () => _i119.PathServiceImpl(gh<_i254.PathsApiDataSource>()));
    gh.singleton<_i659.PathsPaginationService>(
        () => _i659.PathsPaginationService(gh<_i982.PathService>()));
  }
}
