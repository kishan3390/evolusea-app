enum PathStatus {
  awaiting('awaiting'),
  completed('completed'),
  overdue('overdue');

  final String value;

  const PathStatus(this.value);

  static PathStatus fromString(String value) => PathStatus.values.firstWhere((PathStatus pathStatus) => pathStatus.value == value);
}