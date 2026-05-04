import 'package:d_compass/domain/model/compass_chat_message.dart';

class ChatMessageResponse {
  final CompassChatMessage message;
  final bool isChatClosed;

  const ChatMessageResponse({
    required this.message,
    required this.isChatClosed,
  });
}
