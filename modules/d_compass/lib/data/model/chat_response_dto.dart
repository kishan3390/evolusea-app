import 'package:d_compass/domain/model/chat_close_reason.dart';
import 'package:d_compass/domain/model/chat_status.dart';
import 'package:d_compass/domain/model/speaker.dart';
import 'package:d_compass/domain/model/intention.dart';
import 'package:d_compass/domain/model/topic.dart';
import 'package:d_compass/domain/model/compass_chat.dart';
import 'package:d_compass/domain/model/compass_chat_message.dart';

class ChatMessageDto {
  final String id;
  final String speaker;
  final String content;
  final DateTime createdAt;
  final int turnIndex;

  ChatMessageDto({
    required this.id,
    required this.speaker,
    required this.content,
    required this.createdAt,
    required this.turnIndex,
  });

  factory ChatMessageDto.fromJson(Map<String, dynamic> json) => ChatMessageDto(
    id: json['id'] as String,
    speaker: json['speaker'] as String,
    content: json['content'] as String,
    createdAt: DateTime.parse(json['createdAt'] as String),
    turnIndex: json['turnIndex'] as int,
  );

  Map<String, dynamic> toJson() => <String, dynamic>{
    'id': id,
    'speaker': speaker,
    'content': content,
    'createdAt': createdAt.toIso8601String(),
    'turnIndex': turnIndex,
  };
}

class ChatResponseDto {
  final List<ChatMessageDto> messages;
  final String id;
  final String? activeSpeaker; // user | system | null
  final int turnsCount;
  final DateTime createdAt;
  final String intention; // balance | evolution | harmony | awareness | wisdom | explore
  final String topic; // open-question
  final String status; //active | closed
  final String? closeReason;

  ChatResponseDto({
    required this.messages,
    required this.id,
    required this.activeSpeaker,
    required this.turnsCount,
    required this.createdAt,
    required this.intention,
    required this.topic,
    required this.status,
    required this.closeReason,
  });

  factory ChatResponseDto.fromJson(Map<String, dynamic> json) => ChatResponseDto(
    messages: (json['messages'] as List<dynamic>? ?? <dynamic>[])
        .map((dynamic e) => ChatMessageDto.fromJson(e as Map<String, dynamic>))
        .toList(growable: false),
    id: json['id'] as String,
    activeSpeaker: json['activeSpeaker'] as String?,
    turnsCount: json['turnsCount'] as int,
    createdAt: DateTime.parse(json['createdAt'] as String),
    intention: json['intention'] as String,
    topic: json['topic'] as String,
    status: json['status'] as String,
    closeReason: json['closeReason'] as String?,
  );

  Map<String, dynamic> toJson() => <String, dynamic>{
    'messages': messages.map((ChatMessageDto m) => m.toJson()).toList(growable: false),
    'id': id,
    'activeSpeaker': activeSpeaker,
    'turnsCount': turnsCount,
    'createdAt': createdAt.toIso8601String(),
    'intention': intention,
    'topic': topic,
    'status': status,
    'closeReason': closeReason,
  };

  CompassChat toDomain() {
    final Speaker? speaker = switch (activeSpeaker) {
      null => null,
      'user' => Speaker.user,
      'system' => Speaker.system,
      _ => throw DomainMappingError('Invalid activeSpeaker: $activeSpeaker'),
    };

    final List<CompassChatMessage> domainMessages = messages
        .map((ChatMessageDto m) {
          final Speaker speaker = switch (m.speaker) {
            'user' => Speaker.user,
            'system' => Speaker.system,
            'none' => throw DomainMappingError('Message speaker cannot be none'),
            _ => throw DomainMappingError('Invalid message speaker: ${m.speaker}'),
          };
          return CompassChatMessage(
            content: m.content,
            createdAt: m.createdAt,
            turnIndex: m.turnIndex,
            id: m.id,
            speaker: speaker,
          );
        })
        .toList(growable: false);

    final Intention domainIntention = switch (intention) {
      'balance' => Intention.balance,
      'evolution' => Intention.evolution,
      'harmony' => Intention.harmony,
      'awareness' => Intention.selfAwareness,
      'wisdom' => Intention.wisdom,
      'explore' => Intention.explore,
      _ => throw DomainMappingError('Unknown intention: $intention'),
    };

    final Topic domainTopic = Topic.fromString(topic);
    final ChatStatus domainStatus = ChatStatus.fromString(status);

    final ChatCloseReason? domainCloseReason = closeReason != null ? ChatCloseReason.fromString(closeReason!) : null;

    return CompassChat(
      messages: domainMessages,
      isClosed: speaker == null,
      id: id,
      intention: domainIntention,
      topic: domainTopic,
      turnsCount: turnsCount,
      activeSpeaker: speaker,
      status: domainStatus,
      createdAt: createdAt,
      closeReason: domainCloseReason,
    );
  }
}

class DomainMappingError implements Exception {
  final String message;
  DomainMappingError(this.message);
  @override
  String toString() => 'DomainMappingError: $message';
}
