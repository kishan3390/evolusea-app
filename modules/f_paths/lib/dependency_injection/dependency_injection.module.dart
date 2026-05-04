//@GeneratedMicroModule;FPathsPackageModule;package:f_paths/dependency_injection/dependency_injection.module.dart
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _i687;

import 'package:d_firebase_analytics/domain/service/analytics_service.dart'
    as _i45;
import 'package:d_paths/domain/service/path_service.dart' as _i982;
import 'package:d_paths/domain/service/paths_pagination/paths_pagination_service.dart'
    as _i659;
import 'package:d_payments/domain/service/payment_service.dart' as _i912;
import 'package:f_paths/presentation/pages/add_new_note_page/cubit/add_new_path_cubit.dart'
    as _i504;
import 'package:f_paths/presentation/pages/add_new_note_page/cubit/add_new_path_form_cubit.dart'
    as _i463;
import 'package:f_paths/presentation/pages/path_details_page/cubit/path_details_cubit.dart'
    as _i572;
import 'package:f_paths/presentation/state_management/go_premium_banner_cubit/path_premium_banner_cubit.dart'
    as _i786;
import 'package:f_paths/presentation/widgets/paths_tab/cubit/paths_tab_cubit.dart'
    as _i978;
import 'package:injectable/injectable.dart' as _i526;

class FPathsPackageModule extends _i526.MicroPackageModule {
// initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) {
    gh.factory<_i463.AddNewPathFormCubit>(() => _i463.AddNewPathFormCubit());
    gh.factory<_i504.AddNewPathCubit>(() => _i504.AddNewPathCubit(
          gh<_i45.AnalyticsService>(),
          gh<_i982.PathService>(),
        ));
    gh.factory<_i572.PathDetailsCubit>(() => _i572.PathDetailsCubit(
          gh<_i45.AnalyticsService>(),
          gh<_i982.PathService>(),
        ));
    gh.factory<_i786.PathPremiumBannerCubit>(() => _i786.PathPremiumBannerCubit(
          gh<_i982.PathService>(),
          gh<_i45.AnalyticsService>(),
          gh<_i912.PaymentService>(),
        ));
    gh.factory<_i978.PathsTabCubit>(() => _i978.PathsTabCubit(
          gh<_i659.PathsPaginationService>(),
          gh<_i982.PathService>(),
          gh<_i45.AnalyticsService>(),
        ));
  }
}
