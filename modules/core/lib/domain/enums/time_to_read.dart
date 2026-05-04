enum TimeToRead {
  around5Min('around5min'),
  min10('min10'),
  min20('min20'),
  over20Min('over20min');

  final String value;

  const TimeToRead(this.value);

  static TimeToRead fromString(String value) => TimeToRead.values.firstWhere(
    (TimeToRead timeToRead) => timeToRead.value == value,
    orElse: () => throw ArgumentError('Invalid TimeToRead value: $value'),
  );
}
