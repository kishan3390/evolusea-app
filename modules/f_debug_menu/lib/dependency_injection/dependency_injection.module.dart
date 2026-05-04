//@GeneratedMicroModule;FDebugMenuPackageModule;package:f_debug_menu/dependency_injection/dependency_injection.module.dart
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _i687;

import 'package:core/domain/general/service/feature_flags_service.dart'
    as _i870;
import 'package:dio/dio.dart' as _i361;
import 'package:f_debug_menu/data/service/proxy_service_impl.dart' as _i840;
import 'package:f_debug_menu/domain/service/proxy_service.dart' as _i804;
import 'package:f_debug_menu/presentation/page/debug_menu/cubit/debug_menu_cubit.dart'
    as _i208;
import 'package:injectable/injectable.dart' as _i526;

class FDebugMenuPackageModule extends _i526.MicroPackageModule {
// initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) {
    gh.lazySingleton<_i804.ProxyService>(
        () => _i840.ProxyServiceImpl(gh<_i361.Dio>()));
    gh.factory<_i208.DebugMenuCubit>(() => _i208.DebugMenuCubit(
          gh<_i804.ProxyService>(),
          gh<_i870.FeatureFlagsService>(),
        ));
  }
}
