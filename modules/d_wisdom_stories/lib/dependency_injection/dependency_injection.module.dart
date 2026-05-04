//@GeneratedMicroModule;DWisdomStoriesPackageModule;package:d_wisdom_stories/dependency_injection/dependency_injection.module.dart
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _i687;

import 'package:d_wisdom_stories/data/data_source/wisdom_stories_api_data_source.dart'
    as _i385;
import 'package:d_wisdom_stories/data/service/pagination/wisdom_stories_pagination_service.dart'
    as _i784;
import 'package:d_wisdom_stories/data/service/wisdom_stories_service_impl.dart'
    as _i467;
import 'package:d_wisdom_stories/domain/service/wisdom_stories_service.dart'
    as _i226;
import 'package:dio/dio.dart' as _i361;
import 'package:injectable/injectable.dart' as _i526;

class DWisdomStoriesPackageModule extends _i526.MicroPackageModule {
// initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) {
    gh.factory<_i385.WisdomStoriesApiDataSource>(
        () => _i385.WisdomStoriesApiDataSource(gh<_i361.Dio>()));
    gh.lazySingleton<_i226.WisdomStoriesService>(() =>
        _i467.WisdomStoriesServiceImpl(gh<_i385.WisdomStoriesApiDataSource>()));
    gh.singleton<_i784.WisdomStoriesPaginationService>(() =>
        _i784.WisdomStoriesPaginationService(gh<_i226.WisdomStoriesService>()));
  }
}
