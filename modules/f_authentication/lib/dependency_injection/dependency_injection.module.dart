//@GeneratedMicroModule;FAuthenticationPackageModule;package:f_authentication/dependency_injection/dependency_injection.module.dart
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _i687;

import 'package:core/domain/general/service/feature_flags_service.dart'
    as _i870;
import 'package:core/domain/general/service/remote_config_service.dart'
    as _i905;
import 'package:d_firebase_analytics/domain/service/analytics_service.dart'
    as _i45;
import 'package:d_firebase_authentication/domain/auth/service/auth_service.dart'
    as _i636;
import 'package:d_firebase_authentication/domain/auth/use_case/delete_user_use_case.dart'
    as _i496;
import 'package:d_firebase_authentication/domain/auth/use_case/login_by_email_use_case.dart'
    as _i683;
import 'package:d_firebase_authentication/domain/auth/use_case/logout_use_case.dart'
    as _i76;
import 'package:d_firebase_authentication/domain/auth/use_case/register_by_email_use_case.dart'
    as _i835;
import 'package:d_firebase_authentication/domain/auth/use_case/send_reset_password_email_use_case.dart'
    as _i254;
import 'package:d_firebase_authentication/domain/auth/use_case/send_verification_email_use_case.dart'
    as _i616;
import 'package:d_firebase_authentication/domain/auth/use_case/sign_in_with_apple_use_case.dart'
    as _i843;
import 'package:d_firebase_authentication/domain/auth/use_case/sign_in_with_google_use_case.dart'
    as _i156;
import 'package:d_firebase_notifications/domain/service/push_notifications_service.dart'
    as _i1030;
import 'package:d_payments/domain/service/payment_service.dart' as _i912;
import 'package:d_user/domain/service/user_service.dart' as _i1030;
import 'package:f_authentication/dependency_injection/modules/google_sign_in_module.dart'
    as _i936;
import 'package:f_authentication/presentation/page/change_password/cubit/change_password_cubit.dart'
    as _i800;
import 'package:f_authentication/presentation/page/change_password/cubit/change_password_form_cubit.dart'
    as _i63;
import 'package:f_authentication/presentation/page/delete_account/cubit/delete_account_cubit.dart'
    as _i14;
import 'package:f_authentication/presentation/page/login/cubit/login_cubit.dart'
    as _i145;
import 'package:f_authentication/presentation/page/login/cubit/login_form_cubit.dart'
    as _i686;
import 'package:f_authentication/presentation/page/login/forgot_password/cubit/forgot_password_cubit.dart'
    as _i663;
import 'package:f_authentication/presentation/page/login/forgot_password/cubit/forgot_password_form_cubit.dart'
    as _i970;
import 'package:f_authentication/presentation/page/register/cubit/register_cubit.dart'
    as _i814;
import 'package:f_authentication/presentation/page/register/cubit/register_form_cubit.dart'
    as _i961;
import 'package:f_authentication/presentation/page/verify_email/cubit/verify_email_cubit.dart'
    as _i541;
import 'package:f_authentication/presentation/widgets/session_expiration_checker/cubit/session_expiration_checker_cubit.dart'
    as _i947;
import 'package:f_authentication/presentation/widgets/social_sign_in/apple_sign_in_button/cubit/apple_sign_in_cubit.dart'
    as _i862;
import 'package:f_authentication/presentation/widgets/social_sign_in/feature_flags/social_sign_in_feature_flag_cubit.dart'
    as _i307;
import 'package:f_authentication/presentation/widgets/social_sign_in/google_sign_in_button/cubit/google_sign_in_cubit.dart'
    as _i540;
import 'package:google_sign_in/google_sign_in.dart' as _i116;
import 'package:injectable/injectable.dart' as _i526;

class FAuthenticationPackageModule extends _i526.MicroPackageModule {
// initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) {
    final googleSignInModule = _$GoogleSignInModule();
    gh.factory<_i63.ChangePasswordFormCubit>(
        () => _i63.ChangePasswordFormCubit());
    gh.factory<_i961.RegisterFormCubit>(() => _i961.RegisterFormCubit());
    gh.factory<_i686.LoginFormCubit>(() => _i686.LoginFormCubit());
    gh.factory<_i970.ForgotPasswordFormCubit>(
        () => _i970.ForgotPasswordFormCubit());
    gh.lazySingleton<_i116.GoogleSignIn>(() => googleSignInModule.googleSignIn);
    gh.factory<_i800.ChangePasswordCubit>(
        () => _i800.ChangePasswordCubit(gh<_i636.AuthService>()));
    gh.factory<_i862.AppleSignInCubit>(() => _i862.AppleSignInCubit(
          gh<_i843.SignInWithAppleUseCase>(),
          gh<_i45.AnalyticsService>(),
          gh<_i76.LogoutUseCase>(),
        ));
    gh.factory<_i814.RegisterCubit>(() => _i814.RegisterCubit(
          gh<_i835.RegisterByEmailUseCase>(),
          gh<_i616.SendVerificationEmailUseCase>(),
          gh<_i45.AnalyticsService>(),
        ));
    gh.factory<_i14.DeleteAccountCubit>(() => _i14.DeleteAccountCubit(
          gh<_i636.AuthService>(),
          gh<_i496.DeleteUserUseCase>(),
        ));
    gh.factory<_i145.LoginCubit>(() => _i145.LoginCubit(
          gh<_i683.LoginByEmailUseCase>(),
          gh<_i45.AnalyticsService>(),
          gh<_i76.LogoutUseCase>(),
        ));
    gh.factory<_i947.SessionExpirationCheckerCubit>(
        () => _i947.SessionExpirationCheckerCubit(
              gh<_i76.LogoutUseCase>(),
              gh<_i636.AuthService>(),
              gh<_i912.PaymentService>(),
              gh<_i1030.UserService>(),
            ));
    gh.factory<_i663.ForgotPasswordCubit>(() => _i663.ForgotPasswordCubit(
          gh<_i254.SendResetPasswordEmailUseCase>(),
          gh<_i45.AnalyticsService>(),
        ));
    gh.factory<_i541.VerifyEmailCubit>(() => _i541.VerifyEmailCubit(
          gh<_i636.AuthService>(),
          gh<_i616.SendVerificationEmailUseCase>(),
          gh<_i76.LogoutUseCase>(),
          gh<_i254.SendResetPasswordEmailUseCase>(),
          gh<_i45.AnalyticsService>(),
          gh<_i912.PaymentService>(),
          gh<_i1030.PushNotificationsService>(),
        ));
    gh.factory<_i540.GoogleSignInCubit>(() => _i540.GoogleSignInCubit(
          gh<_i156.SignInWithGoogleUseCase>(),
          gh<_i45.AnalyticsService>(),
          gh<_i76.LogoutUseCase>(),
        ));
    gh.factory<_i307.SocialSignInFeatureFlagCubit>(
        () => _i307.SocialSignInFeatureFlagCubit(
              gh<_i870.FeatureFlagsService>(),
              gh<_i905.RemoteConfigService>(),
            ));
  }
}

class _$GoogleSignInModule extends _i936.GoogleSignInModule {}
