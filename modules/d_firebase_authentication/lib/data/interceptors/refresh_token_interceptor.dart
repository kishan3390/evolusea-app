import 'dart:io';
import 'dart:async';

import 'package:core/domain/env/model/envs.dart';
import 'package:d_firebase_authentication/domain/auth/service/auth_service.dart';
import 'package:d_firebase_authentication/domain/auth/service/token_storage_service.dart';
import 'package:dio/dio.dart';
import 'package:fimber_io/fimber_io.dart';
import 'package:injectable/injectable.dart';
import 'package:synchronized/synchronized.dart';
import 'package:get_it/get_it.dart';

const int _successStatus = 200;
const int _redirectStatus = 300;

@injectable
class RefreshTokenInterceptor extends Interceptor {
  // Synchronization for token refresh using synchronized package
  final Lock _refreshLock = Lock();

  RefreshTokenInterceptor();

  @override
  Future<void> onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    if (!options.baseUrl.contains(GetIt.instance<Envs>().baseApiUrl)) {
      handler.next(options);
      return;
    }
    final String? token = await GetIt.instance<TokenStorageService>().getTokenOrNull();
    if (token == null) {
      return _refreshTokenAndContinue(options, handler);
    }
    handler.next(options);
  }

  @override
  Future<void> onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode == HttpStatus.unauthorized) {
      Fimber.i('Unauthorized - attempting to refresh token');

      try {
        // Synchronize token refresh to prevent race conditions
        await _synchronizedTokenRefresh();

        // Verify we have a valid token after refresh
        final String? newToken = await GetIt.instance<TokenStorageService>().getTokenOrNull();
        if (newToken == null) {
          Fimber.w('Token refresh failed - no token available');
          GetIt.instance<AuthService>().notifySessionExpired();
          handler.reject(err);
          return;
        }

        // Retry the request with the new token
        // Set validateStatus to prevent Dio from throwing exceptions for non-2xx status codes
        // This is necessary because if we expect a for example 404, Dio will throw an exception and we will end up in catch block
        final RequestOptions requestOptions = err.response?.requestOptions ?? RequestOptions();
        requestOptions.validateStatus = (int? status) => true;

        final Response<dynamic> authResponse = await GetIt.instance<Dio>().fetch(
          requestOptions,
        );

        if (authResponse.statusCode == HttpStatus.unauthorized) {
          Fimber.w('Token refresh successful - still unauthorized, logging out');
          GetIt.instance<AuthService>().notifySessionExpired();
          handler.reject(err);
        } else if (authResponse.isSuccessful()) {
          Fimber.i('Token refresh successful - request completed');
          handler.resolve(authResponse);
        } else {
          // Token refresh succeeded but the retried request failed with a non-2xx status (e.g., 404, 500)
          // Reject with a new DioException so the calling code can handle it in their error handling
          Fimber.w('Token refresh successful but request failed with status: ${authResponse.statusCode}');
          handler.reject(
            DioException(
              requestOptions: requestOptions,
              response: authResponse,
              type: DioExceptionType.badResponse,
            ),
          );
        }
      } catch (refreshError, stackTrace) {
        Fimber.e(
          'Token refresh failed with error',
          ex: refreshError,
          stacktrace: stackTrace,
        );
        GetIt.instance<AuthService>().notifySessionExpired();
        handler.reject(err);
      }
    } else {
      handler.next(err);
    }
  }

  Future<void> _refreshTokenAndContinue(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    await _synchronizedTokenRefresh();
    final String? newToken = await GetIt.instance<TokenStorageService>().getTokenOrNull();
    if (newToken == null) {
      handler.reject(
        DioException(
          requestOptions: options,
          error: Exception('Cannot fetch token'),
          stackTrace: StackTrace.current,
        ),
      );
      return;
    }
    options.headers[HttpHeaders.authorizationHeader] = 'Bearer $newToken';
    handler.next(options);
  }

  /// Synchronized token refresh to prevent race conditions when multiple requests fail with 401
  Future<void> _synchronizedTokenRefresh() async => _refreshLock.synchronized(() async {
    Fimber.i('Starting synchronized token refresh');
    await _exchangeToken();
    Fimber.i('Synchronized token refresh completed successfully');
  });

  Future<void> _exchangeToken() async {
    try {
      await GetIt.instance<AuthService>().refreshToken();
    } catch (error, st) {
      Fimber.e(
        "Error during refreshing token",
        ex: error,
        stacktrace: st,
      );
      GetIt.instance<AuthService>().notifySessionExpired();
      rethrow;
    }
  }
}

extension IsSuccessful on Response<dynamic> {
  bool isSuccessful() => statusCode != null && statusCode! >= _successStatus && statusCode! < _redirectStatus;
}
