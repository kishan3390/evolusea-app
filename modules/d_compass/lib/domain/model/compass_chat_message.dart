import 'package:d_compass/domain/model/speaker.dart';

class CompassChatMessage {
  final String content;
  final Speaker speaker;
  final DateTime createdAt;
  final int turnIndex;
  final String id;

  const CompassChatMessage({
    required this.content,
    required this.createdAt,
    required this.turnIndex,
    required this.id,
    required this.speaker,
  });
}
