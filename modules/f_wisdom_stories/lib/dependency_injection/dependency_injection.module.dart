//@GeneratedMicroModule;FWisdomStoriesPackageModule;package:f_wisdom_stories/dependency_injection/dependency_injection.module.dart
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _i687;

import 'package:d_wisdom_stories/data/service/pagination/wisdom_stories_pagination_service.dart'
    as _i784;
import 'package:d_wisdom_stories/domain/service/wisdom_stories_service.dart'
    as _i226;
import 'package:f_wisdom_stories/presentation/pages/wisdom_stories/cubit/wisdom_stories_cubit.dart'
    as _i365;
import 'package:f_wisdom_stories/presentation/pages/wisdom_stories_detail/cubit/wisdom_stories_detail_cubit.dart'
    as _i622;
import 'package:injectable/injectable.dart' as _i526;

class FWisdomStoriesPackageModule extends _i526.MicroPackageModule {
// initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) {
    gh.factory<_i365.WisdomStoriesCubit>(() =>
        _i365.WisdomStoriesCubit(gh<_i784.WisdomStoriesPaginationService>()));
    gh.factory<_i622.WisdomStoriesDetailCubit>(
        () => _i622.WisdomStoriesDetailCubit(gh<_i226.WisdomStoriesService>()));
  }
}
