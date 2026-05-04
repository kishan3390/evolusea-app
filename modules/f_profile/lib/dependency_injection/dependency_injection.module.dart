//@GeneratedMicroModule;FProfilePackageModule;package:f_profile/dependency_injection/dependency_injection.module.dart
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _i687;

import 'package:core/domain/general/service/app_info_service.dart' as _i888;
import 'package:core/domain/general/service/general_service.dart' as _i740;
import 'package:d_firebase_authentication/domain/auth/service/auth_service.dart'
    as _i636;
import 'package:d_firebase_authentication/domain/auth/use_case/logout_use_case.dart'
    as _i76;
import 'package:d_payments/domain/service/payment_service.dart' as _i912;
import 'package:d_user/domain/service/user_service.dart' as _i1030;
import 'package:f_profile/presentation/page/compass_personality/cubit/change_compass_personality_cubit.dart'
    as _i759;
import 'package:f_profile/presentation/page/goal/cubit/change_goal_cubit.dart'
    as _i665;
import 'package:f_profile/presentation/page/personal_data/cubit/edit_personal_data_cubit.dart'
    as _i1039;
import 'package:f_profile/presentation/page/profile/cubit/profile_cubit.dart'
    as _i711;
import 'package:f_profile/presentation/page/profile/widgets/app_version/cubit/app_version_cubit.dart'
    as _i564;
import 'package:injectable/injectable.dart' as _i526;

class FProfilePackageModule extends _i526.MicroPackageModule {
// initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) {
    gh.factory<_i711.ProfileCubit>(() => _i711.ProfileCubit(
          gh<_i636.AuthService>(),
          gh<_i76.LogoutUseCase>(),
          gh<_i1030.UserService>(),
          gh<_i912.PaymentService>(),
          gh<_i740.GeneralService>(),
        ));
    gh.factory<_i759.ChangeCompassPersonalityCubit>(
        () => _i759.ChangeCompassPersonalityCubit(gh<_i1030.UserService>()));
    gh.factory<_i1039.EditPersonalDataCubit>(
        () => _i1039.EditPersonalDataCubit(gh<_i1030.UserService>()));
    gh.factory<_i665.ChangeGoalCubit>(
        () => _i665.ChangeGoalCubit(gh<_i1030.UserService>()));
    gh.factory<_i564.AppVersionCubit>(
        () => _i564.AppVersionCubit(gh<_i888.AppInfoService>()));
  }
}
