import 'package:core/domain/enums/time_to_read.dart';
import 'package:d_wisdom_stories/domain/model/wisdom_story.dart';
import 'package:json_annotation/json_annotation.dart';

part 'wisdom_story_dto.g.dart';

@JsonSerializable()
class WisdomStoryDto {
  final String id;
  final String title;
  final String imageUrl;
  final String timeToRead;
  final bool isFree;

  const WisdomStoryDto({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.timeToRead,
    required this.isFree,
  });

  factory WisdomStoryDto.fromJson(Map<String, dynamic> json) => _$WisdomStoryDtoFromJson(json);

  Map<String, dynamic> toJson() => _$WisdomStoryDtoToJson(this);
}

extension WisdomStoryDtoMapper on WisdomStoryDto {
  WisdomStory toDomain() => WisdomStory(
    id: id,
    title: title,
    imageUrl: imageUrl,
    timeToRead: TimeToRead.fromString(timeToRead),
    isFree: isFree,
  );
}
