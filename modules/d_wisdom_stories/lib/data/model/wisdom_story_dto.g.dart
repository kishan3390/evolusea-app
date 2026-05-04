// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wisdom_story_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WisdomStoryDto _$WisdomStoryDtoFromJson(Map<String, dynamic> json) =>
    WisdomStoryDto(
      id: json['id'] as String,
      title: json['title'] as String,
      imageUrl: json['imageUrl'] as String,
      timeToRead: json['timeToRead'] as String,
      isFree: json['isFree'] as bool,
    );

Map<String, dynamic> _$WisdomStoryDtoToJson(WisdomStoryDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'imageUrl': instance.imageUrl,
      'timeToRead': instance.timeToRead,
      'isFree': instance.isFree,
    };
