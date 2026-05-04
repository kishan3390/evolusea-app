//@GeneratedMicroModule;FLegalPackageModule;package:f_legal/dependency_injection/dependency_injection.module.dart
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _i687;

import 'package:core/domain/general/service/remote_config_service.dart'
    as _i905;
import 'package:f_legal/domain/use_case/get_contact_url_use_case.dart' as _i723;
import 'package:f_legal/domain/use_case/get_privacy_policy_url_use_case.dart'
    as _i906;
import 'package:f_legal/domain/use_case/get_terms_and_conditions_url_use_case.dart'
    as _i444;
import 'package:f_legal/presentation/page/contact/cubit/contact_cubit.dart'
    as _i148;
import 'package:f_legal/presentation/page/privacy_policy/cubit/privacy_policy_cubit.dart'
    as _i477;
import 'package:f_legal/presentation/page/terms_and_conditions/cubit/terms_and_conditions_cubit.dart'
    as _i202;
import 'package:injectable/injectable.dart' as _i526;

class FLegalPackageModule extends _i526.MicroPackageModule {
// initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) {
    gh.factory<_i444.GetTermsAndConditionsUrlUseCase>(() =>
        _i444.GetTermsAndConditionsUrlUseCase(gh<_i905.RemoteConfigService>()));
    gh.factory<_i906.GetPrivacyPolicyUrlUseCase>(() =>
        _i906.GetPrivacyPolicyUrlUseCase(gh<_i905.RemoteConfigService>()));
    gh.factory<_i723.GetContactUrlUseCase>(
        () => _i723.GetContactUrlUseCase(gh<_i905.RemoteConfigService>()));
    gh.factory<_i148.ContactCubit>(
        () => _i148.ContactCubit(gh<_i723.GetContactUrlUseCase>()));
    gh.factory<_i202.TermsAndConditionsCubit>(() =>
        _i202.TermsAndConditionsCubit(
            gh<_i444.GetTermsAndConditionsUrlUseCase>()));
    gh.factory<_i477.PrivacyPolicyCubit>(
        () => _i477.PrivacyPolicyCubit(gh<_i906.GetPrivacyPolicyUrlUseCase>()));
  }
}
