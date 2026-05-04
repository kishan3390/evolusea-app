// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wisdom_stories_paginated_list_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WisdomStoriesPaginatedListDto _$WisdomStoriesPaginatedListDtoFromJson(
  Map<String, dynamic> json,
) => WisdomStoriesPaginatedListDto(
  totalPages: (json['totalPages'] as num).toInt(),
  totalItems: (json['totalItems'] as num).toInt(),
  hasMore: json['hasMore'] as bool,
  items: (json['items'] as List<dynamic>)
      .map((e) => WisdomStoryDto.fromJson(e as Map<String, dynamic>))
      .toList(),
);
