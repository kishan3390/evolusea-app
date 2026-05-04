// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_quota_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChatQuotaDto _$ChatQuotaDtoFromJson(Map<String, dynamic> json) => ChatQuotaDto(
  isAllowed: json['isAllowed'] as bool,
  limit: (json['limit'] as num?)?.toInt(),
  remaining: (json['remaining'] as num?)?.toInt(),
);

Map<String, dynamic> _$ChatQuotaDtoToJson(ChatQuotaDto instance) =>
    <String, dynamic>{
      'isAllowed': instance.isAllowed,
      'limit': instance.limit,
      'remaining': instance.remaining,
    };
