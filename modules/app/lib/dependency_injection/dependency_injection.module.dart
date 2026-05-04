//@GeneratedMicroModule;AppPackageModule;package:app/dependency_injection/dependency_injection.module.dart
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _i687;

import 'package:app/app_modules_config.dart' as _i916;
import 'package:app/dependency_injection/modules/connectivity_module.dart'
    as _i97;
import 'package:app/dependency_injection/modules/router_module.dart' as _i603;
import 'package:app/presentation/general/app_initialization/app_initialization_cubit.dart'
    as _i72;
import 'package:app/presentation/page/error/cubit/generic_error_page_cubit.dart'
    as _i364;
import 'package:connectivity_plus/connectivity_plus.dart' as _i895;
import 'package:core/domain/general/service/app_initialization_service.dart'
    as _i481;
import 'package:core/module/modules_config.dart' as _i449;
import 'package:d_firebase_authentication/domain/auth/service/auth_service.dart'
    as _i636;
import 'package:d_firebase_authentication/domain/auth/use_case/logout_use_case.dart'
    as _i76;
import 'package:d_payments/domain/service/payment_service.dart' as _i912;
import 'package:go_router/go_router.dart' as _i583;
import 'package:injectable/injectable.dart' as _i526;

class AppPackageModule extends _i526.MicroPackageModule {
// initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) {
    final connectivityModule = _$ConnectivityModule();
    final routerModule = _$RouterModule();
    gh.lazySingleton<_i895.Connectivity>(() => connectivityModule.connectivity);
    gh.singleton<_i449.ModulesConfig>(() => _i916.AppModulesConfig());
    gh.singleton<_i72.AppInitializationCubit>(() => _i72.AppInitializationCubit(
          gh<_i481.AppInitializationService>(),
          gh<_i912.PaymentService>(),
        ));
    gh.singleton<_i583.GoRouter>(
        () => routerModule.getRouter(gh<_i449.ModulesConfig>()));
    gh.factory<_i364.GenericErrorPageCubit>(() => _i364.GenericErrorPageCubit(
          gh<_i895.Connectivity>(),
          gh<_i636.AuthService>(),
          gh<_i76.LogoutUseCase>(),
        ));
  }
}

class _$ConnectivityModule extends _i97.ConnectivityModule {}

class _$RouterModule extends _i603.RouterModule {}
