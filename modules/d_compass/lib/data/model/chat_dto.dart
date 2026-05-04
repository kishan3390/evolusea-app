import 'package:d_compass/domain/model/chat_start_details.dart';
import 'package:d_compass/domain/model/intention.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:d_compass/data/model/intention_topic_dto.dart';

part 'chat_dto.g.dart';

@JsonSerializable(includeIfNull: false)
class ChatStartDetailsDto {
  final TopicDto topic;
  final String? quoteId;
  final String? noteId;
  final String? pathId;
  final DateTime? date;

  const ChatStartDetailsDto({
    required this.topic,
    this.quoteId,
    this.noteId,
    this.pathId,
    this.date,
  });

  factory ChatStartDetailsDto.fromJson(Map<String, dynamic> json) => _$ChatStartDetailsDtoFromJson(json);
  Map<String, dynamic> toJson() => _$ChatStartDetailsDtoToJson(this);

  @override
  String toString() => 'ChatStartDetailsDto(topic: ${topic}, noteId: $noteId, date: $date)';
}

@JsonSerializable()
class ChatStartRequestDto {
  final ChatStartDetailsDto details;
  final IntentionDto intention;

  const ChatStartRequestDto({required this.details, required this.intention});

  factory ChatStartRequestDto.fromJson(Map<String, dynamic> json) => _$ChatStartRequestDtoFromJson(json);
  Map<String, dynamic> toJson() => _$ChatStartRequestDtoToJson(this);

  factory ChatStartRequestDto.fromDomain(Intention intention, ChatStartDetails details) => ChatStartRequestDto(
    details: details.toDto(),
    intention: intention.toDto(),
  );
}

@JsonSerializable()
class ChatSendMessageRequestDto {
  final String content;
  const ChatSendMessageRequestDto({required this.content});

  factory ChatSendMessageRequestDto.fromJson(Map<String, dynamic> json) => _$ChatSendMessageRequestDtoFromJson(json);
  Map<String, dynamic> toJson() => _$ChatSendMessageRequestDtoToJson(this);

  factory ChatSendMessageRequestDto.fromContent(String content) => ChatSendMessageRequestDto(content: content);
}

@JsonSerializable()
class ChatStartResponseDto {
  final String id;
  const ChatStartResponseDto({required this.id});

  factory ChatStartResponseDto.fromJson(Map<String, dynamic> json) => _$ChatStartResponseDtoFromJson(json);
  Map<String, dynamic> toJson() => _$ChatStartResponseDtoToJson(this);
}
