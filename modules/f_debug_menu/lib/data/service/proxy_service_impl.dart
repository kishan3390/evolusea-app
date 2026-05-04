import 'dart:io';

import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:f_debug_menu/domain/service/proxy_service.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: ProxyService)
class ProxyServiceImpl implements ProxyService {
  final Dio _dio;

  ProxyServiceImpl(this._dio);

  String? _currentProxy;

  @override
  void clearProxy() {
    _dio.httpClientAdapter = IOHttpClientAdapter()
      ..createHttpClient = () {
        final HttpClient client = HttpClient()
          ..findProxy = null
          ..badCertificateCallback = (X509Certificate cert, String host, int port) => Platform.isAndroid;
        return client;
      };

    _currentProxy = null;
  }

  @override
  void setProxy({required String proxy}) {
    _dio.httpClientAdapter = IOHttpClientAdapter()
      ..createHttpClient = () {
        final HttpClient client = HttpClient()..findProxy = (Uri url) => 'PROXY $proxy';
        // ignore: cascade_invocations
        client.badCertificateCallback = (X509Certificate cert, String host, int port) => Platform.isAndroid;
        return client;
      };

    _currentProxy = proxy;
  }

  @override
  String? getCurrentProxy() => _currentProxy;
}
