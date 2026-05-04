// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_path_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserPathDto _$UserPathDtoFromJson(Map<String, dynamic> json) => UserPathDto(
  id: json['id'] as String,
  title: json['title'] as String,
  description: json['description'] as String?,
  date: DateTime.parse(json['date'] as String),
  status: json['status'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$UserPathDtoToJson(UserPathDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'date': instance.date.toIso8601String(),
      'status': instance.status,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };
