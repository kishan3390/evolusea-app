import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:injectable/injectable.dart';

@LazySingleton()
class FirebaseAnalyticsDataSink {
  final FirebaseAnalytics _firebaseAnalytics;

  const FirebaseAnalyticsDataSink(this._firebaseAnalytics);

  Future<void> logEvent({
    required String event,
    Map<String, Object>? parameters,
  }) =>
      _firebaseAnalytics.logEvent(
        name: event,
        parameters: parameters,
      );

  Future<void> setUserProperty({required String name, required String? value}) => _firebaseAnalytics.setUserProperty(
        name: name,
        value: value,
      );
}
