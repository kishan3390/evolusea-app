import 'package:core/domain/pagination/model/dor_paginated_list.dart';
import 'package:d_paths/data/models/user_path_dto.dart';
import 'package:d_paths/domain/models/user_path.dart';
import 'package:json_annotation/json_annotation.dart';

part 'paths_paginated_list_dto.g.dart';

@JsonSerializable(createToJson: false)
class PathsPaginatedListDto {
  final int totalPages;
  final int totalItems;
  final bool hasMore;
  final List<UserPathDto> items;
  const PathsPaginatedListDto({
    required this.totalPages,
    required this.totalItems,
    required this.hasMore,
    required this.items,
  });

  factory PathsPaginatedListDto.fromJson(Map<String, dynamic> json) => _$PathsPaginatedListDtoFromJson(json);
}

extension PathsPaginatedListDtoMapper on PathsPaginatedListDto {
  DorPaginatedList<UserPath> toDomain() => DorPaginatedList<UserPath>(
    totalPages: totalPages,
    totalItems: totalItems,
    hasMore: hasMore,
    items: items.map((UserPathDto userPathDto) => userPathDto.toDomain()).toList(growable: false),
  );
}
