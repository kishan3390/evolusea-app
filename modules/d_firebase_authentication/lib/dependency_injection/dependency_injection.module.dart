//@GeneratedMicroModule;DFirebaseAuthenticationPackageModule;package:d_firebase_authentication/dependency_injection/dependency_injection.module.dart
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _i687;

import 'package:core/domain/general/service/general_service.dart' as _i740;
import 'package:core/domain/general/service/generic_error_handler.dart'
    as _i266;
import 'package:d_firebase_authentication/data/auth/data_source/authentication_api_data_source.dart'
    as _i707;
import 'package:d_firebase_authentication/data/auth/data_source/resend_email_time_data_source.dart'
    as _i431;
import 'package:d_firebase_authentication/data/auth/service/auth_service_impl.dart'
    as _i678;
import 'package:d_firebase_authentication/data/auth/service/token_storage_service_impl.dart'
    as _i916;
import 'package:d_firebase_authentication/data/interceptors/refresh_token_interceptor.dart'
    as _i525;
import 'package:d_firebase_authentication/dependency_injection/modules/firebase_auth_module.dart'
    as _i643;
import 'package:d_firebase_authentication/domain/auth/service/auth_service.dart'
    as _i636;
import 'package:d_firebase_authentication/domain/auth/service/token_storage_service.dart'
    as _i546;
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
import 'package:dio/dio.dart' as _i361;
import 'package:firebase_auth/firebase_auth.dart' as _i59;
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:google_sign_in/google_sign_in.dart' as _i116;
import 'package:injectable/injectable.dart' as _i526;

class DFirebaseAuthenticationPackageModule extends _i526.MicroPackageModule {
// initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) {
    final firebaseAuthModule = _$FirebaseAuthModule();
    gh.factory<_i525.RefreshTokenInterceptor>(
        () => _i525.RefreshTokenInterceptor());
    gh.singleton<_i59.FirebaseAuth>(() => firebaseAuthModule.firebaseAuth);
    gh.factory<_i707.AuthenticationApiDataSource>(
        () => _i707.AuthenticationApiDataSource(gh<_i361.Dio>()));
    gh.singleton<_i546.TokenStorageService>(
        () => _i916.TokenStorageServiceImpl(gh<_i558.FlutterSecureStorage>()));
    gh.lazySingleton<_i431.ResendEmailTimeDataSource>(
        () => _i431.ResendEmailTimeDataSource(gh<_i740.GeneralService>()));
    gh.lazySingleton<_i636.AuthService>(
      () => _i678.AuthServiceImpl(
        gh<_i59.FirebaseAuth>(),
        gh<_i546.TokenStorageService>(),
        gh<_i431.ResendEmailTimeDataSource>(),
        gh<_i116.GoogleSignIn>(),
        gh<_i707.AuthenticationApiDataSource>(),
      ),
      dispose: (i) => i.dispose(),
    );
    gh.factory<_i76.LogoutUseCase>(() => _i76.LogoutUseCase(
          gh<_i636.AuthService>(),
          gh<_i546.TokenStorageService>(),
          gh<_i1030.UserService>(),
          gh<_i1030.PushNotificationsService>(),
          gh<_i912.PaymentService>(),
          gh<_i266.GenericErrorHandler>(),
        ));
    gh.factory<_i683.LoginByEmailUseCase>(() => _i683.LoginByEmailUseCase(
          gh<_i636.AuthService>(),
          gh<_i546.TokenStorageService>(),
          gh<_i1030.PushNotificationsService>(),
          gh<_i912.PaymentService>(),
        ));
    gh.factory<_i496.DeleteUserUseCase>(() => _i496.DeleteUserUseCase(
          gh<_i636.AuthService>(),
          gh<_i1030.UserService>(),
          gh<_i546.TokenStorageService>(),
        ));
    gh.factory<_i843.SignInWithAppleUseCase>(() => _i843.SignInWithAppleUseCase(
          gh<_i636.AuthService>(),
          gh<_i546.TokenStorageService>(),
          gh<_i912.PaymentService>(),
          gh<_i1030.PushNotificationsService>(),
        ));
    gh.factory<_i156.SignInWithGoogleUseCase>(
        () => _i156.SignInWithGoogleUseCase(
              gh<_i636.AuthService>(),
              gh<_i546.TokenStorageService>(),
              gh<_i912.PaymentService>(),
              gh<_i1030.PushNotificationsService>(),
            ));
    gh.factory<_i835.RegisterByEmailUseCase>(() => _i835.RegisterByEmailUseCase(
          gh<_i636.AuthService>(),
          gh<_i546.TokenStorageService>(),
        ));
    gh.factory<_i616.SendVerificationEmailUseCase>(
        () => _i616.SendVerificationEmailUseCase(
              gh<_i636.AuthService>(),
              gh<_i431.ResendEmailTimeDataSource>(),
              gh<_i740.GeneralService>(),
            ));
    gh.factory<_i254.SendResetPasswordEmailUseCase>(
        () => _i254.SendResetPasswordEmailUseCase(
              gh<_i636.AuthService>(),
              gh<_i431.ResendEmailTimeDataSource>(),
              gh<_i740.GeneralService>(),
            ));
  }
}

class _$FirebaseAuthModule extends _i643.FirebaseAuthModule {}
