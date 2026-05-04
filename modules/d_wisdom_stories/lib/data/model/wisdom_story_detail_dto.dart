import 'package:core/domain/enums/time_to_read.dart';
import 'package:d_wisdom_stories/domain/model/wisdom_story_detail.dart';
import 'package:json_annotation/json_annotation.dart';

part 'wisdom_story_detail_dto.g.dart';

@JsonSerializable()
class WisdomStoryDetailDto {
  final String id;
  final String title;
  final String imageUrl;
  final String timeToRead;
  final bool isFree;
  final String content;

  const WisdomStoryDetailDto({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.timeToRead,
    required this.isFree,
    required this.content,
  });

  factory WisdomStoryDetailDto.fromJson(Map<String, dynamic> json) =>
      _$WisdomStoryDetailDtoFromJson(json);

  Map<String, dynamic> toJson() => _$WisdomStoryDetailDtoToJson(this);
}

extension WisdomStoryDetailDtoMapper on WisdomStoryDetailDto {
  WisdomStoryDetail toDomain() => WisdomStoryDetail(
    id: id,
    title: title,
    imageUrl: imageUrl,
    timeToRead: TimeToRead.fromString(timeToRead),
    isFree: isFree,
    content: content,
  );
}
