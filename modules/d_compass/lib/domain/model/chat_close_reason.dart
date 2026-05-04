import 'package:d_compass/data/model/chat_response_dto.dart';

enum ChatCloseReason {
  manual('manual'),
  goalReached('goal-reached'),
  limitReached('limit-reached');

  final String value;

  const ChatCloseReason(this.value);

  static ChatCloseReason? fromString(String value) => ChatCloseReason.values.firstWhere(
    (ChatCloseReason reason) => reason.value == value,
    orElse: () => throw DomainMappingError('Unknown chat close reason: $value'),
  );
}
