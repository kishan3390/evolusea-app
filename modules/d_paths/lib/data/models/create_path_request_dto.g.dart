// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_path_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreatePathRequestDto _$CreatePathRequestDtoFromJson(
  Map<String, dynamic> json,
) => CreatePathRequestDto(
  title: json['title'] as String,
  description: json['description'] as String?,
  date: DateTime.parse(json['date'] as String),
);

Map<String, dynamic> _$CreatePathRequestDtoToJson(
  CreatePathRequestDto instance,
) => <String, dynamic>{
  'title': instance.title,
  if (instance.description case final value?) 'description': value,
  'date': instance.date.toIso8601String(),
};
