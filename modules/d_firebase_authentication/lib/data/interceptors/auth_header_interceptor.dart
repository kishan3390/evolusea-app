import 'dart:io';

import 'package:d_firebase_authentication/domain/auth/service/token_storage_service.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

class AuthHeaderInterceptor extends Interceptor {
  const AuthHeaderInterceptor();

  @override
  Future<void> onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    final TokenStorageService _tokenStorage = GetIt.instance<TokenStorageService>();

    final String? token = await _tokenStorage.getTokenOrNull();

    if (token != null) {
      options.headers[HttpHeaders.authorizationHeader] = 'Bearer $token';
    }

    handler.next(options);
  }
}
