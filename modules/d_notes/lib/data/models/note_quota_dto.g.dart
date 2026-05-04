// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'note_quota_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NoteQuotaDto _$NoteQuotaDtoFromJson(Map<String, dynamic> json) => NoteQuotaDto(
  isAllowed: json['isAllowed'] as bool,
  limit: (json['limit'] as num?)?.toInt(),
  remaining: (json['remaining'] as num?)?.toInt(),
);

Map<String, dynamic> _$NoteQuotaDtoToJson(NoteQuotaDto instance) =>
    <String, dynamic>{
      'isAllowed': instance.isAllowed,
      'limit': instance.limit,
      'remaining': instance.remaining,
    };
