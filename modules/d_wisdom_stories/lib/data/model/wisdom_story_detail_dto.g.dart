// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wisdom_story_detail_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WisdomStoryDetailDto _$WisdomStoryDetailDtoFromJson(
  Map<String, dynamic> json,
) => WisdomStoryDetailDto(
  id: json['id'] as String,
  title: json['title'] as String,
  imageUrl: json['imageUrl'] as String,
  timeToRead: json['timeToRead'] as String,
  isFree: json['isFree'] as bool,
  content: json['content'] as String,
);

Map<String, dynamic> _$WisdomStoryDetailDtoToJson(
  WisdomStoryDetailDto instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'imageUrl': instance.imageUrl,
  'timeToRead': instance.timeToRead,
  'isFree': instance.isFree,
  'content': instance.content,
};
