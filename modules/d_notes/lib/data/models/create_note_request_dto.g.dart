// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_note_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateNoteRequestDto _$CreateNoteRequestDtoFromJson(
  Map<String, dynamic> json,
) => CreateNoteRequestDto(
  title: json['title'] as String,
  description: json['description'] as String?,
  mood: json['mood'] as String,
  anonymousSharingEnabled: json['anonymousSharingEnabled'] as bool,
);

Map<String, dynamic> _$CreateNoteRequestDtoToJson(
  CreateNoteRequestDto instance,
) => <String, dynamic>{
  'title': instance.title,
  if (instance.description case final value?) 'description': value,
  'mood': instance.mood,
  'anonymousSharingEnabled': instance.anonymousSharingEnabled,
};
