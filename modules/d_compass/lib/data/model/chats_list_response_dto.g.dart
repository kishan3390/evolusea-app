// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chats_list_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChatsListResponseDto _$ChatsListResponseDtoFromJson(
  Map<String, dynamic> json,
) => ChatsListResponseDto(
  (json['items'] as List<dynamic>)
      .map((e) => ChatResponseDto.fromJson(e as Map<String, dynamic>))
      .toList(),
  (json['totalPages'] as num).toInt(),
  (json['totalItems'] as num).toInt(),
  json['hasMore'] as bool,
);
