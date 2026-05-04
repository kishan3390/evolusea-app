// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vision_board_details_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NoteWithStatusDto _$NoteWithStatusDtoFromJson(Map<String, dynamic> json) =>
    NoteWithStatusDto(
      id: json['id'] as String,
      status: json['status'] as String,
      data: NoteWithStatusDto._noteDtoFromJson(
        json['data'] as Map<String, dynamic>?,
      ),
    );

Map<String, dynamic> _$NoteWithStatusDtoToJson(NoteWithStatusDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'status': instance.status,
      'data': NoteWithStatusDto._noteDtoToJson(instance.data),
    };

PathWithStatusDto _$PathWithStatusDtoFromJson(Map<String, dynamic> json) =>
    PathWithStatusDto(
      id: json['id'] as String,
      status: json['status'] as String,
      data: json['data'] == null
          ? null
          : UserPathDto.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PathWithStatusDtoToJson(PathWithStatusDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'status': instance.status,
      'data': instance.data,
    };

WisdomStoryWithStatusDto _$WisdomStoryWithStatusDtoFromJson(
  Map<String, dynamic> json,
) => WisdomStoryWithStatusDto(
  id: json['id'] as String,
  status: json['status'] as String,
  data: json['data'] == null
      ? null
      : WisdomStoryDto.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$WisdomStoryWithStatusDtoToJson(
  WisdomStoryWithStatusDto instance,
) => <String, dynamic>{
  'id': instance.id,
  'status': instance.status,
  'data': instance.data,
};

VisionBoardDetailsDto _$VisionBoardDetailsDtoFromJson(
  Map<String, dynamic> json,
) => VisionBoardDetailsDto(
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
  wisdomStories: (json['wisdomStories'] as List<dynamic>)
      .map((e) => WisdomStoryWithStatusDto.fromJson(e as Map<String, dynamic>))
      .toList(),
  notes: (json['notes'] as List<dynamic>)
      .map((e) => NoteWithStatusDto.fromJson(e as Map<String, dynamic>))
      .toList(),
  paths: (json['paths'] as List<dynamic>)
      .map((e) => PathWithStatusDto.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$VisionBoardDetailsDtoToJson(
  VisionBoardDetailsDto instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'description': instance.description,
  'pathsIds': instance.pathsIds,
  'notesIds': instance.notesIds,
  'wisdomStoriesIds': instance.wisdomStoriesIds,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
  'wisdomStories': instance.wisdomStories,
  'notes': instance.notes,
  'paths': instance.paths,
};
