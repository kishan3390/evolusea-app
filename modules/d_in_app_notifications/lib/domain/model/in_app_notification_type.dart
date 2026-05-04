enum InAppNotificationType {
  basic('basic');

  final String value;

  const InAppNotificationType(this.value);

  static InAppNotificationType fromString(String value) => InAppNotificationType.values.firstWhere(
        (InAppNotificationType element) => element.value == value,
        orElse: () => InAppNotificationType.basic,
      );
}
