import 'package:dio/dio.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

class InternetConnectionCheckingInterceptor extends Interceptor {
  static const List<DioExceptionType> _connectionErrorTypes = <DioExceptionType>[
    DioExceptionType.connectionError,
    DioExceptionType.connectionTimeout,
  ];

  const InternetConnectionCheckingInterceptor();

  @override
  Future<void> onError(DioException err, ErrorInterceptorHandler handler) async {
    final bool isNoInternetConnectionDetected =
        _connectionErrorTypes.contains(err.type) && !await InternetConnection().hasInternetAccess;
    if (isNoInternetConnectionDetected) {
      handler.next(NoInternetConnectionException(err));
    } else {
      super.onError(err, handler);
    }
  }
}

class NoInternetConnectionException extends DioException {
  NoInternetConnectionException(DioException cause)
    : super(
        requestOptions: cause.requestOptions,
        type: cause.type,
        error: cause.error,
        stackTrace: cause.stackTrace,
        message: cause.message,
        response: cause.response,
      );
}
