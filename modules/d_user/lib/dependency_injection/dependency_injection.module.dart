//@GeneratedMicroModule;DUserPackageModule;package:d_user/dependency_injection/dependency_injection.module.dart
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _i687;

import 'package:core/domain/general/service/app_language_service.dart' as _i477;
import 'package:d_user/data/data_source/user_api_data_source.dart' as _i937;
import 'package:d_user/data/service/user_service_impl.dart' as _i551;
import 'package:d_user/domain/service/user_service.dart' as _i1030;
import 'package:dio/dio.dart' as _i361;
import 'package:injectable/injectable.dart' as _i526;

class DUserPackageModule extends _i526.MicroPackageModule {
// initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) {
    gh.factory<_i937.UserApiDataSource>(
        () => _i937.UserApiDataSource(gh<_i361.Dio>()));
    gh.lazySingleton<_i1030.UserService>(
      () => _i551.UserServiceImpl(
        gh<_i937.UserApiDataSource>(),
        gh<_i477.AppLanguageService>(),
      ),
      dispose: (i) => i.dispose(),
    );
  }
}
