import 'package:core/module/module_manifest.dart';
import 'package:d_firebase_authentication/data/interceptors/auth_header_interceptor.dart';
import 'package:d_firebase_authentication/data/interceptors/refresh_token_interceptor.dart';
import 'package:d_firebase_authentication/dependency_injection/dependency_injection.module.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

class DFirebaseAuthenticationModule extends ModuleManifest {
  const DFirebaseAuthenticationModule();

  @override
  MicroPackageModule get dependencyInjectionModule => DFirebaseAuthenticationPackageModule();

  @override
  List<Interceptor> get interceptors => <Interceptor>[
    const AuthHeaderInterceptor(),
    RefreshTokenInterceptor(),
  ];
}
