// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_vision_board_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateVisionBoardRequestDto _$CreateVisionBoardRequestDtoFromJson(
  Map<String, dynamic> json,
) => CreateVisionBoardRequestDto(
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
);

Map<String, dynamic> _$CreateVisionBoardRequestDtoToJson(
  CreateVisionBoardRequestDto instance,
) => <String, dynamic>{
  'title': instance.title,
  if (instance.description case final value?) 'description': value,
  'pathsIds': instance.pathsIds,
  'notesIds': instance.notesIds,
  'wisdomStoriesIds': instance.wisdomStoriesIds,
};
