import 'package:core/domain/pagination/model/dor_paginated_list.dart';
import 'package:d_vision_boards/data/models/vision_board_simple_dto.dart';
import 'package:d_vision_boards/domain/models/vision_board_simple.dart';
import 'package:json_annotation/json_annotation.dart';

part 'vision_board_simple_paginated_list_dto.g.dart';

@JsonSerializable(createToJson: false)
class VisionBoardSimplePaginatedListDto {
  final int totalPages;
  final int totalItems;
  final bool hasMore;
  final List<VisionBoardSimpleDto> items;

  const VisionBoardSimplePaginatedListDto({
    required this.totalPages,
    required this.totalItems,
    required this.hasMore,
    required this.items,
  });

  factory VisionBoardSimplePaginatedListDto.fromJson(Map<String, dynamic> json) =>
      _$VisionBoardSimplePaginatedListDtoFromJson(json);
}

extension VisionBoardSimplePaginatedListDtoMapper on VisionBoardSimplePaginatedListDto {
  DorPaginatedList<VisionBoardSimple> toDomain() => DorPaginatedList<VisionBoardSimple>(
    totalPages: totalPages,
    totalItems: totalItems,
    hasMore: hasMore,
    items: items.map((VisionBoardSimpleDto dto) => dto.toDomain()).toList(),
  );
}
