import 'dart:io';

import 'package:core/domain/env/model/envs.dart';
import 'package:core/utils/dio_interceptors/internet_connection_checking_interceptor.dart';
import 'package:core/utils/staging_environment.dart';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

const Duration timeout = Duration(seconds: 20);

@module
abstract class DioModule {
  @lazySingleton
  @dev
  @prod
  @staging
  Dio dio(Envs envs) {
    final Dio dio = Dio(
      BaseOptions(
        connectTimeout: timeout,
        receiveTimeout: timeout,
        sendTimeout: timeout,
        baseUrl: envs.baseApiUrl,
      ),
    );

    const String? proxy = bool.hasEnvironment('DEBUG_PROXY_IP') ? String.fromEnvironment('DEBUG_PROXY_IP') : null;

    if (proxy != null) {
      dio.httpClientAdapter = IOHttpClientAdapter(
        createHttpClient: () => HttpClient()
          ..findProxy = ((Uri uri) => 'PROXY $proxy')
          ..badCertificateCallback = (X509Certificate cert, String host, int port) => Platform.isAndroid,
      );
    }

    return dio;
  }
}

void registerInterceptors({
  required GetIt getIt,
  required String environment,
  required List<Interceptor> interceptors,
}) {
  final Dio dio = getIt<Dio>();
  dio.interceptors.addAll(<Interceptor>[
    if (kDebugMode || environment == Environment.dev || environment == Environment.test)
      LogInterceptor(responseBody: true, requestBody: true, logPrint: (Object o) => debugPrint(o.toString())),
    const InternetConnectionCheckingInterceptor(),
    ...interceptors,
  ]);
}
