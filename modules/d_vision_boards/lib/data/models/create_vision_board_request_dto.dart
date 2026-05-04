import 'package:d_vision_boards/domain/models/create_vision_board_request.dart';
import 'package:json_annotation/json_annotation.dart';

part 'create_vision_board_request_dto.g.dart';

@JsonSerializable(includeIfNull: false)
class CreateVisionBoardRequestDto {
  final String title;
  final String? description;
  final List<String> pathsIds;
  final List<String> notesIds;
  final List<String> wisdomStoriesIds;

  const CreateVisionBoardRequestDto({
    required this.title,
    required this.description,
    required this.pathsIds,
    required this.notesIds,
    required this.wisdomStoriesIds,
  });

  factory CreateVisionBoardRequestDto.fromJson(Map<String, dynamic> json) =>
      _$CreateVisionBoardRequestDtoFromJson(json);
  Map<String, dynamic> toJson() => _$CreateVisionBoardRequestDtoToJson(this);
}

extension CreateVisionBoardRequestMapper on CreateVisionBoardRequest {
  CreateVisionBoardRequestDto toDto() => CreateVisionBoardRequestDto(
    title: title,
    description: description?.isEmpty ?? true ? null : description,
    pathsIds: pathsIds,
    notesIds: notesIds,
    wisdomStoriesIds: wisdomStoriesIds,
  );
}
