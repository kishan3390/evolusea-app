import 'package:d_vision_boards/domain/models/vision_board_simple.dart';
import 'package:json_annotation/json_annotation.dart';

part 'vision_board_simple_dto.g.dart';

@JsonSerializable()
class VisionBoardSimpleDto {
  final String id;
  final String title;
  final String? description;
  @JsonKey(name: 'pathsIds')
  final List<String> pathsIds;
  @JsonKey(name: 'notesIds')
  final List<String> notesIds;
  @JsonKey(name: 'wisdomStoriesIds')
  final List<String> wisdomStoriesIds;
  final DateTime createdAt;
  final DateTime updatedAt;

  const VisionBoardSimpleDto({
    required this.id,
    required this.title,
    required this.description,
    required this.pathsIds,
    required this.notesIds,
    required this.wisdomStoriesIds,
    required this.createdAt,
    required this.updatedAt,
  });

  factory VisionBoardSimpleDto.fromJson(Map<String, dynamic> json) => _$VisionBoardSimpleDtoFromJson(json);
  Map<String, dynamic> toJson() => _$VisionBoardSimpleDtoToJson(this);
}

extension VisionBoardSimpleDtoMapper on VisionBoardSimpleDto {
  VisionBoardSimple toDomain() => VisionBoardSimple(
    id: id,
    title: title,
    description: description,
    pathsIds: pathsIds,
    notesIds: notesIds,
    wisdomStoriesIds: wisdomStoriesIds,
    createdAt: createdAt,
    updatedAt: updatedAt,
  );
}
