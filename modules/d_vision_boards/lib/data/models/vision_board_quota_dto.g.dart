// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vision_board_quota_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VisionBoardQuotaDto _$VisionBoardQuotaDtoFromJson(Map<String, dynamic> json) =>
    VisionBoardQuotaDto(
      isAllowed: json['isAllowed'] as bool,
      limit: (json['limit'] as num?)?.toInt(),
      remaining: (json['remaining'] as num?)?.toInt(),
    );

Map<String, dynamic> _$VisionBoardQuotaDtoToJson(
  VisionBoardQuotaDto instance,
) => <String, dynamic>{
  'isAllowed': instance.isAllowed,
  'limit': instance.limit,
  'remaining': instance.remaining,
};
