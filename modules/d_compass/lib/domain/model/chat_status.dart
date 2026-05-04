import 'package:d_compass/data/model/chat_response_dto.dart';

enum ChatStatus {
  active('active'),
  closed('closed');

  final String value;

  const ChatStatus(this.value);

  static ChatStatus fromString(String status) => ChatStatus.values.firstWhere(
    (ChatStatus chatStatus) => chatStatus.value == status,
    orElse: () => throw DomainMappingError('Invalid chat status: $status'),
  );
}
