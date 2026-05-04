import 'package:d_notes/domain/models/create_note_request.dart';
import 'package:json_annotation/json_annotation.dart';

part 'create_note_request_dto.g.dart';

@JsonSerializable(includeIfNull: false)
class CreateNoteRequestDto {
  final String title;
  final String? description;
  final String mood;
  final bool anonymousSharingEnabled;

  const CreateNoteRequestDto({
    required this.title,
    required this.description,
    required this.mood,
    required this.anonymousSharingEnabled,
  });

  factory CreateNoteRequestDto.fromJson(Map<String, dynamic> json) => _$CreateNoteRequestDtoFromJson(json);
  Map<String, dynamic> toJson() => _$CreateNoteRequestDtoToJson(this);
}

extension CreateNoteRequestMapper on CreateNoteRequest {
  CreateNoteRequestDto toDto() => CreateNoteRequestDto(
    title: title,
    description: description?.isEmpty ?? true ? null : description,
    mood: mood.value,
    anonymousSharingEnabled: anonymousSharingEnabled,
  );
}
