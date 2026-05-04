abstract class AnalyticsService {
  Future<void> logScreenViewEvent({
    required String screenName,
    String? eventName,
    String? className,
    String? eventActivity,
  });

  Future<void> logEvent({
    required String event,
    Map<String, Object> parameters = const <String, Object>{},
  });

  Future<void> setUserProperty({
    required String name,
    required String value,
  });
}
