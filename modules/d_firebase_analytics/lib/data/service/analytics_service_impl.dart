import 'package:d_firebase_analytics/data/data_sink/firebase_analytics_data_sink.dart';
import 'package:d_firebase_analytics/domain/model/analytics_event.dart';
import 'package:d_firebase_analytics/domain/service/analytics_service.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: AnalyticsService)
class AnalyticsServiceImpl implements AnalyticsService {
  final FirebaseAnalyticsDataSink _firebaseAnalyticsDataSink;

  const AnalyticsServiceImpl(this._firebaseAnalyticsDataSink);

  @override
  Future<void> logScreenViewEvent({
    required String screenName,
    String? eventName,
    String? className,
    String? eventActivity,
  }) => _logEvent(
    event: AnalyticsEventTypes.screenView,
    screenName: screenName,
    className: className,
    eventName: eventName,
    eventActivity: eventActivity,
  );

  @override
  Future<void> logEvent({required String event, Map<String, Object> parameters = const <String, Object>{}}) =>
      _logEvent(event: event, parameters: parameters);

  Future<void> _logEvent({
    required String event,
    String? screenName,
    String? className,
    String? eventName,
    String? eventActivity,
    Map<String, Object> parameters = const <String, Object>{},
  }) {
    final Map<String, Object> params = <String, Object>{
      AnalyticsEventParameterKeys.screenName: ?screenName,
      AnalyticsEventParameterKeys.className: ?className,
      AnalyticsEventParameterKeys.eventName: ?eventName,
      AnalyticsEventParameterKeys.eventActivity: ?eventActivity,
    }..addAll(parameters);

    return _firebaseAnalyticsDataSink.logEvent(event: event, parameters: params);
  }

  @override
  Future<void> setUserProperty({required String name, required String value}) =>
      _firebaseAnalyticsDataSink.setUserProperty(name: name, value: value);
}
