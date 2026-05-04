import 'package:core/utils/dio_interceptors/internet_connection_checking_interceptor.dart';

extension OfflineErrorChecker on Object? {
  bool get isOfflineError => this is NoInternetConnectionException;
}
