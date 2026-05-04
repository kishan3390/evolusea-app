import 'package:core/domain/enums/mood.dart';
import 'package:d_notes/domain/models/note.dart';
import 'package:json_annotation/json_annotation.dart';

part 'note_dto.g.dart';

@JsonSerializable()
class NoteDto {
  final String id;
  final String title;
  final String? description;
  final String mood;
  final bool anonymousSharingEnabled;
  final DateTime createdAt;
  final DateTime updatedAt;

  const NoteDto({
    required this.id,
    required this.title,
    required this.description,
    required this.mood,
    required this.anonymousSharingEnabled,
    required this.createdAt,
    required this.updatedAt,
  });

  factory NoteDto.fromJson(Map<String, dynamic> json) => _$NoteDtoFromJson(json);
  Map<String, dynamic> toJson() => _$NoteDtoToJson(this);
}

extension NoteDtoMapper on NoteDto {
  Note toDomain() => Note(
    id: id,
    title: title,
    description: description,
    mood: Mood.fromString(mood),
    anonymousSharingEnabled: anonymousSharingEnabled,
    createdAt: createdAt,
    updatedAt: updatedAt,
  );
}
