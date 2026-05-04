//@GeneratedMicroModule;FForcedUpdatePackageModule;package:f_forced_update/dependency_injection/dependency_injection.module.dart
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _i687;

import 'package:core/domain/general/service/app_info_service.dart' as _i888;
import 'package:core/domain/general/service/remote_config_service.dart'
    as _i905;
import 'package:d_firebase_analytics/domain/service/analytics_service.dart'
    as _i45;
import 'package:f_forced_update/domain/use_case/get_maintenance_mode_params_use_case.dart'
    as _i561;
import 'package:f_forced_update/domain/use_case/get_min_app_version_use_case.dart'
    as _i1017;
import 'package:f_forced_update/presentation/page/forced_update/cubit/forced_update_cubit.dart'
    as _i708;
import 'package:f_forced_update/presentation/page/maintenance_mode/cubit/maintenance_mode_cubit.dart'
    as _i495;
import 'package:injectable/injectable.dart' as _i526;

class FForcedUpdatePackageModule extends _i526.MicroPackageModule {
// initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) {
    gh.factory<_i561.GetMaintenanceModeParamsUseCase>(() =>
        _i561.GetMaintenanceModeParamsUseCase(gh<_i905.RemoteConfigService>()));
    gh.factory<_i1017.GetMinAppVersionUseCase>(
        () => _i1017.GetMinAppVersionUseCase(gh<_i905.RemoteConfigService>()));
    gh.singleton<_i495.MaintenanceModeCubit>(() => _i495.MaintenanceModeCubit(
          gh<_i905.RemoteConfigService>(),
          gh<_i888.AppInfoService>(),
          gh<_i561.GetMaintenanceModeParamsUseCase>(),
          gh<_i45.AnalyticsService>(),
        ));
    gh.factory<_i708.ForcedUpdateCubit>(() => _i708.ForcedUpdateCubit(
          gh<_i888.AppInfoService>(),
          gh<_i905.RemoteConfigService>(),
          gh<_i1017.GetMinAppVersionUseCase>(),
          gh<_i45.AnalyticsService>(),
        ));
  }
}
