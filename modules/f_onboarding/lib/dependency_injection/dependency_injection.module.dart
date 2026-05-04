//@GeneratedMicroModule;FOnboardingPackageModule;package:f_onboarding/dependency_injection/dependency_injection.module.dart
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _i687;

import 'package:d_firebase_analytics/domain/service/analytics_service.dart'
    as _i45;
import 'package:d_user/domain/service/user_service.dart' as _i1030;
import 'package:f_onboarding/presentation/onboarding/cubit/personal_data_onboarding_cubit.dart'
    as _i203;
import 'package:injectable/injectable.dart' as _i526;

class FOnboardingPackageModule extends _i526.MicroPackageModule {
// initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) {
    gh.factory<_i203.PersonalDataOnboardingCubit>(
        () => _i203.PersonalDataOnboardingCubit(
              gh<_i1030.UserService>(),
              gh<_i45.AnalyticsService>(),
            ));
  }
}
