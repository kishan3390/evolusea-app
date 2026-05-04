enum SilentPushNotificationType {
  basic('');

  final String value;

  const SilentPushNotificationType(this.value);

  String toJson() => value;

  static SilentPushNotificationType getByValue(dynamic value) => SilentPushNotificationType.values.firstWhere(
        (SilentPushNotificationType type) => type.value == value,
        orElse: () => SilentPushNotificationType.basic,
      );
}
