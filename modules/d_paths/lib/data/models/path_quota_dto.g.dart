// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'path_quota_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PathQuotaDto _$PathQuotaDtoFromJson(Map<String, dynamic> json) => PathQuotaDto(
  isAllowed: json['isAllowed'] as bool,
  limit: (json['limit'] as num?)?.toInt(),
  remaining: (json['remaining'] as num?)?.toInt(),
);

Map<String, dynamic> _$PathQuotaDtoToJson(PathQuotaDto instance) =>
    <String, dynamic>{
      'isAllowed': instance.isAllowed,
      'limit': instance.limit,
      'remaining': instance.remaining,
    };
