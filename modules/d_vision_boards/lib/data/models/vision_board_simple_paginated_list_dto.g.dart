// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vision_board_simple_paginated_list_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VisionBoardSimplePaginatedListDto _$VisionBoardSimplePaginatedListDtoFromJson(
  Map<String, dynamic> json,
) => VisionBoardSimplePaginatedListDto(
  totalPages: (json['totalPages'] as num).toInt(),
  totalItems: (json['totalItems'] as num).toInt(),
  hasMore: json['hasMore'] as bool,
  items: (json['items'] as List<dynamic>)
      .map((e) => VisionBoardSimpleDto.fromJson(e as Map<String, dynamic>))
      .toList(),
);
