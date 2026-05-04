import 'package:d_compass/domain/model/chat_close_reason.dart';
import 'package:d_compass/domain/model/chat_status.dart';
import 'package:d_compass/domain/model/compass_chat_message.dart';
import 'package:d_compass/domain/model/intention.dart';
import 'package:d_compass/domain/model/topic.dart';
import 'package:d_compass/domain/model/speaker.dart';

class CompassChat {
  final List<CompassChatMessage> messages;
  final bool isClosed;
  final Intention intention;
  final Topic topic;
  final String id;
  final int turnsCount;
  final Speaker? activeSpeaker;
  final ChatStatus status;
  final DateTime createdAt;
  final ChatCloseReason? closeReason;

  const CompassChat({
    required this.messages,
    required this.isClosed,
    required this.id,
    required this.intention,
    required this.topic,
    required this.turnsCount,
    required this.activeSpeaker,
    required this.status,
    required this.createdAt,
    required this.closeReason,
  });
}
