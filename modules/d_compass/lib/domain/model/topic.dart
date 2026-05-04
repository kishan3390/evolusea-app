import 'package:d_compass/data/model/chat_response_dto.dart';

enum Topic {
  quote('quote'),
  note('personal-note'),
  path('path-item'),
  calendarEvent('calendar-event'),
  openQuestion('open-question');

  final String value;

  const Topic(this.value);

  static Topic fromString(String value) => Topic.values.firstWhere(
    (Topic topic) => topic.value == value,
    orElse: () => throw DomainMappingError('Unknown topic: $value'),
  );
}
