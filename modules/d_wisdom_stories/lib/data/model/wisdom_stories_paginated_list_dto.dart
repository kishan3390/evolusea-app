import 'package:core/domain/pagination/model/dor_paginated_list.dart';
import 'package:d_wisdom_stories/data/model/wisdom_story_dto.dart';
import 'package:d_wisdom_stories/domain/model/wisdom_story.dart';
import 'package:json_annotation/json_annotation.dart';

part 'wisdom_stories_paginated_list_dto.g.dart';

@JsonSerializable(createToJson: false)
class WisdomStoriesPaginatedListDto {
  final int totalPages;
  final int totalItems;
  final bool hasMore;
  final List<WisdomStoryDto> items;

  const WisdomStoriesPaginatedListDto({
    required this.totalPages,
    required this.totalItems,
    required this.hasMore,
    required this.items,
  });

  factory WisdomStoriesPaginatedListDto.fromJson(Map<String, dynamic> json) => _$WisdomStoriesPaginatedListDtoFromJson(json);
}

extension WisdomStoryPaginatedListDtoMapper on WisdomStoriesPaginatedListDto {
  DorPaginatedList<WisdomStory> toDomain() => DorPaginatedList<WisdomStory>(
    totalPages: totalPages,
    totalItems: totalItems,
    hasMore: hasMore,
    items: items.map((WisdomStoryDto wisdomStoryDto) => wisdomStoryDto.toDomain()).toList(),
  );
}
