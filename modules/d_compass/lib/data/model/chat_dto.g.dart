// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChatStartDetailsDto _$ChatStartDetailsDtoFromJson(Map<String, dynamic> json) =>
    ChatStartDetailsDto(
      topic: $enumDecode(_$TopicDtoEnumMap, json['topic']),
      quoteId: json['quoteId'] as String?,
      noteId: json['noteId'] as String?,
      pathId: json['pathId'] as String?,
      date: json['date'] == null
          ? null
          : DateTime.parse(json['date'] as String),
    );

Map<String, dynamic> _$ChatStartDetailsDtoToJson(
  ChatStartDetailsDto instance,
) => <String, dynamic>{
  'topic': _$TopicDtoEnumMap[instance.topic]!,
  if (instance.quoteId case final value?) 'quoteId': value,
  if (instance.noteId case final value?) 'noteId': value,
  if (instance.pathId case final value?) 'pathId': value,
  if (instance.date?.toIso8601String() case final value?) 'date': value,
};

const _$TopicDtoEnumMap = {
  TopicDto.quote: 'quote',
  TopicDto.openQuestion: 'open-question',
  TopicDto.note: 'personal-note',
  TopicDto.calendarEvent: 'calendar-event',
  TopicDto.path: 'path-item',
};

ChatStartRequestDto _$ChatStartRequestDtoFromJson(Map<String, dynamic> json) =>
    ChatStartRequestDto(
      details: ChatStartDetailsDto.fromJson(
        json['details'] as Map<String, dynamic>,
      ),
      intention: $enumDecode(_$IntentionDtoEnumMap, json['intention']),
    );

Map<String, dynamic> _$ChatStartRequestDtoToJson(
  ChatStartRequestDto instance,
) => <String, dynamic>{
  'details': instance.details,
  'intention': _$IntentionDtoEnumMap[instance.intention]!,
};

const _$IntentionDtoEnumMap = {
  IntentionDto.balance: 'balance',
  IntentionDto.evolution: 'evolution',
  IntentionDto.harmony: 'harmony',
  IntentionDto.selfAwareness: 'awareness',
  IntentionDto.wisdom: 'wisdom',
  IntentionDto.explore: 'explore',
};

ChatSendMessageRequestDto _$ChatSendMessageRequestDtoFromJson(
  Map<String, dynamic> json,
) => ChatSendMessageRequestDto(content: json['content'] as String);

Map<String, dynamic> _$ChatSendMessageRequestDtoToJson(
  ChatSendMessageRequestDto instance,
) => <String, dynamic>{'content': instance.content};

ChatStartResponseDto _$ChatStartResponseDtoFromJson(
  Map<String, dynamic> json,
) => ChatStartResponseDto(id: json['id'] as String);

Map<String, dynamic> _$ChatStartResponseDtoToJson(
  ChatStartResponseDto instance,
) => <String, dynamic>{'id': instance.id};
