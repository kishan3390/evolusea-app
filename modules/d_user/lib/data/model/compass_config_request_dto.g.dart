// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'compass_config_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CompassConfigRequestDto _$CompassConfigRequestDtoFromJson(
  Map<String, dynamic> json,
) => CompassConfigRequestDto(
  goal: json['goal'] as String,
  personality: json['personality'] as String,
);

Map<String, dynamic> _$CompassConfigRequestDtoToJson(
  CompassConfigRequestDto instance,
) => <String, dynamic>{
  'goal': instance.goal,
  'personality': instance.personality,
};
