import 'package:d_notes/data/models/note_dto.dart';
import 'package:d_notes/domain/models/note.dart';
import 'package:d_paths/data/models/user_path_dto.dart';
import 'package:d_paths/domain/models/user_path.dart';
import 'package:d_vision_boards/domain/models/item_with_status.dart';
import 'package:d_vision_boards/domain/models/vision_board_details.dart';
import 'package:d_vision_boards/domain/models/vision_board_item_status.dart';
import 'package:d_wisdom_stories/data/model/wisdom_story_dto.dart';
import 'package:d_wisdom_stories/domain/model/wisdom_story.dart';
import 'package:json_annotation/json_annotation.dart';

part 'vision_board_details_dto.g.dart';

@JsonSerializable()
class NoteWithStatusDto {
  final String id;
  final String status;
  @JsonKey(fromJson: _noteDtoFromJson, toJson: _noteDtoToJson)
  final NoteDto? data;

  const NoteWithStatusDto({
    required this.id,
    required this.status,
    this.data,
  });

  factory NoteWithStatusDto.fromJson(Map<String, dynamic> json) =>
      _$NoteWithStatusDtoFromJson(json);

  Map<String, dynamic> toJson() => _$NoteWithStatusDtoToJson(this);

  static NoteDto? _noteDtoFromJson(Map<String, dynamic>? json) =>
      json != null ? NoteDto.fromJson(json) : null;

  static Map<String, dynamic>? _noteDtoToJson(NoteDto? dto) => dto?.toJson();
}

@JsonSerializable()
class PathWithStatusDto {
  final String id;
  final String status;
  final UserPathDto? data;

  const PathWithStatusDto({
    required this.id,
    required this.status,
    this.data,
  });

  factory PathWithStatusDto.fromJson(Map<String, dynamic> json) =>
      _$PathWithStatusDtoFromJson(json);
}

@JsonSerializable()
class WisdomStoryWithStatusDto {
  final String id;
  final String status;
  final WisdomStoryDto? data;

  const WisdomStoryWithStatusDto({
    required this.id,
    required this.status,
    this.data,
  });

  factory WisdomStoryWithStatusDto.fromJson(Map<String, dynamic> json) =>
      _$WisdomStoryWithStatusDtoFromJson(json);

  Map<String, dynamic> toJson() => _$WisdomStoryWithStatusDtoToJson(this);
}

@JsonSerializable()
class VisionBoardDetailsDto {
  final String id;
  final String title;
  final String? description;
  final List<String> pathsIds;
  final List<String> notesIds;
  final List<String> wisdomStoriesIds;
  final DateTime createdAt;
  final DateTime updatedAt;
  final List<WisdomStoryWithStatusDto> wisdomStories;
  final List<NoteWithStatusDto> notes;
  final List<PathWithStatusDto> paths;

  const VisionBoardDetailsDto({
    required this.id,
    required this.title,
    required this.description,
    required this.pathsIds,
    required this.notesIds,
    required this.wisdomStoriesIds,
    required this.createdAt,
    required this.updatedAt,
    required this.wisdomStories,
    required this.notes,
    required this.paths,
  });

  factory VisionBoardDetailsDto.fromJson(Map<String, dynamic> json) =>
      _$VisionBoardDetailsDtoFromJson(json);

  Map<String, dynamic> toJson() => _$VisionBoardDetailsDtoToJson(this);
}

extension NoteWithStatusDtoMapper on NoteWithStatusDto {
  ItemWithStatus<Note> toDomain() => ItemWithStatus<Note>(
        id: id,
        status: VisionBoardItemStatus.fromString(status),
        data: data?.toDomain(),
      );
}

extension PathWithStatusDtoMapper on PathWithStatusDto {
  ItemWithStatus<UserPath> toDomain() => ItemWithStatus<UserPath>(
        id: id,
        status: VisionBoardItemStatus.fromString(status),
        data: data?.toDomain(),
      );
}

extension WisdomStoryWithStatusDtoMapper on WisdomStoryWithStatusDto {
  ItemWithStatus<WisdomStory> toDomain() => ItemWithStatus<WisdomStory>(
        id: id,
        status: VisionBoardItemStatus.fromString(status),
        data: data?.toDomain(),
      );
}

extension VisionBoardDetailsDtoMapper on VisionBoardDetailsDto {
  VisionBoardDetails toDomain() => VisionBoardDetails(
        id: id,
        title: title,
        description: description,
        pathsIds: pathsIds,
        notesIds: notesIds,
        wisdomStoriesIds: wisdomStoriesIds,
        createdAt: createdAt,
        updatedAt: updatedAt,
        wisdomStories: wisdomStories.map((WisdomStoryWithStatusDto dto) => dto.toDomain()).toList(),
        notes: notes.map((NoteWithStatusDto dto) => dto.toDomain()).toList(),
        paths: paths.map((PathWithStatusDto dto) => dto.toDomain()).toList(),
      );
}

