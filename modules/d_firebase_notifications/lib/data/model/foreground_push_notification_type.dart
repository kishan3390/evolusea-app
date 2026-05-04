enum ForegroundPushNotificationType {
  basicNotification(''),
  navigationNotification('navigation');

  final String value;

  const ForegroundPushNotificationType(this.value);

  String toJson() => value;

  static ForegroundPushNotificationType getByValue(dynamic value) => ForegroundPushNotificationType.values.firstWhere(
        (ForegroundPushNotificationType type) => type.value == value,
        orElse: () => ForegroundPushNotificationType.basicNotification,
      );
}
