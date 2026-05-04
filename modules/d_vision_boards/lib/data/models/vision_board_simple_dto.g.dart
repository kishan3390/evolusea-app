// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vision_board_simple_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VisionBoardSimpleDto _$VisionBoardSimpleDtoFromJson(
  Map<String, dynamic> json,
) => VisionBoardSimpleDto(
  id: json['id'] as String,
  title: json['title'] as String,
  description: json['description'] as String?,
  pathsIds: (json['pathsIds'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  notesIds: (json['notesIds'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  wisdomStoriesIds: (json['wisdomStoriesIds'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$VisionBoardSimpleDtoToJson(
  VisionBoardSimpleDto instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'description': instance.description,
  'pathsIds': instance.pathsIds,
  'notesIds': instance.notesIds,
  'wisdomStoriesIds': instance.wisdomStoriesIds,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
};
